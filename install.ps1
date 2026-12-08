# Installs everything under content/ into a project directory or, when no
# path is entered, into the user-level ~/.claude directory.
# Keep the behaviour identical to install.sh.
$ErrorActionPreference = 'Stop'

function Stop-Install([string]$Message) {
    [Console]::Error.WriteLine("Error: $Message")
    exit 1
}

$sep = [IO.Path]::DirectorySeparatorChar
$contentDir = Join-Path $PSScriptRoot 'content'
if (-not (Test-Path -LiteralPath $contentDir -PathType Container)) {
    Stop-Install "content directory not found: $contentDir"
}
$homeDir = $env:USERPROFILE
if (-not $homeDir) { $homeDir = $env:HOME }
if (-not $homeDir) { Stop-Install 'USERPROFILE or HOME is not set' }

$target = Read-Host 'Target path (empty for user level)'
if ($null -eq $target) { $target = '' }
$target = $target.Trim()

# Resolve the directory that receives the files.
$userLevel = $target -eq ''
if ($userLevel) {
    $root = Join-Path $homeDir '.claude'
} else {
    if ($target -eq '~') {
        $root = $homeDir
    } elseif ($target.StartsWith('~/') -or $target.StartsWith('~\')) {
        $root = Join-Path $homeDir $target.Substring(2)
    } else {
        $root = $target
    }
    $root = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($root)
    if ($root.Length -gt [IO.Path]::GetPathRoot($root).Length) {
        $root = $root.TrimEnd('\', '/')
    }
}

# Build the file list from content/. At user level the files below
# content/.claude/ go directly into ~/.claude/.
$rels = @(Get-ChildItem -LiteralPath $contentDir -Recurse -File -Force |
    ForEach-Object { $_.FullName.Substring($contentDir.Length + 1).Replace('\', '/') })
if ($rels.Count -eq 0) { Stop-Install "no files found in $contentDir" }
[Array]::Sort($rels, [StringComparer]::Ordinal)

$sources = @()
$dests = @()
foreach ($rel in $rels) {
    $sources += Join-Path $contentDir $rel.Replace('/', $sep)
    if ($userLevel -and $rel.StartsWith('.claude/')) {
        $rel = $rel.Substring('.claude/'.Length)
    }
    $dests += Join-Path $root $rel.Replace('/', $sep)
}

$duplicates = @($dests | Group-Object | Where-Object { $_.Count -gt 1 } |
    ForEach-Object { $_.Name })
if ($duplicates.Count -gt 0) {
    Stop-Install ("several files map to the same target:`n" + ($duplicates -join "`n"))
}

# Check every path before anything is written: a target file may only
# exist if it is equal to the file to install, and no file may be in the
# way of a directory that has to be created.
$conflicts = @()
$newDirs = @()
$copySources = @()
$copyDests = @()
$unchanged = @()
for ($i = 0; $i -lt $sources.Count; $i++) {
    $dest = $dests[$i]
    if (Test-Path -LiteralPath $dest) {
        $equal = $false
        if (Test-Path -LiteralPath $dest -PathType Leaf) {
            $equal = (Get-FileHash -LiteralPath $sources[$i] -Algorithm SHA256).Hash -eq
                (Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash
        }
        if ($equal) { $unchanged += $dest } else { $conflicts += $dest }
        continue
    }
    $copySources += $sources[$i]
    $copyDests += $dest
    $dir = Split-Path -Parent $dest
    $missing = @()
    while ($dir -and -not (Test-Path -LiteralPath $dir)) {
        $missing = @($dir) + $missing
        $dir = Split-Path -Parent $dir
    }
    if ($dir -and -not (Test-Path -LiteralPath $dir -PathType Container)) {
        if ($conflicts -notcontains $dir) { $conflicts += $dir }
        continue
    }
    foreach ($dir in $missing) {
        if ($newDirs -notcontains $dir) { $newDirs += $dir }
    }
}

if ($conflicts.Count -gt 0) {
    [Console]::Error.WriteLine('Nothing was installed. These paths are in the way:')
    foreach ($conflict in $conflicts) { [Console]::Error.WriteLine("  $conflict") }
    exit 1
}

# Copy. If anything fails on the way, remove what this run created.
$written = @()
$created = @()
$finished = $false
try {
    foreach ($dir in $newDirs) {
        [IO.Directory]::CreateDirectory($dir) | Out-Null
        $created += $dir
    }
    foreach ($dest in $unchanged) { Write-Output "Unchanged $dest" }
    for ($i = 0; $i -lt $copySources.Count; $i++) {
        $written += $copyDests[$i]
        [IO.File]::Copy($copySources[$i], $copyDests[$i])
        Write-Output "Installed $($copyDests[$i])"
    }
    $finished = $true
} catch {
    [Console]::Error.WriteLine("Error: $($_.Exception.Message)")
} finally {
    if (-not $finished) {
        for ($i = $written.Count - 1; $i -ge 0; $i--) {
            try { [IO.File]::Delete($written[$i]) } catch { }
        }
        for ($i = $created.Count - 1; $i -ge 0; $i--) {
            try { [IO.Directory]::Delete($created[$i]) } catch { }
        }
        [Console]::Error.WriteLine('Install failed. Everything this run created was removed.')
    }
}
if (-not $finished) { exit 1 }

Write-Output "Done: $($copySources.Count) files installed, $($unchanged.Count) unchanged in $root"
