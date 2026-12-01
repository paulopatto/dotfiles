param(
    [string]$Distribution = 'Ubuntu'
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command wsl.exe -ErrorAction SilentlyContinue)) {
    throw 'Instale o WSL com wsl --install -d Ubuntu e conclua a configuração do usuário Linux.'
}

$repoRoot = Split-Path -Parent $PSScriptRoot
& wsl.exe --distribution $Distribution --cd $repoRoot --exec bash ./installer/bootstrap-mise.sh
if ($LASTEXITCODE -ne 0) {
    throw "Bootstrap no WSL falhou (código $LASTEXITCODE). Verifique se $Distribution está configurada."
}
