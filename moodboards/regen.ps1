# Rebuilds moodboards/images/manifest.json from whatever image files live in each
# character folder. Run after you drop or remove reference images.
#   pwsh ./regen.ps1      (or right-click > Run with PowerShell)
$ErrorActionPreference = 'Stop'
$imagesDir = Join-Path $PSScriptRoot 'images'
$exts = '.jpg', '.jpeg', '.png', '.gif', '.webp', '.avif'
$maxPerChar = 10   # gallery cap per character; extras beyond this are excluded

$manifest = [ordered]@{}
Get-ChildItem -Path $imagesDir -Directory | Sort-Object Name | ForEach-Object {
    $files = Get-ChildItem -Path $_.FullName -File |
        Where-Object { $exts -contains $_.Extension.ToLower() } |
        Sort-Object Name |
        Select-Object -First $maxPerChar |
        ForEach-Object { $_.Name }
    # force an array so single-image folders still serialize as a JSON list
    $manifest[$_.Name] = @($files)
}

$json = $manifest | ConvertTo-Json -Depth 3
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path $imagesDir 'manifest.json'), $json, $utf8NoBom)

Write-Host 'manifest.json updated:'
$manifest.GetEnumerator() | ForEach-Object {
    Write-Host ('  {0}: {1} image(s)' -f $_.Key, $_.Value.Count)
}
