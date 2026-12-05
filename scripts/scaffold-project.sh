#!/usr/bin/env bash
# scaffold-project.sh — Create a standardized project structure in seconds
# Part of NexusForge AI Developer Toolkit
# Usage: ./scaffold-project.sh <project-name> [template]
# Templates: node, python, go, rust, cli, web, api

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_info()  { echo -e "${BLUE}[INFO]${NC} $*"; }
log_ok()    { echo -e "${GREEN}[OK]${NC}  $*"; }
log_warn()  { echo -e "${YELLOW}[WARN]${NC} $*"; }
log_error() { echo -e "${RED}[ERROR]${NC} $*" >&2; }

show_help() {
  cat <<EOF
Usage: $0 <project-name> [template]

Create a standardized project structure with best practices built in.

Templates:
  node      Node.js/TypeScript library or CLI (default)
  python    Python package with pyproject.toml
  go        Go module with standard layout
  rust      Cargo workspace
  cli       Cross-language CLI template
  web       Modern web app (Vite + React/TS)
  api       REST API (FastAPI / Express / Gin)

Examples:
  $0 my-awesome-lib
  $0 my-api api
  $0 my-cli cli
EOF
}

# Defaults
PROJECT_NAME="${1:-}"
TEMPLATE="${2:-node}"

if [[ -z "$PROJECT_NAME" || "$PROJECT_NAME" == "-h" || "$PROJECT_NAME" == "--help" ]]; then
  show_help
  exit 0
fi

# Validate project name
if [[ ! "$PROJECT_NAME" =~ ^[a-z0-9-]+$ ]]; then
  log_error "Project name must be lowercase alphanumeric with hyphens only"
  exit 1
fi

if [[ -d "$PROJECT_NAME" ]]; then
  log_error "Directory '$PROJECT_NAME' already exists"
  exit 1
fi

log_info "Creating project: $PROJECT_NAME (template: $TEMPLATE)"

# Template definitions
create_node() {
  mkdir -p "$PROJECT_NAME"/{src,tests,docs,.github/workflows}

  cat > "$PROJECT_NAME/package.json" <<'PKG'
{
  "name": "{{PROJECT_NAME}}",
  "version": "0.1.0",
  "description": "",
  "type": "module",
  "main": "dist/index.js",
  "types": "dist/index.d.ts",
  "exports": {
    ".": {
      "types": "./dist/index.d.ts",
      "import": "./dist/index.js",
      "require": "./dist/index.cjs"
    }
  },
  "scripts": {
    "build": "tsc && tsc -p tsconfig.cjs.json",
    "dev": "tsc --watch",
    "test": "vitest run",
    "test:watch": "vitest",
    "lint": "eslint src --ext ts",
    "format": "prettier --write \"src/**/*.ts\"",
    "typecheck": "tsc --noEmit",
    "prepublishOnly": "npm run build && npm run test && npm run lint"
  },
  "keywords": [],
  "author": "",
  "license": "MIT",
  "devDependencies": {
    "@types/node": "^20.0.0",
    "eslint": "^8.0.0",
    "prettier": "^3.0.0",
    "typescript": "^5.0.0",
    "vitest": "^1.0.0"
  },
  "engines": { "node": ">=18" }
}
PKG

  cat > "$PROJECT_NAME/tsconfig.json" <<'TS'
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "NodeNext",
    "moduleResolution": "NodeNext",
    "lib": ["ES2022"],
    "outDir": "./dist",
    "rootDir": "./src",
    "declaration": true,
    "declarationMap": true,
    "sourceMap": true,
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true,
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noUncheckedIndexedAccess": true
  },
  "include": ["src/**/*"],
  "exclude": ["node_modules", "dist", "tests"]
}
TS

  cat > "$PROJECT_NAME/tsconfig.cjs.json" <<'TS'
{
  "extends": "./tsconfig.json",
  "compilerOptions": {
    "module": "CommonJS",
    "outDir": "./dist/cjs"
  }
}
TS

  cat > "$PROJECT_NAME/.eslintrc.json" <<'ESLINT'
{
  "root": true,
  "env": { "es2022": true, "node": true },
  "extends": ["eslint:recommended", "plugin:@typescript-eslint/recommended"],
  "parser": "@typescript-eslint/parser",
  "parserOptions": { "ecmaVersion": "latest", "sourceType": "module" },
  "plugins": ["@typescript-eslint"],
  "rules": {
    "@typescript-eslint/no-explicit-any": "warn",
    "@typescript-eslint/no-unused-vars": ["error", { "argsIgnorePattern": "^_" }]
  }
}
ESLINT

  cat > "$PROJECT_NAME/.prettierrc" <<'PRETTIER'
{ "semi": true, "singleQuote": true, "tabWidth": 2, "trailingComma": "es5", "printWidth": 100 }
PRETTIER

  cat > "$PROJECT_NAME/vitest.config.ts" <<'VITEST'
