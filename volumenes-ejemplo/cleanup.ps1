# Script de limpieza para el proyecto de volúmenes Docker
# Ejecutar cuando hayas terminado de probar los ejemplos

Write-Host "🧹 Limpiando contenedores y volúmenes del proyecto..." -ForegroundColor Yellow

# Detener y eliminar contenedores
Write-Host "Deteniendo contenedores..." -ForegroundColor Blue
docker stop nginx-volumes multi-volumenes 2>$null | Out-Null
docker rm nginx-volumes multi-volumenes 2>$null | Out-Null

# Eliminar volumen nombrado
Write-Host "Eliminando volumen nombrado..." -ForegroundColor Blue
docker volume rm mi-volumen-ejemplo 2>$null | Out-Null

# Eliminar directorios creados
Write-Host "Limpiando directorios de prueba..." -ForegroundColor Blue
$dirs = @("datos", "logs", "config")
foreach ($dir in $dirs) {
    if (Test-Path $dir) {
        Remove-Item -Recurse -Force $dir -ErrorAction SilentlyContinue
    }
}

Write-Host "✅ Limpieza completada" -ForegroundColor Green
Write-Host "📁 El directorio web-content se mantiene para futuras pruebas" -ForegroundColor Cyan
