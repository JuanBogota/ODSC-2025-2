param($path, $perm)
Get-ChildItem $path | Where-Object { $_.Attributes -match $perm }
