# Download the maps (big parts, only when they changed) plus the small update, unpack and start the installer.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'Coastermaster77/echo-custom-maps'
$here = $PSScriptRoot
$work = Join-Path $here 'download'
$dest = Join-Path $here 'Echo Custom Maps'
$hdr = @{ 'User-Agent' = 'echo-custom-maps' }
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $rels = @(Invoke-RestMethod "https://api.github.com/repos/$repo/releases" -Headers $hdr)
} catch {
    Write-Host "Could not read the releases of $repo. (Is it public yet, and is there a release?)" -ForegroundColor Red
    exit 1
}
# The base = newest release that carries the big map parts. The update = newest release with the small update zip.
$base = $rels | Where-Object { $_.assets | Where-Object { $_.name -like 'echo-custom-maps.zip.*' } } | Select-Object -First 1
$upd = $rels | Where-Object { $_.assets | Where-Object { $_.name -eq 'echo-custom-maps-update.zip' } } | Select-Object -First 1
if (-not $base) { Write-Host 'No release has the map files.' -ForegroundColor Red; exit 1 }
$baseMark = Join-Path $dest 'base.txt'
$haveBase = (Test-Path (Join-Path $dest 'CustomMapInstaller.exe')) -and (Test-Path $baseMark) -and ((Get-Content $baseMark -Raw).Trim() -eq $base.tag_name)
if ($haveBase) {
    Write-Host "Maps already downloaded ($($base.tag_name)): only the small update is fetched."
} else {
    $parts = @($base.assets | Where-Object { $_.name -like 'echo-custom-maps.zip.*' } | Sort-Object name)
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
    Set-Content -Path $baseMark -Value $base.tag_name
    if (Test-Path (Join-Path $dest 'update.txt')) { Remove-Item (Join-Path $dest 'update.txt') -Force }
}
if ($upd) {
    $updMark = Join-Path $dest 'update.txt'
    $stamp = "$($upd.tag_name)"
    if ((Test-Path $updMark) -and ((Get-Content $updMark -Raw).Trim() -eq $stamp)) {
        Write-Host "Update $stamp is already applied."
    } else {
        $a = $upd.assets | Where-Object { $_.name -eq 'echo-custom-maps-update.zip' } | Select-Object -First 1
        New-Item -ItemType Directory -Force -Path $work | Out-Null
        $uz = Join-Path $work $a.name
        Write-Host ("Downloading update {0} ({1:N1} MB) ..." -f $stamp, ($a.size / 1MB))
        Start-BitsTransfer -Source $a.browser_download_url -Destination $uz
        if ((Get-Item $uz).Length -ne $a.size) { Write-Host 'Download incomplete: run this again.' -ForegroundColor Red; exit 1 }
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $za = [IO.Compression.ZipFile]::OpenRead($uz)
        try {
            foreach ($e in $za.Entries) {
                if ($e.FullName.EndsWith('/')) { continue }
                $target = Join-Path $dest $e.FullName
                New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
                [IO.Compression.ZipFileExtensions]::ExtractToFile($e, $target, $true)
            }
        } finally { $za.Dispose() }
        Remove-Item $work -Recurse -Force
        Set-Content -Path $updMark -Value $stamp
        Write-Host "Update $stamp applied."
    }
}
Write-Host "Done: $dest"
Start-Process -FilePath (Join-Path $dest 'CustomMapInstaller.exe') -WorkingDirectory $dest
