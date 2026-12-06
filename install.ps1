# Installs notchd for Windows: downloads the latest Windows release, checks its SHA-256, puts it
# in %LOCALAPPDATA%\notchd, adds a Start menu shortcut and starts it.
#
#   irm https://raw.githubusercontent.com/Cloudyy420/notchd/main/install.ps1 | iex
#
# notchd for Windows is one unsigned notchd.exe. Downloaded by PowerShell it carries no
# Mark-of-the-Web, so SmartScreen does not stop it (a copy downloaded by a browser would be
# stopped). The checksum only proves the download is the one published with the release.
#
# Windows releases are tagged windows-v<version> in github.com/Cloudyy420/notchd and are never
# the repo's "latest" release (that is the Mac's), so the newest one is looked up by its tag.
#
# Testing: NOTCHD_RELEASE_URL replaces GitHub's release list (same JSON); NOTCHD_DEST installs
# there and touches nothing else (no shortcut, no other copy stopped); NOTCHD_NO_OPEN does not
# start it.

function Install-Notchd {
    $ErrorActionPreference = "Stop"
    $ProgressPreference = "SilentlyContinue"  # Windows PowerShell's progress bar slows downloads a lot
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    if (-not [Environment]::Is64BitOperatingSystem) {
        Write-Host "notchd needs 64-bit Windows 10 or 11." -ForegroundColor Red
        return
    }

    $list = $env:NOTCHD_RELEASE_URL
    if (-not $list) { $list = "https://api.github.com/repos/Cloudyy420/notchd/releases?per_page=50" }

    Write-Host "Looking for the latest notchd for Windows..."
    try {
        $releases = Invoke-RestMethod -Uri $list -UseBasicParsing -Headers @{ "User-Agent" = "notchd-installer" }
    } catch {
        $code = $null
        if ($_.Exception.Response) { $code = [int]$_.Exception.Response.StatusCode }
        if ($code -eq 403 -or $code -eq 429) {
            Write-Host "GitHub has had too many requests from this network for now. Try again in an hour." -ForegroundColor Red
        } else {
            Write-Host "Couldn't reach GitHub. Check the connection and try again." -ForegroundColor Red
        }
        return
    }

    # The highest windows-v version that is published (not a draft) and carries an exe.
    $best = $null
    $bestVersion = $null
    foreach ($r in @($releases)) {
        if ($r.draft -or -not ($r.tag_name -like "windows-v*")) { continue }
        $v = $null
        if (-not [Version]::TryParse(($r.tag_name -replace '^windows-v', ''), [ref]$v)) { continue }
        $exeAsset = @($r.assets) | Where-Object { $_.name -like "notchd-*-windows-x64.exe" } | Select-Object -First 1
        $sumsAsset = @($r.assets) | Where-Object { $_.name -eq "SHA256SUMS.txt" } | Select-Object -First 1
        if (-not $exeAsset -or -not $sumsAsset) { continue }
        if (-not $bestVersion -or $v -gt $bestVersion) {
            $best = @{ Tag = $r.tag_name; Exe = $exeAsset; Sums = $sumsAsset }
            $bestVersion = $v
        }
    }
    if (-not $best) {
        Write-Host "No Windows release of notchd is published yet." -ForegroundColor Red
        return
    }

    $temp = Join-Path ([IO.Path]::GetTempPath()) ("notchd-install-" + [Guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Force $temp | Out-Null
    try {
        Write-Host "Downloading notchd $bestVersion..."
        $download = Join-Path $temp "notchd.exe"
        $sumsFile = Join-Path $temp "SHA256SUMS.txt"
        try {
            Invoke-WebRequest -Uri $best.Exe.browser_download_url -OutFile $download -UseBasicParsing
            Invoke-WebRequest -Uri $best.Sums.browser_download_url -OutFile $sumsFile -UseBasicParsing
        } catch {
            Write-Host "Couldn't download notchd. Check the connection and try again." -ForegroundColor Red
            return
        }

        # SHA256SUMS.txt: "<hash>  <file name>" per line.
        $expected = $null
        foreach ($line in [IO.File]::ReadAllLines($sumsFile)) {
            $parts = $line.Trim() -split '\s+', 2
            if ($parts.Count -eq 2 -and $parts[1].TrimStart('*') -eq $best.Exe.name) { $expected = $parts[0].ToLowerInvariant() }
        }
        $actual = (Get-FileHash -Algorithm SHA256 $download).Hash.ToLowerInvariant()
        if (-not $expected -or $expected -ne $actual) {
            Write-Host "The download is damaged (its checksum does not match the release), so it was not installed. Try again." -ForegroundColor Red
            return
        }
        Unblock-File $download

        $dest = $env:NOTCHD_DEST
        $testing = [bool]$dest
        if (-not $dest) { $dest = Join-Path $env:LOCALAPPDATA "notchd" }
        $exe = Join-Path $dest "notchd.exe"
        New-Item -ItemType Directory -Force $dest | Out-Null

        # The running copy makes way. Coding agents' hooks may be running it for a few
        # milliseconds: retry the copy briefly.
        Get-Process notchd -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | Stop-Process -Force
        foreach ($try in 1..100) {
            try { Copy-Item $download $exe -Force; break }
            catch {
                if ($try -eq 100) { Write-Host "Couldn't replace $exe. Quit notchd and try again." -ForegroundColor Red; return }
                Start-Sleep -Milliseconds 100
            }
        }
        Write-Host "Installed notchd $bestVersion in $dest."

        if (-not $testing) {
            $programs = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs"
            $shell = New-Object -ComObject WScript.Shell
            $link = $shell.CreateShortcut((Join-Path $programs "notchd.lnk"))
            $link.TargetPath = $exe
            $link.WorkingDirectory = $dest
            $link.Description = "notchd"
            $link.Save()
        }

        if (-not $env:NOTCHD_NO_OPEN) { Start-Process $exe }
        Write-Host "Hover over the thin line at the top centre of the screen to open it. The gear inside has Settings (start at login, coding agents)."
    } finally {
        Remove-Item -Recurse -Force $temp -ErrorAction SilentlyContinue
    }
}

Install-Notchd
