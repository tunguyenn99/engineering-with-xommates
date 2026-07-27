# PowerShell script for Windows environment setup

Write-Host "🚀 [Windows PowerShell] Setting up Engineering With Xommates environment..." -ForegroundColor Cyan

# 1. Check Python installation
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCmd) {
    $pythonCmd = Get-Command python3 -ErrorAction SilentlyContinue
}

if (-not $pythonCmd) {
    Write-Host "❌ Error: Python is not installed or not in PATH. Please install Python and try again." -ForegroundColor Red
    exit 1
}

$pythonExe = $pythonCmd.Source
Write-Host "✅ Python detected: $pythonExe" -ForegroundColor Green

# 2. Create Virtual Environment if not exists
if (-not (Test-Path ".venv")) {
    Write-Host "📦 Creating virtual environment (.venv)..." -ForegroundColor Yellow
    & $pythonExe -m venv .venv
}

# 3. Install dependencies from requirements.txt
if (Test-Path ".venv\Scripts\pip.exe") {
    Write-Host "📥 Installing dependencies from requirements.txt into .venv..." -ForegroundColor Yellow
    & ".venv\Scripts\pip.exe" install -r requirements.txt --quiet
} else {
    Write-Host "📥 Installing dependencies system-wide..." -ForegroundColor Yellow
    & $pythonExe -m pip install -r requirements.txt --quiet
}

# 4. Run validation check
Write-Host "🔍 Running initial validation check..." -ForegroundColor Cyan
if (Test-Path ".venv\Scripts\python.exe") {
    & ".venv\Scripts\python.exe" scripts/validate.py
} else {
    & $pythonExe scripts/validate.py
}

Write-Host "✨ Windows PowerShell setup completed successfully!" -ForegroundColor Green
