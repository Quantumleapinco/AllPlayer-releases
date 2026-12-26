# Installs the latest AllPlayer for the current user:
#   irm https://raw.githubusercontent.com/Quantumleapinco/AllPlayer-releases/main/install.ps1 | iex
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $release = Invoke-RestMethod 'https://api.github.com/repos/Quantumleapinco/AllPlayer-releases/releases/latest' -Headers @{ 'User-Agent' = 'AllPlayer' }
    $asset = $release.assets | Where-Object name -eq 'AllPlayer-Setup.exe'
    if (-not $asset) { throw 'The latest release has no installer.' }
    $file = Join-Path ([IO.Path]::GetTempPath()) "AllPlayer-Setup-$($release.tag_name).exe"
    Write-Host "Downloading AllPlayer $($release.tag_name)..."
    Invoke-WebRequest $asset.browser_download_url -OutFile $file -UseBasicParsing
    if (-not $asset.digest -or "sha256:$((Get-FileHash $file -Algorithm SHA256).Hash)" -ne $asset.digest) {
        Remove-Item $file
        throw 'The download is damaged (checksum mismatch). Nothing was installed.'
    }
    $p = Start-Process $file -ArgumentList '--install', '--silent' -Wait -PassThru
    Remove-Item $file -ErrorAction SilentlyContinue
    if ($p.ExitCode -ne 0) { throw "Installation failed (exit code $($p.ExitCode))." }
    Write-Host 'AllPlayer is installed. Start it from the Start menu.'
}