import { defineConfig } from 'vitest/config';
export default defineConfig({ test: { environment: 'node', include: ['tests/**/*.test.ts'] } });
VITEST

  cat > "$PROJECT_NAME/src/index.ts" <<'SRC'
/**
 * {{PROJECT_NAME}} - Main entry point
 */
export function hello(name: string = 'World'): string {
  return `Hello, ${name}!`;
}

export interface Config {
  option?: string;
}
SRC

  cat > "$PROJECT_NAME/tests/index.test.ts" <<'TEST'
import { describe, it, expect } from 'vitest';
import { hello } from '../src';

describe('hello', () => {
  it('greets with default name', () => {
    expect(hello()).toBe('Hello, World!');
  });
  it('greets with custom name', () => {
    expect(hello('NexusForge')).toBe('Hello, NexusForge!');
  });
});
TEST

  cat > "$PROJECT_NAME/README.md" <<'README'
# {{PROJECT_NAME}}

> Description goes here

## Install
```bash
npm install {{PROJECT_NAME}}
```

## Usage
```typescript
import { hello } from '{{PROJECT_NAME}}';
console.log(hello('NexusForge'));
```

## Scripts
- `npm run build` — Compile to dist/
- `npm run test` — Run tests
- `npm run lint` — Lint source
- `npm run format` — Format with Prettier

## License
MIT
README

  cat > "$PROJECT_NAME/.gitignore" <<'GITIGNORE'
node_modules
dist
*.log
.DS_Store
coverage
.env
.env.local
GITIGNORE

  cat > "$PROJECT_NAME/.github/workflows/ci.yml" <<'CI'
name: CI
on: [push, pull_request]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: '20', cache: 'npm' }
      - run: npm ci
      - run: npm run typecheck
      - run: npm run lint
      - run: npm run test
      - run: npm run build
CI
}

