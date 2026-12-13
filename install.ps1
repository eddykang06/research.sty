# install.ps1
# Windows version of ./install. Links every skill in skills\ into
# ~\.claude\skills (Claude Code) and ~\.agents\skills (Codex) as directory
# junctions, which need no admin rights or Developer Mode. `git pull` updates
# the skills in place; rerun after a skill is added or removed.
$ErrorActionPreference = 'Stop'

$src = (Resolve-Path (Join-Path $PSScriptRoot 'skills')).Path
$dirs = @((Join-Path $env:USERPROFILE '.claude\skills'), (Join-Path $env:USERPROFILE '.agents\skills'))

function Get-LinkTarget($item) {
    if ($item.LinkType -ne 'Junction' -and $item.LinkType -ne 'SymbolicLink') { return $null }
    return @($item.Target)[0]
}

foreach ($dst in $dirs) {
    New-Item -ItemType Directory -Force $dst | Out-Null
    foreach ($item in Get-ChildItem -Force $dst) {
        $t = Get-LinkTarget $item
        if ($t -and $t.StartsWith("$src\") -and -not (Test-Path (Join-Path $t 'SKILL.md'))) {
            $item.Delete(); Write-Output "removed $($item.FullName)"
        }
    }
    foreach ($s in Get-ChildItem -Directory $src) {
        if (-not (Test-Path (Join-Path $s.FullName 'SKILL.md'))) { continue }
        $l = Join-Path $dst $s.Name
        $existing = Get-Item -Force $l -ErrorAction SilentlyContinue
        if ($existing) {
            if ((Get-LinkTarget $existing) -ne $s.FullName) { Write-Warning "skipped ${l}: something else is already there" }
            continue
        }
        New-Item -ItemType Junction -Path $l -Target $s.FullName | Out-Null
        Write-Output "linked $l"
    }
}
Write-Output 'research.sty skills are installed. Start a new agent session to load them.'
