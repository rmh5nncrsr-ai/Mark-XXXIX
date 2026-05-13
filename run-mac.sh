#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "Checking for Homebrew..."
if ! command -v brew &> /dev/null; then
    echo "Homebrew is required for audio support. Install it with:"
    echo '/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
    echo "Then run this script again."
    exit 1
fi

echo "Checking for PortAudio..."
if ! brew list portaudio &> /dev/null; then
    echo "Installing PortAudio (required for audio)..."
    brew install portaudio
fi

echo "Installing Python dependencies..."
python3 -m pip install -r requirements.txt

if [[ "$(uname)" == "Darwin" ]]; then
    echo "Installing macOS-specific Python dependencies..."
    python3 -m pip install -r requirements-mac.txt
else
    echo "Skipping macOS-specific dependencies because this is not macOS."
fi

echo "Installing Playwright browser dependencies..."
python3 -m playwright install

echo "Starting MARK XXXIX..."
python3 main.py
