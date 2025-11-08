$s = New-Object -ComObject Shell.Application
$r = $s.Namespace(0xA)
$it = $r.Items().Item(19)
if (-not $it) { Write-Output 'Item 19 not found'; exit }
Write-Output "Name: $($r.GetDetailsOf($it,0))"
Write-Output "Original: $($r.GetDetailsOf($it,1))"
$verbs = $it.Verbs()
for ($j=0; $j -lt $verbs.Count; $j++) {
    $v = $verbs.Item($j)
    $clean = $v.Name -replace '&',''
    Write-Output "Verb[$j]: $($v.Name) -> $clean"
}
# Try to run the Restore verb (cleaned)
for ($j=0; $j -lt $verbs.Count; $j++) {
    $v = $verbs.Item($j)
    $clean = $v.Name -replace '&',''
    if ($clean -ieq 'Restore') {
        Write-Output "Invoking Restore..."
        try { $v.DoIt(); Write-Output 'Restore invoked'; } catch { Write-Output 'Restore failed'; }
    }
}
