param(
    [string]$Url = 'https://github.com/gaotttttttt/dodgebot-r5/releases/latest/download/DodgeBot.zip',
    [string]$FallbackUrl = 'https://github.com/gaotttttttt/dodgebot-r5/raw/main/download/DodgeBot.zip',
    [string]$VersionUrl = 'https://github.com/gaotttttttt/dodgebot-r5/raw/main/DodgeBot/mod.vdf',
    [string]$Game = '',
    [string]$Settings = '',
    [switch]$Quiet
)
# DodgeBot updater, run by "dodgebot update.bat" in the game folder. The installer
# copies it there as dodgebot_update.ps1; it must not sit in mods\DodgeBot, because
# the game skips a mod whose folder holds a .ps1. It compares the installed version
# with the latest one on GitHub and, if there is a newer one, downloads the package
# and runs its installer on this game folder. Your settings
# (platform\cfg\local_store) are not touched.
$ErrorActionPreference = 'Stop'
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $Game) { $Game = $Here }

function Get-ModVersion([string]$text) {
    $m = [regex]::Match($text, '"version"\s+"(\d+(?:\.\d+){1,3})"')
    if (-not $m.Success) { return $null }
    return [version]$m.Groups[1].Value
}

$code = 0
$tmp = $null
try {
    if (-not (Test-Path -LiteralPath (Join-Path $Game 'r5apex_dx12.exe'))) { throw "Not an R5Flowstate game folder: $Game" }
    if (-not $Quiet -and (Get-Process -Name 'r5apex_dx12' -ErrorAction SilentlyContinue)) { throw 'The game is running. Quit it completely and try again.' }
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $vdf = Join-Path $Game 'mods\DodgeBot\mod.vdf'
    $have = $null
    if (Test-Path -LiteralPath $vdf) { $have = Get-ModVersion ([System.IO.File]::ReadAllText($vdf)) }
    Write-Host 'Checking for a new DodgeBot version...'
    $remote = (Invoke-WebRequest -UseBasicParsing -Uri $VersionUrl).Content
    if ($remote -is [byte[]]) { $remote = [System.Text.Encoding]::UTF8.GetString($remote) }
    $latest = Get-ModVersion $remote
    if (-not $latest) { throw 'Could not read the latest version number.' }
    if ($have -and $have -ge $latest) {
        Write-Host "DodgeBot $have is already the latest version." -ForegroundColor Green
    }
    else {
        Write-Host "Updating DodgeBot $have -> $latest ..."
        $tmp = Join-Path $env:TEMP ('dodgebot_update_' + [guid]::NewGuid().ToString('N').Substring(0, 8))
        New-Item -ItemType Directory -Path $tmp | Out-Null
        # The package comes from the latest GitHub Release (GitHub counts those
        # downloads). If that fails, or the Release is older than the version on
        # main (published but not uploaded yet), use the zip kept in the repo.
        $pkg = $null
        $n = 0
        foreach ($u in @($Url, $FallbackUrl)) {
            if (-not $u) { continue }
            $n++
            try {
                $zip = Join-Path $tmp "DodgeBot$n.zip"
                Invoke-WebRequest -UseBasicParsing -Uri $u -OutFile $zip
                $dir = Join-Path $tmp "pkg$n"
                Expand-Archive -LiteralPath $zip -DestinationPath $dir
                $pv = $null
                $pvdf = Join-Path $dir 'DodgeBot\mod.vdf'
                if (Test-Path -LiteralPath $pvdf) { $pv = Get-ModVersion ([System.IO.File]::ReadAllText($pvdf)) }
                $pkg = $dir
                if ($pv -and $pv -ge $latest) { break }
            }
            catch {
                if ($u -eq $FallbackUrl -and -not $pkg) { throw }
            }
        }
        if (-not $pkg) { throw 'Could not download the package.' }
        $installer = Join-Path $pkg 'install.ps1'
        if (-not (Test-Path -LiteralPath $installer)) { throw 'The downloaded package has no installer.' }
        $instArgs = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $installer, '-Game', $Game, '-Quiet')
        if ($Settings) { $instArgs += @('-Settings', $Settings) }
        & powershell @instArgs
        if ($LASTEXITCODE -ne 0) { throw 'The installer failed (see above).' }
        Write-Host "Updated to DodgeBot $latest. Your settings are kept. Start the game as usual." -ForegroundColor Green
    }
}
catch {
    Write-Host ('Update failed: ' + $_.Exception.Message) -ForegroundColor Red
    $code = 1
}
finally {
    if ($tmp -and (Test-Path -LiteralPath $tmp)) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
}
if (-not $Quiet) { Write-Host ''; Read-Host 'Press Enter to close' | Out-Null }
exit $code
