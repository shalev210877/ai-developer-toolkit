#!/usr/bin/env python3
# env-doctor.py — Validate environment setup & dependencies
# Part of NexusForge AI Developer Toolkit

import sys
import subprocess
import shutil
import os
import json
import platform
from pathlib import Path
from typing import Dict, List, Tuple, Optional
from dataclasses import dataclass

@dataclass
class CheckResult:
    name: str
    status: str  # "ok", "warn", "fail"
    message: str
    fix_hint: Optional[str] = None

class Colors:
    RED = '\033[0;31m'
    GREEN = '\033[0;32m'
    YELLOW = '\033[1;33m'
    BLUE = '\033[0;34m'
    NC = '\033[0m'

def log_info(msg): print(f"{Colors.BLUE}[INFO]{Colors.NC} {msg}")
def log_ok(msg): print(f"{Colors.GREEN}[OK]{Colors.NC}   {msg}")
def log_warn(msg): print(f"{Colors.YELLOW}[WARN]{Colors.NC} {msg}")
def log_fail(msg): print(f"{Colors.RED}[FAIL]{Colors.NC} {msg}")

def run_cmd(cmd: List[str]) -> Tuple[int, str, str]:
    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
        return result.returncode, result.stdout.strip(), result.stderr.strip()
    except subprocess.TimeoutExpired:
        return -1, "", "timeout"
    except FileNotFoundError:
        return -1, "", "not found"

def check_tool(name: str, cmd: List[str], min_version: str = "") -> CheckResult:
    code, out, err = run_cmd(cmd)
    if code != 0:
        return CheckResult(name, "fail", f"Not found or error: {err}", f"Install {name}")

    version = out.split('\n')[0]
    if min_version:
        # Simple version comparison (works for most semantic versions)
        current = tuple(map(int, ''.join(c if c.isdigit() or c=='.' else ' ' for c in version).split()))
        required = tuple(map(int, min_version.split('.')))
        if current < required:
            return CheckResult(name, "warn", f"Version {version} < {min_version}", f"Upgrade {name} to {min_version}+")

    return CheckResult(name, "ok", f"Found {version}")

def check_node_ecosystem() -> List[CheckResult]:
    results = []

    # Node.js
    results.append(check_tool("Node.js", ["node", "--version"], "18.0.0"))

    # Package managers
    npm_code, npm_out, _ = run_cmd(["npm", "--version"])
    if npm_code == 0:
        results.append(CheckResult("npm", "ok", f"v{npm_out}"))
    else:
        results.append(CheckResult("npm", "fail", "Not found", "Install Node.js (includes npm)"))

    # pnpm
    pnpm_code, pnpm_out, _ = run_cmd(["pnpm", "--version"])
    if pnpm_code == 0:
        results.append(CheckResult("pnpm", "ok", f"v{pnpm_out}"))
    else:
        results.append(CheckResult("pnpm", "warn", "Not installed (optional but recommended)", "npm install -g pnpm"))

    # bun
    bun_code, bun_out, _ = run_cmd(["bun", "--version"])
    if bun_code == 0:
        results.append(CheckResult("bun", "ok", f"v{bun_out}"))
    else:
        results.append(CheckResult("bun", "warn", "Not installed (optional)", "curl -fsSL https://bun.sh/install | bash"))

    return results

def check_python_ecosystem() -> List[CheckResult]:
    results = []

    # Python
    results.append(check_tool("Python", ["python3", "--version"], "3.10.0"))

    # pip
    pip_code, pip_out, _ = run_cmd(["pip3", "--version"])
    if pip_code == 0:
        results.append(CheckResult("pip", "ok", pip_out))
    else:
        results.append(CheckResult("pip", "fail", "Not found", "Install Python with pip"))

    # uv (fast Python package manager)
    uv_code, uv_out, _ = run_cmd(["uv", "--version"])
    if uv_code == 0:
        results.append(CheckResult("uv", "ok", uv_out))
    else:
        results.append(CheckResult("uv", "warn", "Not installed (optional, very fast)", "pip install uv"))

    # pyenv
    pyenv_code, pyenv_out, _ = run_cmd(["pyenv", "--version"])
    if pyenv_code == 0:
        results.append(CheckResult("pyenv", "ok", pyenv_out))
    else:
        results.append(CheckResult("pyenv", "warn", "Not installed (optional, for version management)", "See github.com/pyenv/pyenv"))

    return results

