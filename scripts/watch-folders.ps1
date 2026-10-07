$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Template = Join-Path $Root "templates\Makefile"
$ExcludedNames = @(".git", ".vscode", "include", "lib", "config", "scripts", "build")

function Test-Excluded([System.IO.DirectoryInfo]$Directory) {
    if ($Directory.FullName -eq $Root) { return $false }
    $Relative = $Directory.FullName.Substring($Root.Length).TrimStart('\')
    foreach ($Part in ($Relative -split '\\')) {
        if ($ExcludedNames -contains $Part) { return $true }
    }
    return $false
}

function Add-Makefile([System.IO.DirectoryInfo]$Directory) {
    if ($Directory.FullName -eq $Root) { return }
    if (Test-Excluded $Directory) { return }
    $Makefile = Join-Path $Directory.FullName "Makefile"
    if (-not (Test-Path $Makefile)) {
        Copy-Item $Template $Makefile
        Write-Host "[CS50x] Created Makefile: $Makefile"
    }
}

Get-ChildItem $Root -Directory -Recurse -Force |
    Where-Object { -not (Test-Excluded $_) } |
    ForEach-Object { Add-Makefile $_ }

$Watcher = New-Object System.IO.FileSystemWatcher
$Watcher.Path = $Root
$Watcher.IncludeSubdirectories = $true
$Watcher.Filter = "*"
$Watcher.NotifyFilter = [System.IO.NotifyFilters]::DirectoryName
$Watcher.EnableRaisingEvents = $true

Register-ObjectEvent -InputObject $Watcher -EventName Created -Action {
    Start-Sleep -Milliseconds 300
    try {
        $Directory = Get-Item $Event.SourceEventArgs.FullPath -ErrorAction Stop
        if ($Directory -is [System.IO.DirectoryInfo]) { Add-Makefile $Directory }
    } catch {}
} | Out-Null

Write-Host "[CS50x] Folder watcher running."
Write-Host "[CS50x] New folders receive a Makefile automatically."

while ($true) { Start-Sleep -Seconds 5 }