create_python() {
  mkdir -p "$PROJECT_NAME"/{src/"$PROJECT_NAME",tests,docs,.github/workflows}

  cat > "$PROJECT_NAME/pyproject.toml" <<'TOML'
[build-system]
requires = ["setuptools>=68", "wheel"]
build-backend = "setuptools.build_meta"

[project]
name = "{{PROJECT_NAME}}"
version = "0.1.0"
description = ""
readme = "README.md"
license = {text = "MIT"}
authors = [{name = "", email = ""}]
requires-python = ">=3.10"
dependencies = []
classifiers = [
  "Programming Language :: Python :: 3",
  "License :: OSI Approved :: MIT License",
  "Operating System :: OS Independent",
]

[project.optional-dependencies]
dev = ["pytest>=7", "pytest-cov", "ruff", "mypy", "pre-commit"]
docs = ["mkdocs", "mkdocstrings[python]"]

[tool.setuptools.packages.find]
where = ["src"]

[tool.ruff]
line-length = 100
target-version = "py310"
select = ["E", "F", "I", "W", "UP", "B", "C4", "PTH"]

[tool.mypy]
python_version = "3.10"
strict = true
warn_return_any = true
warn_unused_configs = true
disallow_untyped_defs = true

[tool.pytest.ini_options]
testpaths = ["tests"]
python_files = ["test_*.py"]
python_functions = ["test_*"]
addopts = "-v --cov=src --cov-report=term-missing"

[tool.coverage.run]
source = ["src"]
TOML

  cat > "$PROJECT_NAME/src/__init__.py" <<'PY'
"""{{PROJECT_NAME}} - Main package."""
from .core import hello

__all__ = ["hello"]
__version__ = "0.1.0"
PY

  cat > "$PROJECT_NAME/src/core.py" <<'PY'
"""Core functionality."""

def hello(name: str = "World") -> str:
    """Return a greeting."""
    return f"Hello, {name}!"
PY

  cat > "$PROJECT_NAME/tests/test_core.py" <<'PY'
import pytest
from {{PROJECT_NAME}}.core import hello

def test_hello_default():
    assert hello() == "Hello, World!"

def test_hello_custom():
    assert hello("NexusForge") == "Hello, NexusForge!"
PY

  cat > "$PROJECT_NAME/README.md" <<'README'
# {{PROJECT_NAME}}

> Description goes here

## Install
```bash
pip install {{PROJECT_NAME}}
```

## Development
```bash
pip install -e ".[dev]"
pre-commit install
pytest
ruff check src tests
mypy src
```

## License
MIT
README

  cat > "$PROJECT_NAME/.gitignore" <<'GITIGNORE'
__pycache__
*.pyc
.pytest_cache
.mypy_cache
.ruff_cache
dist
build
*.egg-info
.env
.coverage
htmlcov
.DS_Store
GITIGNORE

  cat > "$PROJECT_NAME/.github/workflows/ci.yml" <<'CI'
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with: { python-version: '3.11', cache: 'pip' }
      - run: pip install -e ".[dev]"
      - run: ruff check src tests
      - run: mypy src
      - run: pytest
CI
}

create_go() {
  mkdir -p "$PROJECT_NAME"/{cmd/"$PROJECT_NAME",internal/pkg,docs,.github/workflows}

  cat > "$PROJECT_NAME/go.mod" <<'MOD'
module github.com/user/{{PROJECT_NAME}}

go 1.22

// Dependencies will be added here
MOD

  cat > "$PROJECT_NAME/cmd/{{PROJECT_NAME}}/main.go" <<'GO'
package main

import (
	"fmt"
	"os"
)

func main() {
	if len(os.Args) > 1 {
		fmt.Printf("Hello, %s!\n", os.Args[1])
	} else {
		fmt.Println("Hello, World!")
	}
}
GO

  cat > "$PROJECT_NAME/internal/pkg/core.go" <<'GO'
package pkg

func Hello(name string) string {
	if name == "" {
		name = "World"
	}
	return "Hello, " + name + "!"
}
GO

  cat > "$PROJECT_NAME/internal/pkg/core_test.go" <<'GO'
package pkg

import "testing"

func TestHello(t *testing.T) {
	tests := []struct {
		name     string
		input    string
		expected string
	}{
		{"default", "", "Hello, World!"},
		{"custom", "NexusForge", "Hello, NexusForge!"},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			if got := Hello(tc.input); got != tc.expected {
				t.Errorf("Hello(%q) = %q, want %q", tc.input, got, tc.expected)
			}
		})
	}
}
GO

  cat > "$PROJECT_NAME/Makefile" <<'MK'
.PHONY: build test lint fmt vet

build:
	go build -o bin/{{PROJECT_NAME}} ./cmd/{{PROJECT_NAME}}

test:
	go test -v -race -coverprofile=coverage.out ./...

lint:
	golangci-lint run

fmt:
	go fmt ./...

vet:
	go vet ./...

install-tools:
	go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
MK

  cat > "$PROJECT_NAME/README.md" <<'README'
# {{PROJECT_NAME}}

> Description goes here

## Build
```bash
make build
./bin/{{PROJECT_NAME}} [name]
```

## Test
```bash
make test
```

## License
MIT
README

  cat > "$PROJECT_NAME/.gitignore" <<'GITIGNORE'
bin/
*.exe
coverage.out
.env
.DS_Store
GITIGNORE

  cat > "$PROJECT_NAME/.github/workflows/ci.yml" <<'CI'
name: CI
on: [push, pull_request]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-go@v5
        with: { go-version: '1.22', cache: true }
      - run: go vet ./...
      - run: go test -race -coverprofile=coverage.out ./...
      - run: go build -o bin/{{PROJECT_NAME}} ./cmd/{{PROJECT_NAME}}
