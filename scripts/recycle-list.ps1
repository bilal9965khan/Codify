$s = New-Object -ComObject Shell.Application
$r = $s.Namespace(0xA)
$items = $r.Items()
$matches = @()
for ($i = 0; $i -lt $items.Count; $i++) {
    $it = $items.Item($i)
    $orig = $r.GetDetailsOf($it, 1)
    if ($orig -and $orig -like '*BilalProject*') {
        $matches += [PSCustomObject]@{
            Index = $i
            Name = $r.GetDetailsOf($it, 0)
            OriginalPath = $orig
        }
    }
}

if ($matches.Count -eq 0) {
    Write-Output 'No matching recycle bin items found for BilalProject'
} else {
    $matches | Format-Table -AutoSize
}