def check_rust_ecosystem() -> List[CheckResult]:
    results = []

    results.append(check_tool("Rust", ["rustc", "--version"], "1.70.0"))
    results.append(check_tool("Cargo", ["cargo", "--version"], "1.70.0"))

    # rustup
    rustup_code, rustup_out, _ = run_cmd(["rustup", "--version"])
    if rustup_code == 0:
        results.append(CheckResult("rustup", "ok", rustup_out))
    else:
        results.append(CheckResult("rustup", "warn", "Not installed (recommended for version management)", "curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"))

    return results

def check_go_ecosystem() -> List[CheckResult]:
    results = []

    results.append(check_tool("Go", ["go", "version"], "1.21.0"))

    # golangci-lint
    lint_code, lint_out, _ = run_cmd(["golangci-lint", "--version"])
    if lint_code == 0:
        results.append(CheckResult("golangci-lint", "ok", lint_out))
    else:
        results.append(CheckResult("golangci-lint", "warn", "Not installed", "go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest"))

    return results

def check_docker() -> List[CheckResult]:
    results = []

    code, out, _ = run_cmd(["docker", "--version"])
    if code == 0:
        results.append(CheckResult("Docker", "ok", out))

        # Check if daemon running
        daemon_code, _, _ = run_cmd(["docker", "info"])
        if daemon_code == 0:
            results.append(CheckResult("Docker Daemon", "ok", "Running"))
        else:
            results.append(CheckResult("Docker Daemon", "warn", "Not running", "Start Docker Desktop or docker service"))
    else:
        results.append(CheckResult("Docker", "warn", "Not installed", "Install Docker Desktop"))

    # docker-compose
    compose_code, compose_out, _ = run_cmd(["docker", "compose", "version"])
    if compose_code == 0:
        results.append(CheckResult("Docker Compose", "ok", compose_out))
    else:
        results.append(CheckResult("Docker Compose", "warn", "Not available", "Update Docker Desktop"))

    return results

def check_git() -> List[CheckResult]:
    results = []

    results.append(check_tool("Git", ["git", "--version"], "2.30.0"))

    # Git config
    name_code, name, _ = run_cmd(["git", "config", "user.name"])
    email_code, email, _ = run_cmd(["git", "config", "user.email"])

    if name_code == 0 and email_code == 0:
        results.append(CheckResult("Git Identity", "ok", f"{name} <{email}>"))
    else:
        results.append(CheckResult("Git Identity", "fail", "Not configured", "git config --global user.name 'Name'; git config --global user.email 'email'"))

    # GitHub CLI
    gh_code, gh_out, _ = run_cmd(["gh", "--version"])
    if gh_code == 0:
        results.append(CheckResult("GitHub CLI", "ok", gh_out.split('\n')[0]))
    else:
        results.append(CheckResult("GitHub CLI", "warn", "Not installed", "Install gh from cli.github.com"))

    return results

def check_vscode() -> List[CheckResult]:
    results = []

    # Check for VS Code or Cursor
    for editor, cmd in [("VS Code", ["code", "--version"]), ("Cursor", ["cursor", "--version"])]:
        code, out, _ = run_cmd(cmd)
        if code == 0:
            results.append(CheckResult(editor, "ok", out.split('\n')[0]))
            return results

    results.append(CheckResult("Editor (VS Code/Cursor)", "warn", "Not found in PATH", "Install VS Code or Cursor"))
    return results

