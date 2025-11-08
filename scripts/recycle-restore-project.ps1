$s = New-Object -ComObject Shell.Application
$r = $s.Namespace(0xA)
$items = $r.Items()
$restored = 0
for ($i = 0; $i -lt $items.Count; $i++) {
    $it = $items.Item($i)
    $orig = $r.GetDetailsOf($it, 1)
    if ($orig -and $orig -like '*BilalProject*' -and $orig -notlike '*\\node_modules\\*') {
        $verbs = $it.Verbs()
        $restoredFlag = $false
        for ($j = 0; $j -lt $verbs.Count; $j++) {
            $v = $verbs.Item($j)
            $clean = $v.Name -replace '&',''
            if ($clean -ieq 'Restore') {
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