CI
}

create_rust() {
  mkdir -p "$PROJECT_NAME"/{src,tests,docs,.github/workflows}

  cat > "$PROJECT_NAME/Cargo.toml" <<'TOML'
[package]
name = "{{PROJECT_NAME}}"
version = "0.1.0"
edition = "2021"
license = "MIT"
description = ""
repository = "https://github.com/user/{{PROJECT_NAME}}"

[lib]
name = "{{PROJECT_NAME}}"
path = "src/lib.rs"

[[bin]]
name = "{{PROJECT_NAME}}"
path = "src/main.rs"

[dependencies]
clap = { version = "4", features = ["derive"] }
anyhow = "1"
serde = { version = "1", features = ["derive"] }
serde_json = "1"
thiserror = "1"
tracing = "0.1"
tracing-subscriber = { version = "0.3", features = ["env-filter"] }

[dev-dependencies]
pretty_assertions = "1"
TOML

  cat > "$PROJECT_NAME/src/lib.rs" <<'RS'
/// {{PROJECT_NAME}} core library
pub fn hello(name: Option<&str>) -> String {
    format!("Hello, {}!", name.unwrap_or("World"))
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn test_hello_default() { assert_eq!(hello(None), "Hello, World!"); }
    #[test]
    fn test_hello_custom() { assert_eq!(hello(Some("NexusForge")), "Hello, NexusForge!"); }
}
RS

  cat > "$PROJECT_NAME/src/main.rs" <<'RS'
use clap::Parser;
use {{PROJECT_NAME}}::hello;

#[derive(Parser)]
#[command(name = "{{PROJECT_NAME}}", version, about)]
struct Cli {
    /// Name to greet
    name: Option<String>,
}

fn main() {
    let cli = Cli::parse();
    println!("{}", hello(cli.name.as_deref()));
}
RS

  cat > "$PROJECT_NAME/tests/integration_test.rs" <<'RS'
use {{PROJECT_NAME}}::hello;

#[test]
fn cli_integration() {
    assert_eq!(hello(Some("test")), "Hello, test!");
}
RS

  cat > "$PROJECT_NAME/README.md" <<'README'
# {{PROJECT_NAME}}

> Description goes here

## Build & Run
```bash
cargo build --release
./target/release/{{PROJECT_NAME}} [name]
```

## Test
```bash
cargo test
```

## License
MIT
README

  cat > "$PROJECT_NAME/.gitignore" <<'GITIGNORE'
target/
**/*.rs.bk
Cargo.lock
.env
.DS_Store
GITIGNORE

  cat > "$PROJECT_NAME/.github/workflows/ci.yml" <<'CI'
name: CI
on: [push, pull_request]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: dtolnay/rust-toolchain@stable
        with: { components: clippy, rustfmt }
      - run: cargo fmt --check
      - run: cargo clippy -- -D warnings
      - run: cargo test --workspace
      - run: cargo build --release
CI
}

create_cli() {
  log_info "CLI template creates a cross-language starter — choose implementation:"
  echo "  1) Node/TypeScript (oclif)"
  echo "  2) Python (click/typer)"
  echo "  3) Go (cobra)"
  echo "  4) Rust (clap)"
  read -rp "Choice [1-4]: " choice
  case $choice in
    1) TEMPLATE="node" && create_node ;;
    2) TEMPLATE="python" && create_python ;;
    3) TEMPLATE="go" && create_go ;;
    4) TEMPLATE="rust" && create_rust ;;
    *) log_error "Invalid choice" && exit 1 ;;
  esac
  return
}

create_web() {
  mkdir -p "$PROJECT_NAME"/{src,public,tests,.github/workflows}

  cat > "$PROJECT_NAME/package.json" <<'PKG'
{
  "name": "{{PROJECT_NAME}}",
  "version": "0.1.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc && vite build",
    "preview": "vite preview",
    "test": "vitest run",
    "lint": "eslint src --ext ts,tsx",
    "format": "prettier --write \"src/**/*.{ts,tsx,css,md}\""
  },
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "@types/react": "^18.2.0",
    "@types/react-dom": "^18.2.0",
    "@vitejs/plugin-react": "^4.2.0",
    "eslint": "^8.0.0",
    "prettier": "^3.0.0",
    "typescript": "^5.0.0",
    "vite": "^5.0.0",
    "vitest": "^1.0.0"
  }
}
PKG

  cat > "$PROJECT_NAME/tsconfig.json" <<'TS'
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true
  },
  "include": ["src"],
  "references": [{ "path": "./tsconfig.node.json" }]
}
TS

  cat > "$PROJECT_NAME/tsconfig.node.json" <<'TS'
{
  "compilerOptions": {
    "composite": true,
    "skipLibCheck": true,
    "module": "ESNext",
    "moduleResolution": "bundler",
    "allowSyntheticDefaultImports": true,
    "strict": true
  },
  "include": ["vite.config.ts"]
}
TS

  cat > "$PROJECT_NAME/vite.config.ts" <<'VITE'
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
export default defineConfig({ plugins: [react()], test: { environment: 'jsdom' } });
VITE

  cat > "$PROJECT_NAME/index.html" <<'HTML'
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>{{PROJECT_NAME}}</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
HTML

  cat > "$PROJECT_NAME/src/main.tsx" <<'TSX'
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';
import './index.css';

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode><App /></React.StrictMode>
);
TSX

  cat > "$PROJECT_NAME/src/App.tsx" <<'TSX'
