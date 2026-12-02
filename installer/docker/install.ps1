$ErrorActionPreference = 'Stop'

winget install --exact --id Docker.DockerDesktop --source winget --accept-source-agreements --accept-package-agreements
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Output 'Abra o Docker Desktop para concluir a configuração.'
