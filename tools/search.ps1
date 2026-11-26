<#
.SYNOPSIS
Tim note theo tu khoa, tag, loai, domain, hoac trang thai.

.EXAMPLE
.\tools\search.ps1 pod

.EXAMPLE
.\tools\search.ps1 -Domain kubernetes -Type command

.EXAMPLE
.\tools\search.ps1 -Status review

.EXAMPLE
.\tools\search.ps1 -Tag gitops
#>
[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Query,
    [string]$Tag,
    [string]$Type,
    [string]$Domain,
    [string]$Status
)

. "$PSScriptRoot\NoteLib.ps1"

if (-not $Query -and -not $Tag -and -not $Type -and -not $Domain -and -not $Status) {
    Write-Output @'
Cách dùng:
  .\tools\search.ps1 tu-khoa
  .\tools\search.ps1 -Domain kubernetes
  .\tools\search.ps1 -Type command -Query kubectl
  .\tools\search.ps1 -Tag gitops
  .\tools\search.ps1 -Status review
'@
    exit 1
}

$notes = @(Get-VaultNotes)
if ($Type) { $notes = @($notes | Where-Object { $_.Type -eq $Type }) }
if ($Domain) { $notes = @($notes | Where-Object { $_.Domain -eq $Domain }) }
if ($Status) { $notes = @($notes | Where-Object { $_.Status -eq $Status }) }
if ($Tag) {
    $notes = @($notes | Where-Object {
            @($_.Tags | Where-Object { $_ -eq $Tag }).Count -gt 0
        })
}
if ($Query) {
    $needle = $Query.ToLowerInvariant()
    $notes = @($notes | Where-Object {
            $haystack = @(
                $_.Title
                $_.Relative
                ($_.Tags -join ' ')
                ($_.Aliases -join ' ')
                $_.Body
            ) -join "`n"
            $haystack.ToLowerInvariant().Contains($needle)
        })
}

if ($notes.Count -eq 0) {
    Write-Output 'Không có note khớp.'
    exit 1
}

foreach ($note in ($notes | Sort-Object Relative)) {
    $where = if ($note.Domain) { '{0}/{1}' -f $note.Type, $note.Domain } else { $note.Type }
    $title = if ($note.Title) { $note.Title } else { $note.Relative }
    Write-Output $note.Relative
    Write-Output ('  {0}  [{1}] {2}' -f $title, $where, $note.Status)
    if ($Query) {
        $line = @($note.Body -split '\r?\n' | Where-Object { $_.ToLowerInvariant().Contains($Query.ToLowerInvariant()) } | Select-Object -First 1)
        if ($line) {
            $snippet = ([string]$line).Trim()
            if ($snippet.Length -gt 140) { $snippet = $snippet.Substring(0, 140) + '...' }
            Write-Output ('  > {0}' -f $snippet)
        }
    }
}

Write-Output ('--- {0} note' -f $notes.Count)
exit 0
