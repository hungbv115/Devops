# Shared helpers for the DevOps knowledge vault.
# Dot-source this file; do not run it directly.

$ErrorActionPreference = 'Stop'
try {
    $utf8 = New-Object System.Text.UTF8Encoding $false
    [Console]::OutputEncoding = $utf8
    [Console]::InputEncoding = $utf8
    $script:OutputEncoding = $utf8
} catch {
}

function Get-VaultRoot {
    return (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
}

function Get-Slug {
    param([Parameter(Mandatory = $true)][string]$Text)

    $normalized = $Text.Normalize([System.Text.NormalizationForm]::FormD)
    $builder = New-Object System.Text.StringBuilder
    foreach ($char in $normalized.ToCharArray()) {
        $category = [System.Globalization.CharUnicodeInfo]::GetUnicodeCategory($char)
        if ($category -ne [System.Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($char)
        }
    }

    $slug = $builder.ToString().Normalize([System.Text.NormalizationForm]::FormC).ToLowerInvariant()
    $slug = $slug.Replace([char]0x0111, 'd')
    $slug = [regex]::Replace($slug, '[^a-z0-9]+', '-').Trim('-')
    if (-not $slug) { return 'note' }
    return $slug
}

function Get-ListField {
    param([string]$Raw)
    if (-not $Raw) { return @() }
    $inner = $Raw.Trim().Trim('"').Trim("'")
    if ($inner.StartsWith('[')) { $inner = $inner.Substring(1) }
    if ($inner.EndsWith(']')) { $inner = $inner.Substring(0, $inner.Length - 1) }
    if (-not $inner.Trim()) { return @() }
    return @($inner.Split(',') | ForEach-Object { $_.Trim().Trim('"').Trim("'") } | Where-Object { $_ })
}

function Read-NoteText {
    param([Parameter(Mandatory = $true)][string]$Text)
    $result = @{
        Fields = @{}
        Body   = $Text
    }
    $match = [regex]::Match($Text, "(?s)\A---\r?\n(.*?)\r?\n---\r?\n?(.*)\z")
    if (-not $match.Success) { return $result }

    $result.Body = $match.Groups[2].Value
    foreach ($line in ($match.Groups[1].Value -split "\r?\n")) {
        if ($line -match '^\s*([A-Za-z0-9_-]+):\s*(.*)$') {
            $result.Fields[$Matches[1]] = $Matches[2].Trim()
        }
    }
    return $result
}

function Get-Unquoted {
    param([string]$Value)
    if (-not $Value) { return '' }
    $trimmed = $Value.Trim()
    if ($trimmed.Length -ge 2 -and $trimmed.StartsWith('"') -and $trimmed.EndsWith('"')) {
        return $trimmed.Substring(1, $trimmed.Length - 2)
    }
    return $trimmed
}

function Get-VaultNotes {
    $root = Get-VaultRoot
    $files = Get-ChildItem -Path $root -Filter *.md -Recurse -File | Where-Object {
        $relative = $_.FullName.Substring($root.Length).TrimStart('\', '/')
        ($relative -notlike '_templates*') -and ($relative -notlike 'tools*')
    }

    foreach ($file in $files) {
        $text = [System.IO.File]::ReadAllText($file.FullName)
        $parsed = Read-NoteText -Text $text
        $type = Get-Unquoted $parsed.Fields['type']
        if (-not $type) { continue }

        $relative = $file.FullName.Substring($root.Length).TrimStart('\', '/').Replace('\', '/')
        [pscustomobject]@{
            Path     = $file.FullName
            Relative = $relative
            Title    = Get-Unquoted $parsed.Fields['title']
            Type     = $type
            Domain   = Get-Unquoted $parsed.Fields['domain']
            Tags     = @(Get-ListField $parsed.Fields['tags'])
            Status   = Get-Unquoted $parsed.Fields['status']
            Aliases  = @(Get-ListField $parsed.Fields['aliases'])
            Session  = Get-Unquoted $parsed.Fields['session']
            Body     = $parsed.Body
        }
    }
}

function Get-DomainFolderMap {
    return @{
        linux          = '02-foundations\linux'
        networking     = '02-foundations\networking'
        git            = '02-foundations\git'
        scripting      = '02-foundations\scripting'
        practices      = '03-practices'
        cicd           = '04-build-and-ship\cicd'
        artifacts      = '04-build-and-ship\artifacts'
        containers     = '04-build-and-ship\containers'
        kubernetes     = '04-build-and-ship\kubernetes'
        iac            = '04-build-and-ship\iac'
        cloud          = '04-build-and-ship\cloud'
        config         = '04-build-and-ship\config-management'
        observability  = '05-run\observability'
        reliability    = '05-run\reliability'
        security       = '05-run\security'
    }
}

function Get-DomainLabel {
    param([string]$Domain)
    $labels = @{
        linux         = 'Linux'
        networking    = 'Mạng'
        git           = 'Git'
        scripting     = 'Scripting'
        practices     = 'Cách làm việc'
        cicd          = 'CI/CD'
        artifacts     = 'Artifact'
        containers    = 'Container'
        kubernetes    = 'Kubernetes'
        iac           = 'Hạ tầng dạng mã'
        cloud         = 'Cloud'
        config        = 'Quản lý cấu hình'
        observability = 'Giám sát'
        reliability   = 'Độ tin cậy'
        security      = 'Bảo mật'
        _course       = 'Khóa học'
        _none         = 'Chưa gán domain'
    }
    if ($labels.ContainsKey($Domain)) { return $labels[$Domain] }
    return $Domain
}
