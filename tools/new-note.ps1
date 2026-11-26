<#
.SYNOPSIS
Tao mot note dung thu muc va dung mau.

.EXAMPLE
.\tools\new-note.ps1 -Type session -Title "CI voi GitHub Actions" -Session 03

.EXAMPLE
.\tools\new-note.ps1 -Type concept -Domain kubernetes -Title "Pod lifecycle" -Session 04 -Tags "pod,lifecycle"

.EXAMPLE
.\tools\new-note.ps1 -Type command -Domain git -Title "git status"
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('session', 'assignment', 'concept', 'command', 'error', 'cheatsheet', 'lab', 'project', 'glossary', 'troubleshooting', 'inbox')]
    [string]$Type,

    [Parameter(Mandatory = $true)]
    [string]$Title,

    [string]$Domain,
    [string]$Session,
    [string]$Tags
)

. "$PSScriptRoot\NoteLib.ps1"

$domainFolders = Get-DomainFolderMap
if ($Domain -and -not $domainFolders.ContainsKey($Domain)) {
    $valid = ($domainFolders.Keys | Sort-Object) -join ', '
    throw "Domain không hợp lệ: $Domain. Hợp lệ: $valid"
}
if ($Type -eq 'concept' -and -not $Domain) {
    $valid = ($domainFolders.Keys | Sort-Object) -join ', '
    throw "Concept cần -Domain. Hợp lệ: $valid"
}

$folder = switch ($Type) {
    'session' { '01-course\sessions' }
    'assignment' { '01-course\assignments' }
    'command' { '07-reference\commands' }
    'error' { '07-reference\errors' }
    'cheatsheet' { '06-practice\cheatsheets' }
    'lab' { '06-practice\labs' }
    'project' { '06-practice\projects' }
    'glossary' { '07-reference\glossary' }
    'troubleshooting' { '06-practice\troubleshooting' }
    'inbox' { '00-inbox' }
    'concept' { $domainFolders[$Domain] }
}

$slug = Get-Slug -Text $Title
$dated = @('session', 'assignment', 'lab', 'project', 'troubleshooting')
$fileName = if ($dated -contains $Type) {
    '{0}-{1}.md' -f (Get-Date -Format 'yyyy-MM-dd'), $slug
} else {
    "$slug.md"
}

$root = Get-VaultRoot
$directory = Join-Path $root $folder
if (-not (Test-Path $directory)) {
    New-Item -ItemType Directory -Path $directory | Out-Null
}

$path = Join-Path $directory $fileName
$suffix = 2
while (Test-Path $path) {
    $base = [System.IO.Path]::GetFileNameWithoutExtension($fileName)
    $path = Join-Path $directory ('{0}-{1}.md' -f $base, $suffix)
    $suffix++
}

$tagItems = @()
if ($Tags) {
    $tagItems = @($Tags.Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ })
}
$tagList = if ($tagItems.Count -eq 0) { '[]' } else { '[' + ($tagItems -join ', ') + ']' }
$domainValue = if ($Domain) { $Domain } else { '' }
$sessionValue = if ($Session) { $Session } else { '' }
$status = if ($Type -eq 'inbox') { 'inbox' } else { 'learning' }
$today = Get-Date -Format 'yyyy-MM-dd'
$safeTitle = $Title.Replace('\', '\\').Replace('"', '\"')

$templatePath = Join-Path $PSScriptRoot "..\_templates\$Type.md"
$templatePath = (Resolve-Path $templatePath).Path
$rawTemplate = [System.IO.File]::ReadAllText($templatePath)
$parsedTemplate = Read-NoteText -Text $rawTemplate
$body = $parsedTemplate.Body.TrimStart("`r", "`n")
if (-not $body.EndsWith("`n")) { $body += "`r`n" }

$content = @"
---
title: "$safeTitle"
type: $Type
domain: $domainValue
tags: $tagList
status: $status
session: "$sessionValue"
aliases: []
related: []
created: $today
updated: $today
---

$body
"@

$utf8 = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($path, $content, $utf8)
Write-Output $path
