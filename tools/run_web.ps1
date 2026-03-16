param (
    [Parameter(Mandatory=$false)]
    [int]$Port
)

# Obter a ruta do script e a do proxecto
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$ProjectDir = Join-Path $ScriptDir "..\picado_fusa"

# Verificar existencia do proxecto
if (-not (Test-Path $ProjectDir)) {
    Write-Host "ERRO: Non se atopou a carpeta do proxecto en $ProjectDir" -ForegroundColor Red
    exit 1
}

# Cambiar ao directorio do proxecto
Push-Location $ProjectDir

Write-Host "`n===============================================" -ForegroundColor Yellow
Write-Host "   Picado e Fusa - Web Runner (Chrome)" -ForegroundColor Cyan
Write-Host "===============================================`n" -ForegroundColor Yellow

if ($Port) {
    Write-Host "Lanzando no porto: $Port..." -ForegroundColor Green
    flutter run -d chrome --web-port $Port
} else {
    Write-Host "Lanzando no navegador Chrome..." -ForegroundColor Green
    flutter run -d chrome
}

Pop-Location
