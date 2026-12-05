#!/usr/bin/env bash
# bench-compare.sh — Quick A/B performance comparison
# Part of NexusForge AI Developer Toolkit

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info()  { echo -e "${BLUE}[INFO]${NC} $*"; }
log_ok()    { echo -e "${GREEN}[OK]${NC}  $*"; }
log_warn()  { echo -e "${YELLOW}[WARN]${NC} $*"; }
log_error() { echo -e "${RED}[ERROR]${NC} $*" >&2; }

show_help() {
  cat <<EOF
Usage: $0 [options] -- <command-a> -- <command-b>

Run two commands multiple times and compare their performance statistically.

Options:
  -n, --runs N       Number of runs per command (default: 10)
  -w, --warmup N     Warmup runs (discarded, default: 3)
  --json             Output results as JSON
  -h, --help         Show this help

Examples:
  $0 -- "node build.js" -- "bun build.js"
  $0 -n 20 -- "python script.py" -- "python3.11 script.py"
  $0 --json -- "go run main.go" -- "go run -tags=fast main.go"

The command must be wrapped in quotes. Use '--' as separator between commands.
EOF
}

RUNS=10
WARMUP=3
JSON_OUTPUT=false

# Parse args
COMMANDS=()
while [[ $# -gt 0 ]]; do
  case $1 in
    -n|--runs) RUNS="$2"; shift 2 ;;
    -w|--warmup) WARMUP="$2"; shift 2 ;;
    --json) JSON_OUTPUT=true; shift ;;
    -h|--help) show_help; exit 0 ;;
    --) shift; break ;;
    *) COMMANDS+=("$1"); shift ;;
  esac
done

# Remaining args are the two commands
if [[ $# -ne 2 ]]; then
  log_error "Expected exactly two commands separated by '--'"
  show_help
  exit 1
fi

CMD_A="$1"
CMD_B="$2"

# Validate commands exist
for cmd in "$CMD_A" "$CMD_B"; do
  first_word=$(echo "$cmd" | awk '{print $1}')
  if ! command -v "$first_word" >/dev/null; then
    log_error "Command not found: $first_word"
    exit 1
  fi
done

run_benchmark() {
  local cmd="$1"
  local label="$2"
  local times=()

  log_info "Warming up $label ($WARMUP runs)..."
  for ((i=1; i<=WARMUP; i++)); do
    eval "$cmd" >/dev/null 2>&1 || true
  done

  log_info "Benchmarking $label ($RUNS runs)..."
  for ((i=1; i<=RUNS; i++)); do
    start=$(date +%s.%N)
    eval "$cmd" >/dev/null 2>&1
    end=$(date +%s.%N)
    elapsed=$(echo "$end - $start" | bc -l)
    times+=("$elapsed")
    printf "  Run %2d: %.3fs\n" "$i" "$elapsed"
  done

  # Calculate statistics
  sum=0
  for t in "${times[@]}"; do sum=$(echo "$sum + $t" | bc -l); done
  mean=$(echo "scale=6; $sum / $RUNS" | bc -l)

  # Sort for median
  IFS=$'\n' sorted=($(sort -n <<<"${times[*]}"))
  if (( RUNS % 2 == 0 )); then
    mid1=${sorted[RUNS/2 - 1]}
    mid2=${sorted[RUNS/2]}
    median=$(echo "scale=6; ($mid1 + $mid2) / 2" | bc -l)
  else
    median=${sorted[RUNS/2]}
  fi

  min=${sorted[0]}
  max=${sorted[-1]}

  # Standard deviation
  sq_sum=0
  for t in "${times[@]}"; do
    diff=$(echo "$t - $mean" | bc -l)
    sq_sum=$(echo "$sq_sum + $diff * $diff" | bc -l)
  done
  stddev=$(echo "scale=6; sqrt($sq_sum / $RUNS)" | bc -l)

  echo "$label|$mean|$median|$min|$max|$stddev|${times[*]}"
}

# Run both benchmarks
result_a=$(run_benchmark "$CMD_A" "A")
result_b=$(run_benchmark "$CMD_B" "B")

# Parse results
IFS='|' read -r label_a mean_a median_a min_a max_a stddev_a times_a <<< "$result_a"
IFS='|' read -r label_b mean_b median_b min_b max_b stddev_b times_b <<< "$result_b"

# Compare
speedup=$(echo "scale=2; $mean_b / $mean_a" | bc -l)
diff_pct=$(echo "scale=1; ($mean_b - $mean_a) / $mean_a * 100" | bc -l)

if [[ "$JSON_OUTPUT" == "true" ]]; then
  cat <<EOF
{
  "command_a": "$CMD_A",
  "command_b": "$CMD_B",
  "runs": $RUNS,
  "warmup": $WARMUP,
  "results": {
    "a": {
      "mean": $mean_a,
      "median": $median_a,
      "min": $min_a,
      "max": $max_a,
      "stddev": $stddev_a
    },
    "b": {
      "mean": $mean_b,
      "median": $median_b,
      "min": $min_b,
      "max": $max_b,
      "stddev": $stddev_b
    },
    "comparison": {
      "speedup_ratio": $speedup,
      "difference_percent": $diff_pct,
      "winner": "$(echo "$mean_a < $mean_b" | bc -l | grep -q 1 && echo "a" || echo "b")"
    }
  }
}
EOF
else
  echo
  echo "═══════════════════════════════════════════"
  echo "           BENCHMARK RESULTS"
  echo "═══════════════════════════════════════════"
  printf "%-10s %10s %10s %10s %10s %10s\n" "" "MEAN" "MEDIAN" "MIN" "MAX" "STDEV"
  printf "%-10s %10.3f %10.3f %10.3f %10.3f %10.3f\n" "Command A" "$mean_a" "$median_a" "$min_a" "$max_a" "$stddev_a"
  printf "%-10s %10.3f %10.3f %10.3f %10.3f %10.3f\n" "Command B" "$mean_b" "$median_b" "$min_b" "$max_b" "$stddev_b"
  echo "──────────────────────────────────────────"

  if (( $(echo "$mean_a < $mean_b" | bc -l) )); then
    winner="A ($CMD_A)"
    faster="A"
  else
    winner="B ($CMD_B)"
    faster="B"
  fi

  echo "Winner: $winner"
  echo "Speedup: ${speedup}x (${diff_pct}% faster)"
  echo

  # Statistical significance (simple t-test approximation)
  se=$(echo "scale=6; sqrt(($stddev_a^2 + $stddev_b^2) / $RUNS)" | bc -l)
  t_stat=$(echo "scale=2; ($mean_b - $mean_a) / $se" | bc -l)
  echo "t-statistic: $t_stat"
  if (( $(echo "$t_stat > 2 || $t_stat < -2" | bc -l) )); then
    log_ok "Difference is statistically significant (p < 0.05)"
  else
    log_warn "Difference may not be statistically significant — increase runs with -n"
  fi
fi