export default function App() {
  return (
    <div style={{ padding: '2rem', fontFamily: 'system-ui' }}>
      <h1>🚀 {{PROJECT_NAME}}</h1>
      <p>Modern React + TypeScript + Vite starter</p>
      <p>Edit <code>src/App.tsx</code> to get started</p>
    </div>
  );
}
TSX

  cat > "$PROJECT_NAME/src/index.css" <<'CSS'
* { box-sizing: border-box; }
body { margin: 0; min-height: 100vh; }
CSS

  cat > "$PROJECT_NAME/README.md" <<'README'
# {{PROJECT_NAME}}

> Modern React + TypeScript + Vite starter

## Develop
```bash
npm install
npm run dev
```

## Build
```bash
npm run build
npm run preview
```

## Test
```bash
npm run test
```

## License
MIT
README

  cat > "$PROJECT_NAME/.gitignore" <<'GITIGNORE'
node_modules
dist
dist-ssr
*.local
.env
.DS_Store
coverage
GITIGNORE

  cat > "$PROJECT_NAME/.github/workflows/ci.yml" <<'CI'
name: CI
on: [push, pull_request]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: '20', cache: 'npm' }
      - run: npm ci
      - run: npm run lint
      - run: npm run test
      - run: npm run build
CI
}

create_api() {
  log_info "API template — choose framework:"
  echo "  1) FastAPI (Python)"
  echo "  2) Express (Node/TypeScript)"
  echo "  3) Gin (Go)"
  read -rp "Choice [1-3]: " choice
  case $choice in
    1)
      mkdir -p "$PROJECT_NAME"/{app,tests,.github/workflows}
      cat > "$PROJECT_NAME/pyproject.toml" <<'TOML'
[build-system]
requires = ["setuptools>=68", "wheel"]
build-backend = "setuptools.build_meta"

[project]
name = "{{PROJECT_NAME}}"
version = "0.1.0"
description = "FastAPI REST API"
requires-python = ">=3.10"
dependencies = [
  "fastapi>=0.109",
  "uvicorn[standard]>=0.27",
  "pydantic>=2.6",
  "pydantic-settings>=2.2",
  "sqlalchemy>=2.0",
  "alembic>=1.13",
  "asyncpg>=0.29",
  "python-jose[cryptography]>=3.3",
  "passlib[bcrypt]>=1.7",
  "httpx>=0.26",
]
classifiers = ["Programming Language :: Python :: 3", "License :: OSI Approved :: MIT License"]

[project.optional-dependencies]
dev = ["pytest>=7", "pytest-asyncio", "pytest-cov", "ruff", "mypy", "pre-commit"]

