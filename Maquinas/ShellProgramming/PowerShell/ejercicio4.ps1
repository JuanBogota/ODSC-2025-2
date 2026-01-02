Get-LocalUser | Select-Object Name, Description | Out-File usuarios_info.txt
Write-Output "Archivo generado: usuarios_info.txt"
