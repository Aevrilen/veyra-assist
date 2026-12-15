#requires -Version 5.1
[CmdletBinding(DefaultParameterSetName = 'Create')]
param(
    [Parameter(Mandatory, ParameterSetName = 'Create')]
    [string] $Source,
    [Parameter(Mandatory)]
    [string] $Destination,
    [Parameter(ParameterSetName = 'Create')]
    [string] $ShortcutPath,
    [Parameter(Mandatory, ParameterSetName = 'Verify')]
    [switch] $VerifyOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Assert-FileHash([string] $Path, [string] $Expected) {
    if ((Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ne $Expected) {
        throw ('SHA-256 mismatch: ' + $Path)
    }
}

if (-not [Environment]::Is64BitProcess -or [Environment]::OSVersion.Version.Build -ne 17763) {
    throw 'Use 64-bit Windows PowerShell on Windows 10 LTSC 2019 (build 17763).'
}

$Destination = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)
if ($VerifyOnly) {
    $Source = $Destination
} else {
    $Source = (Get-Item -LiteralPath $Source).FullName
    if (Test-Path -LiteralPath $Destination) { throw ('Destination already exists: ' + $Destination) }
    if ($Destination.StartsWith($Source.TrimEnd('\') + '\', [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Choose a destination outside the original installation.'
    }
    if ($ShortcutPath) {
        $ShortcutPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ShortcutPath)
        if ([IO.Path]::GetExtension($ShortcutPath) -ne '.lnk' -or (Test-Path -LiteralPath $ShortcutPath)) {
            throw 'Choose an unused .lnk path.'
        }
    }
}

# Pin the tested 3.2.3 package before using relative paths from its manifest.
$files = @{
    'release-manifest.json'     = 'FAEB5D0BF49C398545E3C1A703D5F879FC946CF28E0CC1B9E562C0D68E0F2326'
    'release-manifest.json.sig' = 'BE52BD2230F05A29904426E29B7F9375D3BD889DFAACF951F14CA94F38A47B8A'
    'size-report.json'          = '6476079BF342FD5168FEC530E197F8B6316935C0D64A1DA04F0906E296D7F346'
}
$manifestPath = Join-Path $Source 'release-manifest.json'
Assert-FileHash $manifestPath $files['release-manifest.json']
$manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
foreach ($entry in $manifest.files) { $files.Add($entry.path, $entry.sha256) }

$icu = Join-Path ([Environment]::SystemDirectory) 'icuuc.dll'
$signature = Get-AuthenticodeSignature -LiteralPath $icu
if ($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation,') {
    throw 'Expected a valid Microsoft signature on the system ICU library.'
}
$icuHash = (Get-FileHash -LiteralPath $icu -Algorithm SHA256).Hash
foreach ($file in $files.GetEnumerator()) {
    Assert-FileHash (Join-Path $Source $file.Key) $file.Value
}
if (-not $VerifyOnly) {
    New-Item -ItemType Directory -Path $Destination | Out-Null
    foreach ($name in $files.Keys) {
        $target = Join-Path $Destination $name
        [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($target)) | Out-Null
        [IO.File]::Copy((Join-Path $Source $name), $target)
        Assert-FileHash $target $files[$name]
    }
    [IO.File]::Copy($icu, (Join-Path $Destination 'icu.dll'))
}
Assert-FileHash (Join-Path $Destination 'icu.dll') $icuHash

$exe = Join-Path $Destination 'VeyraNativeHost.exe'
if ($ShortcutPath) {
    $shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut($ShortcutPath)
    $shortcut.TargetPath = $exe
    $shortcut.WorkingDirectory = $Destination
    $shortcut.IconLocation = $exe + ',0'
    $shortcut.Description = 'Veyra Assist 3.2.3 | Windows 10 LTSC 2019'
    $shortcut.Save()
}
Write-Output ('Verified {0} package files and local icu.dll. Entry point: {1}' -f $files.Count, $exe)
