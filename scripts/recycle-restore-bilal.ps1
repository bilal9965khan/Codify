$s = New-Object -ComObject Shell.Application
$r = $s.Namespace(0xA)
$items = $r.Items()
$restored = 0
for ($i = 0; $i -lt $items.Count; $i++) {
    $it = $items.Item($i)
    $orig = $r.GetDetailsOf($it, 1)
    if ($orig -and $orig -like 'F:\\BilalProject\\codify*') {
        $verbs = $it.Verbs()
        $restoredFlag = $false
        for ($j = 0; $j -lt $verbs.Count; $j++) {
            $v = $verbs.Item($j)
            if ($v.Name -match 'Restore') {
                try {
                    $v.DoIt()
                    $restoredFlag = $true
                    break
                } catch {
                    # continue
                }
            }
        }
        if (-not $restoredFlag) {
            try { $it.InvokeVerb('RESTORE'); $restoredFlag = $true } catch {}
        }
        if ($restoredFlag) {
            $restored++
            Write-Output "Restored: $orig"
        } else {
            Write-Output "Could not restore: $orig"
        }
    }
}
Write-Output "Total restored: $restored"
