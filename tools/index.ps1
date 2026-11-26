<#
.SYNOPSIS
Sinh lai CATALOG.md tu frontmatter cua cac note.

.EXAMPLE
.\tools\index.ps1
#>
[CmdletBinding()]
param()

. "$PSScriptRoot\NoteLib.ps1"

$domainOrder = @(
    '_course',
    'linux', 'networking', 'git', 'scripting', 'practices',
    'cicd', 'artifacts', 'containers', 'kubernetes', 'iac', 'cloud', 'config',
    'observability', 'reliability', 'security',
    '_none'
)
$typeOrder = @(
    'session', 'assignment', 'concept', 'lab', 'project',
    'cheatsheet', 'command', 'error', 'glossary', 'troubleshooting', 'inbox'
)

$notes = @(Get-VaultNotes)
$builder = New-Object System.Text.StringBuilder
[void]$builder.AppendLine('# Mục lục note')
[void]$builder.AppendLine('')
[void]$builder.AppendLine('Sinh bởi `.\tools\index.ps1`. Sửa kiến thức trong từng note, rồi chạy lại lệnh này.')
[void]$builder.AppendLine('')
[void]$builder.AppendLine(('Cập nhật: {0}. Số note: {1}.' -f (Get-Date -Format 'yyyy-MM-dd HH:mm'), $notes.Count))
[void]$builder.AppendLine('')

if ($notes.Count -eq 0) {
    [void]$builder.AppendLine('Chưa có note nào. Tạo note đầu tiên:')
    [void]$builder.AppendLine('')
    [void]$builder.AppendLine('```powershell')
    [void]$builder.AppendLine('.\tools\new-note.ps1 -Type session -Title "Buổi 1" -Session 01')
    [void]$builder.AppendLine('```')
} else {
    $groups = @{}
    foreach ($note in $notes) {
        $bucket = if ($note.Type -in @('session', 'assignment')) {
            '_course'
        } elseif ($note.Domain) {
            $note.Domain
        } else {
            '_none'
        }
        if (-not $groups.ContainsKey($bucket)) {
            $groups[$bucket] = New-Object System.Collections.ArrayList
        }
        [void]$groups[$bucket].Add($note)
    }

    foreach ($domain in $domainOrder) {
        if (-not $groups.ContainsKey($domain)) { continue }
        [void]$builder.AppendLine(('## {0}' -f (Get-DomainLabel $domain)))
        [void]$builder.AppendLine('')
        $inDomain = @($groups[$domain])
        $seenTypes = @($inDomain | Select-Object -ExpandProperty Type -Unique)
        $orderedTypes = @($typeOrder | Where-Object { $seenTypes -contains $_ })
        $orderedTypes += @($seenTypes | Where-Object { $typeOrder -notcontains $_ })
        foreach ($type in $orderedTypes) {
            $typed = @($inDomain | Where-Object { $_.Type -eq $type } | Sort-Object Title, Relative)
            if ($typed.Count -eq 0) { continue }
            [void]$builder.AppendLine(('### {0}' -f $type))
            [void]$builder.AppendLine('')
            foreach ($note in $typed) {
                $title = if ($note.Title) { $note.Title } else { $note.Relative }
                $extra = @()
                if ($note.Status) { $extra += $note.Status }
                if ($note.Session) { $extra += ('buổi {0}' -f $note.Session) }
                if ($note.Tags.Count -gt 0) { $extra += ($note.Tags -join ', ') }
                $suffix = if ($extra.Count -gt 0) { ' - ' + ($extra -join ', ') } else { '' }
                [void]$builder.AppendLine(('- [{0}]({1}){2}' -f $title, $note.Relative, $suffix))
            }
            [void]$builder.AppendLine('')
        }
    }
}

$catalogPath = Join-Path (Get-VaultRoot) 'CATALOG.md'
$utf8 = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($catalogPath, $builder.ToString(), $utf8)
Write-Output $catalogPath
Write-Output ('Đã lập mục lục, {0} note.' -f $notes.Count)