def check_project_specific(root: Path) -> List[CheckResult]:
    results = []

    # Node project
    if (root / "package.json").exists():
        log_info("Detected Node.js project")
        pj = json.loads((root / "package.json").read_text())

        # Check engines
        if "engines" in pj and "node" in pj["engines"]:
            required = pj["engines"]["node"]
            node_code, node_ver, _ = run_cmd(["node", "--version"])
            if node_code == 0:
                current = node_ver.lstrip('v')
                results.append(CheckResult(f"Node Version Match ({required})",
                    "ok" if _version_satisfies(current, required) else "warn",
                    f"Current: {current}, Required: {required}",
                    f"Use nvm/pnpm/bun to switch versions"))

        # Check if node_modules exists
        if (root / "node_modules").exists():
            results.append(CheckResult("Dependencies", "ok", "node_modules present"))
        else:
            results.append(CheckResult("Dependencies", "warn", "node_modules missing", "Run npm/pnpm/yarn/bun install"))

    # Python project
    if (root / "pyproject.toml").exists() or (root / "requirements.txt").exists():
        log_info("Detected Python project")
        venv = os.environ.get("VIRTUAL_ENV")
        if venv:
            results.append(CheckResult("Virtual Environment", "ok", f"Active: {venv}"))
        else:
            results.append(CheckResult("Virtual Environment", "warn", "Not activated", "python -m venv .venv && source .venv/bin/activate"))

    # Rust project
    if (root / "Cargo.toml").exists():
        log_info("Detected Rust project")
        if (root / "Cargo.lock").exists():
            results.append(CheckResult("Dependencies", "ok", "Cargo.lock present"))
        else:
            results.append(CheckResult("Dependencies", "warn", "Cargo.lock missing", "Run cargo build"))

    # Go project
    if (root / "go.mod").exists():
        log_info("Detected Go project")
        if (root / "go.sum").exists():
            results.append(CheckResult("Dependencies", "ok", "go.sum present"))
        else:
            results.append(CheckResult("Dependencies", "warn", "go.sum missing", "Run go mod tidy"))

    return results

def _version_satisfies(current: str, required: str) -> bool:
    """Simple version range check (supports ^, ~, >=, exact)"""
    import re
    if required.startswith('^'):
        req_major = int(required[1:].split('.')[0])
        cur_major = int(current.split('.')[0])
        return cur_major == req_major
    if required.startswith('~'):
        req_parts = required[1:].split('.')
        cur_parts = current.split('.')
        return cur_parts[0] == req_parts[0] and cur_parts[1] == req_parts[1]
    if required.startswith('>='):
        return tuple(map(int, current.split('.'))) >= tuple(map(int, required[2:].split('.')))
    return current == required

def main():
    print(f"{Colors.BLUE}╔══════════════════════════════════════════╗")
    print(f"║       NexusForge Environment Doctor      ║")
    print(f"╚══════════════════════════════════════════╝{Colors.NC}")
    print()

    root = Path.cwd()
    all_results: List[CheckResult] = []

    # System info
    log_info(f"Platform: {platform.system()} {platform.release()} ({platform.machine()})")
    log_info(f"Shell: {os.environ.get('SHELL', 'unknown')}")
    print()

    # Core tools
    log_info("Checking core development tools...")
    all_results.extend(check_git())
    all_results.extend(check_docker())
    all_results.extend(check_vscode())
    print()

    # Language ecosystems
    log_info("Checking language ecosystems...")
    all_results.extend(check_node_ecosystem())
    all_results.extend(check_python_ecosystem())
    all_results.extend(check_rust_ecosystem())
    all_results.extend(check_go_ecosystem())
    print()

    # Project-specific
    log_info("Checking project-specific setup...")
    all_results.extend(check_project_specific(root))
    print()

    # Summary
    ok = sum(1 for r in all_results if r.status == "ok")
    warn = sum(1 for r in all_results if r.status == "warn")
    fail = sum(1 for r in all_results if r.status == "fail")

    print(f"{Colors.BLUE}{'─' * 50}{Colors.NC}")
    print(f"Summary: {Colors.GREEN}{ok} OK{Colors.NC} | {Colors.YELLOW}{warn} Warnings{Colors.NC} | {Colors.RED}{fail} Failed{Colors.NC}")

    if fail > 0:
        print(f"\n{Colors.RED}Critical issues to fix:{Colors.NC}")
        for r in all_results:
            if r.status == "fail":
                print(f"  ❌ {r.name}: {r.message}")
                if r.fix_hint:
                    print(f"     → {r.fix_hint}")

    if warn > 0:
        print(f"\n{Colors.YELLOW}Recommended improvements:{Colors.NC}")
        for r in all_results:
            if r.status == "warn":
                print(f"  ⚠️  {r.name}: {r.message}")
                if r.fix_hint:
                    print(f"     → {r.fix_hint}")

    if fail == 0 and warn == 0:
        print(f"\n{Colors.GREEN}🎉 All checks passed! Your environment is ready.{Colors.NC}")

    # Exit code
    sys.exit(1 if fail > 0 else 0)

if __name__ == "__main__":
    main()