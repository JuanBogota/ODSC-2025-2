Clear-Host
$lineas = (Get-Content "C:\Windows\System32\drivers\etc\hosts").Count
Write-Output "El número de líneas del archivo hosts es: $lineas"
