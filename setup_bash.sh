#!/usr/bin/env bash

set -e

echo "🚀 [Linux/macOS] Setting up Engineering With Xommates environment..."

# 1. Check Python 3 installation
if ! command -v python3 &> /dev/null; then
    echo "❌ Error: python3 is not installed. Please install Python 3 and try again."
    exit 1
fi

echo "✅ Python 3 detected: $(python3 --version)"

# 2. Grant executable permissions to scripts
echo "🔑 Setting executable permissions for scripts..."
chmod +x setup_bash.sh scripts/*.py 2>/dev/null || true

# 3. Create virtual environment if ensurepip is available
if python3 -m venv --help &> /dev/null; then
    if [ ! -d ".venv" ] || [ ! -f ".venv/bin/activate" ]; then
        rm -rf .venv 2>/dev/null || true
        python3 -m venv .venv 2>/dev/null || true
    fi
fi

# 4. Install dependencies if .venv exists or pip is available
if [ -f ".venv/bin/pip" ]; then
    echo "📥 Installing dependencies into .venv..."
    .venv/bin/pip install -r requirements.txt -q 2>/dev/null || true
elif command -v pip3 &> /dev/null; then
    echo "📥 Attempting dependency installation..."
    pip3 install -r requirements.txt --break-system-packages -q 2>/dev/null || true
fi

# 5. Run initial validation check
echo "🔍 Running initial validation check..."
if [ -f ".venv/bin/python" ]; then
    .venv/bin/python scripts/validate.py
else
    python3 scripts/validate.py
fi

echo "✨ Linux/macOS setup completed successfully!"
