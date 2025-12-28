# MoneyPrinterTurbo Web UI 启动脚本
Write-Host "正在启动 MoneyPrinterTurbo Web UI..." -ForegroundColor Green

# 设置工作目录
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# 设置 PYTHONPATH
$env:PYTHONPATH = $scriptPath

# 激活虚拟环境
Write-Host "激活虚拟环境..." -ForegroundColor Yellow
& ".\venv\Scripts\Activate.ps1"

# 检查虚拟环境是否激活
if ($LASTEXITCODE -ne 0) {
    Write-Host "错误: 无法激活虚拟环境，请确保 venv 目录存在" -ForegroundColor Red
    pause
    exit 1
}

# 启动 Streamlit Web UI
Write-Host "启动 Web UI..." -ForegroundColor Yellow
Write-Host "Web UI 将在浏览器中自动打开，如果没有自动打开，请访问: http://localhost:8501" -ForegroundColor Cyan
Write-Host "按 Ctrl+C 停止服务" -ForegroundColor Yellow
Write-Host ""

streamlit run .\webui\Main.py --browser.gatherUsageStats=False --server.enableCORS=True

