$s = New-Object -ComObject Shell.Application
$r = $s.Namespace(0xA)
$items = $r.Items()
$matches = @()
for ($i = 0; $i -lt $items.Count; $i++) {
    $it = $items.Item($i)
    $orig = $r.GetDetailsOf($it, 1)
    if ($orig -and $orig -like '*\\src*') {
        $matches += [PSCustomObject]@{
            Index = $i
            Name = $r.GetDetailsOf($it, 0)
            OriginalPath = $orig
        }
    }
}

if ($matches.Count -eq 0) {
    Write-Output 'No matching recycle bin items found under src (looser match)'
} else {
    $matches | Sort-Object OriginalPath | Format-Table -AutoSize
}
