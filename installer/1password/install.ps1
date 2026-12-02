param([switch]$CliOnly)

$ErrorActionPreference = 'Stop'

$packages = @('AgileBits.1Password.CLI')
if (-not $CliOnly) {
    $packages += 'AgileBits.1Password'
}

foreach ($package in $packages) {
    winget list --id $package --exact --source winget --accept-source-agreements
    if ($LASTEXITCODE -eq 0) {
        continue
    }

    winget install --id $package --exact --source winget --accept-source-agreements --accept-package-agreements
    if ($LASTEXITCODE -ne 0) {
        throw "Falha ao instalar $package (winget: $LASTEXITCODE)."
    }
}

$env:Path += ';' + [Environment]::GetEnvironmentVariable('Path', 'Machine') +
    ';' + [Environment]::GetEnvironmentVariable('Path', 'User')

op --version
if ($LASTEXITCODE -ne 0) {
    throw "Falha ao verificar a versão de op ($LASTEXITCODE)."
}
