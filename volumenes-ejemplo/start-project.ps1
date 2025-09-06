# Script para iniciar el proyecto completo de Volúmenes Docker
# Autor: Diego - Práctica Docker IA

Write-Host "🐳 === INICIANDO PROYECTO DE VOLÚMENES DOCKER ===" -ForegroundColor Green
Write-Host "Directorio actual: $(Get-Location)" -ForegroundColor Blue

# Función para verificar si Docker está funcionando
function Test-DockerRunning {
    try {
        docker version | Out-Null
        return $true
    } catch {
        return $false
    }
}

# Verificar Docker
if (-not (Test-DockerRunning)) {
    Write-Host "❌ Docker no está ejecutándose. Por favor, inicia Docker Desktop." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Docker está funcionando" -ForegroundColor Green

# Limpiar contenedores existentes
Write-Host "🧹 Limpiando contenedores existentes..." -ForegroundColor Yellow
$containers = @("web-volumes", "postgres-volumes", "adminer-web")
foreach ($container in $containers) {
    docker stop $container 2>$null | Out-Null
    docker rm $container 2>$null | Out-Null
}

# Crear directorios necesarios
Write-Host "📁 Creando directorios..." -ForegroundColor Blue
mkdir -p postgres-data -ErrorAction SilentlyContinue | Out-Null

# 1. Servidor Web con Volúmenes
Write-Host "🌐 Iniciando servidor web con volúmenes..." -ForegroundColor Cyan
docker run -d -p 0.0.0.0:8080:80 `
    -v "${PWD}/web-content:/usr/share/nginx/html:ro" `
    --name web-volumes `
    nginx:alpine

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Servidor web iniciado en puerto 8080" -ForegroundColor Green
} else {
    Write-Host "❌ Error al iniciar servidor web" -ForegroundColor Red
}

# 2. Base de Datos PostgreSQL
Write-Host "🐘 Iniciando PostgreSQL con volúmenes..." -ForegroundColor Cyan
docker run -d -p 0.0.0.0:5432:5432 `
    -e POSTGRES_DB=tienda_db `
    -e POSTGRES_USER=admin `
    -e POSTGRES_PASSWORD=secreto123 `
    -v "${PWD}/postgres-data:/var/lib/postgresql/data" `
    --name postgres-volumes `
    postgres:15

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ PostgreSQL iniciado en puerto 5432" -ForegroundColor Green
} else {
    Write-Host "❌ Error al iniciar PostgreSQL" -ForegroundColor Red
}

# Esperar a que PostgreSQL esté listo
Write-Host "⏳ Esperando a que PostgreSQL esté listo..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

# 3. Adminer (Interfaz Web para DB)
Write-Host "🖥️  Iniciando Adminer..." -ForegroundColor Cyan
docker run -d -p 0.0.0.0:8081:8080 `
    --link postgres-volumes:postgres `
    --name adminer-web `
    adminer:latest

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Adminer iniciado en puerto 8081" -ForegroundColor Green
} else {
    Write-Host "❌ Error al iniciar Adminer" -ForegroundColor Red
}

# Mostrar estado final
Write-Host "`n📊 Estado de los contenedores:" -ForegroundColor Blue
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

# Obtener IP principal
$IPAddress = (Get-NetIPAddress -AddressFamily IPv4 -InterfaceAlias "Wi-Fi*","Ethernet*" | Where-Object {$_.IPAddress -like "192.168.*"} | Select-Object -First 1).IPAddress
if (-not $IPAddress) {
    $IPAddress = (ipconfig | Select-String "IPv4.*192\.168" | ForEach-Object { ($_ -split ":")[1].Trim() } | Select-Object -First 1)
}
if (-not $IPAddress) { $IPAddress = "192.168.80.15" } # Fallback to your detected IP

# Mostrar URLs de acceso
Write-Host "`n🌐 === URLS DE ACCESO ===" -ForegroundColor Green
Write-Host "📄 Sitio Web:" -ForegroundColor Cyan
Write-Host "   Local:    http://localhost:8080" -ForegroundColor White
Write-Host "   Red:      http://$IPAddress:8080" -ForegroundColor Yellow
Write-Host "🗄️  Adminer (DB Web):" -ForegroundColor Cyan  
Write-Host "   Local:    http://localhost:8081" -ForegroundColor White
Write-Host "   Red:      http://$IPAddress:8081" -ForegroundColor Yellow
Write-Host "🐘 PostgreSQL:" -ForegroundColor Cyan
Write-Host "   Local:    localhost:5432" -ForegroundColor White
Write-Host "   Red:      $IPAddress:5432" -ForegroundColor Yellow

Write-Host "`n🔐 === CREDENCIALES DE BASE DE DATOS ===" -ForegroundColor Green
Write-Host "Usuario:       admin" -ForegroundColor White
Write-Host "Contraseña:    secreto123" -ForegroundColor White
Write-Host "Base de Datos: tienda_db" -ForegroundColor White
Write-Host "Servidor:      postgres-volumes (en Adminer)" -ForegroundColor White

Write-Host "`n💡 === COMANDOS ÚTILES ===" -ForegroundColor Green
Write-Host "Ver logs:              docker logs [contenedor]" -ForegroundColor White
Write-Host "Acceder a contenedor:  docker exec -it [contenedor] bash" -ForegroundColor White
Write-Host "Detener todo:          powershell -File cleanup.ps1" -ForegroundColor White

Write-Host "`n🎯 ¡Proyecto iniciado exitosamente!" -ForegroundColor Green
Write-Host "📚 Lee el README.md para más información sobre volúmenes Docker" -ForegroundColor Cyan
