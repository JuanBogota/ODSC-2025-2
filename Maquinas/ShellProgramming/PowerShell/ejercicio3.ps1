Clear-Host
$palabra = $args[0]
$archivo = $args[1]
Select-String -Pattern $palabra -Path $archivo
