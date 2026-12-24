# Instala ou atualiza o Painel do Carro. Os ajustes salvos no jogo sao mantidos.
param([string]$Vodka = '')
$ErrorActionPreference = 'Stop'
$Pkg = Split-Path -Parent $PSScriptRoot
function Say($m, $c = 'Gray') { Write-Host $m -ForegroundColor $c }
function Test-Vodka($p) { $p -and (Test-Path -LiteralPath (Join-Path $p 'vodka.exe')) }
if (-not (Test-Vodka $Vodka)) {
    $Vodka = ''
    $d = $Pkg
    while ($d) { if (Test-Vodka $d) { $Vodka = $d; break }; $d = Split-Path -Parent $d }
}
if (-not $Vodka) {
    $p = Get-Process vodka-launcher, vodka -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($p -and $p.Path) { $Vodka = Split-Path -Parent $p.Path }
}
if (-not (Test-Vodka $Vodka)) {
    Say 'Escolha a pasta do VODKA (a que tem o arquivo vodka.exe)...' Yellow
    Add-Type -AssemblyName System.Windows.Forms
    while ($true) {
        $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
        $dlg.Description = 'Painel do Carro: escolha a pasta do VODKA (a que tem o vodka.exe)'
        $dlg.ShowNewFolderButton = $false
        if ($dlg.ShowDialog() -ne 'OK') { Say 'Cancelado.' Red; exit 1 }
        if (Test-Vodka $dlg.SelectedPath) { $Vodka = $dlg.SelectedPath; break }
        if (Test-Vodka (Join-Path $dlg.SelectedPath 'VODKA')) { $Vodka = Join-Path $dlg.SelectedPath 'VODKA'; break }
        [System.Windows.Forms.MessageBox]::Show('Essa pasta nao tem o vodka.exe. Escolha a pasta VODKA do jogo.', 'Painel do Carro') | Out-Null
    }
}
$Vodka = (Resolve-Path -LiteralPath $Vodka).ProviderPath.TrimEnd('\')
Say "VODKA encontrado: $Vodka" Green
if (Get-Process vodka, game_scarlett_master -ErrorAction SilentlyContinue) { Say 'Feche o jogo e rode de novo.' Red; exit 1 }

if (-not (Test-Path -LiteralPath "$Vodka\vise_core.dll") -or -not (Test-Path -LiteralPath "$Vodka\plugins\vise-luau.asi")) {
    Say 'Falta o VISE, que faz o mod funcionar.' Red
    Say 'Baixe a versao 0.9.1 em https://github.com/letilav0/VISE/releases , instale e rode este instalador de novo.' Yellow
    exit 1
}
$scripts = Join-Path $Vodka 'scripts'
New-Item -ItemType Directory -Force "$scripts\painel_carro" | Out-Null
Copy-Item "$PSScriptRoot\painel_carro\*" "$scripts\painel_carro\" -Force
Copy-Item "$PSScriptRoot\painel_carro.luau" "$scripts\painel_carro.luau" -Force
Say 'PRONTO! Abra o jogo e entre em um carro.' Cyan