[tool.ruff]
line-length = 100
target-version = "py310"

[tool.mypy]
python_version = "3.10"
strict = true
TOML

      cat > "$PROJECT_NAME/app/main.py" <<'PY'
from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(title="{{PROJECT_NAME}}", version="0.1.0")

class HealthResponse(BaseModel):
    status: str = "ok"

@app.get("/health", response_model=HealthResponse)
async def health():
    return HealthResponse()

class HelloResponse(BaseModel):
    message: str

@app.get("/hello/{name}", response_model=HelloResponse)
async def hello(name: str):
    return HelloResponse(message=f"Hello, {name}!")
PY

      cat > "$PROJECT_NAME/tests/test_main.py" <<'PY'
import pytest
from httpx import AsyncClient, ASGITransport
from app.main import app

@pytest.mark.asyncio
async def test_health():
    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as ac:
        resp = await ac.get("/health")
    assert resp.status_code == 200
    assert resp.json()["status"] == "ok"

@pytest.mark.asyncio
async def test_hello():
    async with AsyncClient(transport=ASGITransport(app=app), base_url="http://test") as ac:
        resp = await ac.get("/hello/NexusForge")
    assert resp.status_code == 200
    assert resp.json()["message"] == "Hello, NexusForge!"
PY

      cat > "$PROJECT_NAME/README.md" <<'README'
# {{PROJECT_NAME}} — FastAPI REST API

## Develop
```bash
pip install -e ".[dev]"
uvicorn app.main:app --reload
```

## Test
```bash
pytest
```

## License
MIT
README
      ;;
    2)
      TEMPLATE="node"
      create_node
      # Overwrite with Express-specific files
      cat > "$PROJECT_NAME/src/index.ts" <<'SRC'
import express, { Request, Response } from 'express';

const app = express();
app.use(express.json());

app.get('/health', (_req: Request, res: Response) => {
  res.json({ status: 'ok' });
});

app.get('/hello/:name', (req: Request, res: Response) => {
  res.json({ message: `Hello, ${req.params.name}!` });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));

export default app;
SRC
      ;;
    3)
      create_go
      # Overwrite with Gin-specific files
      cat > "$PROJECT_NAME/go.mod" <<'MOD'
module github.com/user/{{PROJECT_NAME}}

go 1.22

require github.com/gin-gonic/gin v1.9.1
MOD

      cat > "$PROJECT_NAME/cmd/{{PROJECT_NAME}}/main.go" <<'GO'
package main

import (
	"github.com/gin-gonic/gin"
)

func main() {
	r := gin.Default()
	r.GET("/health", func(c *gin.Context) {
		c.JSON(200, gin.H{"status": "ok"})
	})
	r.GET("/hello/:name", func(c *gin.Context) {
		c.JSON(200, gin.H{"message": "Hello, " + c.Param("name") + "!"})
	})
	r.Run(":3000")
}
GO
      ;;
    *) log_error "Invalid choice" && exit 1 ;;
  esac
  return
}

# Dispatch template
case $TEMPLATE in
  node)    create_node ;;
  python)  create_python ;;
  go)      create_go ;;
  rust)    create_rust ;;
  cli)     create_cli ;;
  web)     create_web ;;
  api)     create_api ;;
  *)       log_error "Unknown template: $TEMPLATE" && show_help && exit 1 ;;
esac

# Replace placeholder in all generated files
find "$PROJECT_NAME" -type f -name "*.md" -o -name "*.json" -o -name "*.toml" -o -name "*.ts" -o -name "*.tsx" -o -name "*.py" -o -name "*.go" -o -name "*.rs" -o -name "*.yml" -o -name "*.yaml" -o -name "Makefile" | xargs sed -i "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" 2>/dev/null || true

log_ok "Project '$PROJECT_NAME' created successfully!"
echo
log_info "Next steps:"
echo "  cd $PROJECT_NAME"
case $TEMPLATE in
  node|web)    echo "  npm install && npm run dev" ;;
  python)      echo "  pip install -e .[dev]" ;;
  go)          echo "  make build" ;;
  rust)        echo "  cargo build" ;;
esac
echo "  # Happy coding! 🚀"