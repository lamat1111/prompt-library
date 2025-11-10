# Set PROMPT_LIBRARY_PATH environment variable system-wide
# Run this as Administrator

$envVarName = "PROMPT_LIBRARY_PATH"
$envVarValue = "D:\.prompt-library"

Write-Host "Setting system-wide environment variable..." -ForegroundColor Cyan
Write-Host "Variable: $envVarName" -ForegroundColor Yellow
Write-Host "Value: $envVarValue" -ForegroundColor Yellow
Write-Host ""

try {
    # Set for SYSTEM (all users)
    [System.Environment]::SetEnvironmentVariable($envVarName, $envVarValue, [System.EnvironmentVariableTarget]::Machine)

    Write-Host "✅ Environment variable set successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "⚠️  IMPORTANT: You need to restart your terminal/PowerShell for the change to take effect." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "After restarting, verify with:" -ForegroundColor Cyan
    Write-Host "  echo `$env:PROMPT_LIBRARY_PATH" -ForegroundColor White
    Write-Host ""
    Write-Host "Then test the CLI:" -ForegroundColor Cyan
    Write-Host "  prompt-library-cli prompt list" -ForegroundColor White

} catch {
    Write-Host "❌ Error: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "This script must be run as Administrator!" -ForegroundColor Yellow
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}
