# Download the latest release (the parts of one zip), join them, unpack and start the installer.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'Coastermaster77/echo-custom-maps'
$here = $PSScriptRoot
$work = Join-Path $here 'download'
$dest = Join-Path $here 'Echo Custom Maps'
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $rel = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest" -Headers @{ 'User-Agent' = 'echo-custom-maps' }
} catch {
    Write-Host "Could not read the releases of $repo. (Is it public yet, and is there a release?)" -ForegroundColor Red
    exit 1
}
$parts = @($rel.assets | Where-Object { $_.name -like 'echo-custom-maps.zip.*' } | Sort-Object name)
if (-not $parts) { Write-Host 'That release has no map files.' -ForegroundColor Red; exit 1 }
New-Item -ItemType Directory -Force -Path $work | Out-Null
$i = 0
foreach ($a in $parts) {
    $i++
    $f = Join-Path $work $a.name
    if ((Test-Path $f) -and (Get-Item $f).Length -eq $a.size) { Write-Host "Part $i of $($parts.Count): already downloaded"; continue }
    Write-Host ("Part {0} of {1}: downloading {2:N0} MB ..." -f $i, $parts.Count, ($a.size / 1MB))
    Start-BitsTransfer -Source $a.browser_download_url -Destination $f
    if ((Get-Item $f).Length -ne $a.size) { Write-Host 'Download incomplete: run this again.' -ForegroundColor Red; exit 1 }
}
Write-Host 'Joining and unpacking ...'
$zip = Join-Path $work 'echo-custom-maps.zip'
$out = [IO.File]::Create($zip)
try { foreach ($a in $parts) { $in = [IO.File]::OpenRead((Join-Path $work $a.name)); try { $in.CopyTo($out) } finally { $in.Close() } } } finally { $out.Close() }
if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::ExtractToDirectory($zip, $dest)
Remove-Item $work -Recurse -Force
Write-Host "Done: $dest"
Start-Process -FilePath (Join-Path $dest 'CustomMapInstaller.exe') -WorkingDirectory $dest
