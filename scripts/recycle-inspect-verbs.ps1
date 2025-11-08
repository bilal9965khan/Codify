$s = New-Object -ComObject Shell.Application
$r = $s.Namespace(0xA)
$items = $r.Items()
$count = 0
for ($i = 0; $i -lt $items.Count; $i++) {
    $it = $items.Item($i)
    $orig = $r.GetDetailsOf($it, 1)
    if ($orig -and $orig -like '*BilalProject*') {
        Write-Output "--- Index: $i"
        Write-Output "Name: $($r.GetDetailsOf($it,0))"
        Write-Output "Original: $orig"
        $verbs = $it.Verbs()
        for ($j = 0; $j -lt $verbs.Count; $j++) {
            $v = $verbs.Item($j)
            Write-Output "Verb[$j]: $($v.Name)"
        }
        $count++
        if ($count -ge 20) { break }
    }
}
Write-Output "Inspected $count matching items"
