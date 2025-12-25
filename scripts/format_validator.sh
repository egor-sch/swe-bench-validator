#!/bin/bash

# Format and lint the validator code
# Usage: ./scripts/format_validator.sh

set -e

# Change to the project root directory
cd "$(dirname "$0")/.."

# Install dev dependencies
uv sync --extra dev

# Run black on validator
echo "Running black on validator..."
# Explicitly set line-length to ensure it's used
uv run black swe_bench_validator/

# Run flake8 on validator
echo "Running flake8 on validator..."
uv run flake8 swe_bench_validator/

echo "✓ Formatting and linting complete!"

