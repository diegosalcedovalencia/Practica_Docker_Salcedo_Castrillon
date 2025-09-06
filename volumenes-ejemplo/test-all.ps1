# Script de PowerShell para probar ejemplos de volúmenes Docker
# Autor: Diego - Práctica Docker IA
# Este script demuestra el uso práctico de volúmenes Docker

# Colores para output
function Write-ColorOutput($ForegroundColor) {
    $fc = $host.UI.RawUI.ForegroundColor
    $host.UI.RawUI.ForegroundColor = $ForegroundColor
    if ($args) {
        Write-Output $args
    } else {
        $input | Write-Output
    }
    $host.UI.RawUI.ForegroundColor = $fc
}

function Write-Green { Write-ColorOutput Green $args }
function Write-Yellow { Write-ColorOutput Yellow $args }
function Write-Red { Write-ColorOutput Red $args }
function Write-Blue { Write-ColorOutput Cyan $args }

# Función para verificar si Docker está ejecutándose
function Test-DockerRunning {
    try {
        docker version | Out-Null
        return $true
    } catch {
        return $false
    }
}

# Función para limpiar contenedores existentes
function Stop-ExistingContainers {
    Write-Yellow "🛑 Limpiando contenedores existentes..."
    
    $containers = @("nginx-volumes", "postgres-persistente", "adminer-web", "flask-dev", "multi-volumenes")
    
    foreach ($container in $containers) {
        docker stop $container 2>$null | Out-Null
        docker rm $container 2>$null | Out-Null
    }
}

# Ejemplo 1: Servidor Web con Archivos Locales
function Test-WebServerVolumes {
    Write-Green "`n🌐 === EJEMPLO 1: SERVIDOR WEB CON VOLÚMENES ==="
    
    # Crear directorio y archivos
    Write-Blue "📁 Creando directorio web-content..."
    New-Item -ItemType Directory -Force -Path "web-content" | Out-Null
    
    # Crear archivo HTML simple
    $htmlContent = @"
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Docker Volumes Demo</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .container { background: rgba(255,255,255,0.1); padding: 30px; border-radius: 15px; }
        h1 { color: #fff; text-align: center; }
        .info { background: rgba(255,255,255,0.2); padding: 20px; border-radius: 10px; margin: 20px 0; }
        code { background: rgba(0,0,0,0.3); padding: 5px; border-radius: 3px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🐳 Docker Volumes Demo</h1>
        <div class="info">
            <h3>✨ Este archivo está en tu sistema local!</h3>
            <p>Directorio local: <code>$(Get-Location)\web-content</code></p>
            <p>Directorio contenedor: <code>/usr/share/nginx/html</code></p>
        </div>
        <div class="info">
            <h3>🔄 Prueba la persistencia:</h3>
            <ul>
                <li>Edita este archivo HTML desde tu editor favorito</li>
                <li>Recarga el navegador para ver los cambios</li>
                <li>Los cambios persisten aunque reinicies el contenedor</li>
            </ul>
        </div>
        <div class="info">
            <p><strong>Hora de carga:</strong> <span id="timestamp"></span></p>
            <script>
                document.getElementById('timestamp').textContent = new Date().toLocaleString('es-ES');
            </script>
        </div>
    </div>
</body>
</html>
"@
    
    $htmlContent | Out-File -FilePath "web-content/index.html" -Encoding UTF8
    
    Write-Blue "🚀 Iniciando servidor Nginx con volumen..."
    docker run -d -p 8080:80 `
        -v "${PWD}/web-content:/usr/share/nginx/html:ro" `
        --name nginx-volumes `
        nginx:alpine
    
    if ($LASTEXITCODE -eq 0) {
        Write-Green "✅ Servidor web iniciado correctamente"
        Write-Blue "🌐 Accede a: http://localhost:8080"
        Write-Yellow "💡 Edita el archivo web-content/index.html y recarga el navegador"
        
        # Esperar input del usuario
        Write-Host "`nPresiona Enter para continuar al siguiente ejemplo..." -ForegroundColor Magenta
        Read-Host
        
        # Detener contenedor
        docker stop nginx-volumes | Out-Null
        docker rm nginx-volumes | Out-Null
        Write-Yellow "🛑 Contenedor web detenido"
    } else {
        Write-Red "❌ Error al iniciar servidor web"
    }
}

# Ejemplo 2: Volúmenes Múltiples
function Test-MultipleVolumes {
    Write-Green "`n📂 === EJEMPLO 2: MÚLTIPLES VOLÚMENES ==="
    
    # Crear directorios
    Write-Blue "📁 Creando estructura de directorios..."
    New-Item -ItemType Directory -Force -Path "datos", "logs", "config" | Out-Null
    
    # Crear archivos de ejemplo
    "debug=true`nport=3000`nenv=development" | Out-File -FilePath "config/app.conf" -Encoding UTF8
    "$(Get-Date): Aplicación iniciada" | Out-File -FilePath "logs/app.log" -Encoding UTF8
    "sample,data,file`n1,2,3`n4,5,6" | Out-File -FilePath "datos/sample.csv" -Encoding UTF8
    
    Write-Blue "🚀 Iniciando contenedor con múltiples volúmenes..."
    docker run -d `
        -v "${PWD}/datos:/app/data" `
        -v "${PWD}/logs:/app/logs" `
        -v "${PWD}/config:/app/config:ro" `
        --name multi-volumenes `
        ubuntu:latest `
        sleep 3600
    
    if ($LASTEXITCODE -eq 0) {
        Write-Green "✅ Contenedor iniciado con múltiples volúmenes"
        
        Write-Blue "📊 Verificando montajes:"
        docker exec multi-volumenes df -h | Select-String "/app"
        
        Write-Blue "`n📁 Contenido de directorios montados:"
        Write-Host "Config:" -ForegroundColor Yellow
        docker exec multi-volumenes ls -la /app/config
        Write-Host "`nData:" -ForegroundColor Yellow  
        docker exec multi-volumenes ls -la /app/data
        Write-Host "`nLogs:" -ForegroundColor Yellow
        docker exec multi-volumenes ls -la /app/logs
        
        # Demostrar escritura desde el contenedor
        Write-Blue "`n✍️  Escribiendo archivo desde el contenedor..."
        docker exec multi-volumenes bash -c "echo 'Archivo creado desde el contenedor: $(date)' > /app/data/container-file.txt"
        
        Write-Green "✅ Verifica que el archivo fue creado en tu directorio local:"
        Get-Content "datos/container-file.txt"
        
        # Esperar input del usuario
        Write-Host "`nPresiona Enter para continuar..." -ForegroundColor Magenta
        Read-Host
        
        # Limpiar
        docker stop multi-volumenes | Out-Null
        docker rm multi-volumenes | Out-Null
        Write-Yellow "🛑 Contenedor detenido"
    } else {
        Write-Red "❌ Error al iniciar contenedor"
    }
}

# Ejemplo 3: Volumen Nombrado vs Bind Mount
function Test-NamedVolumes {
    Write-Green "`n📦 === EJEMPLO 3: VOLÚMENES NOMBRADOS VS BIND MOUNTS ==="
    
    # Crear volumen nombrado
    Write-Blue "🔧 Creando volumen nombrado..."
    docker volume create mi-volumen-nombrado | Out-Null
    
    # Probar volumen nombrado
    Write-Blue "🚀 Probando volumen nombrado..."
    docker run --rm `
        -v mi-volumen-nombrado:/data `
        ubuntu:latest `
        bash -c "echo 'Datos en volumen nombrado: $(date)' > /data/named-volume.txt && cat /data/named-volume.txt"
    
    # Probar bind mount  
    Write-Blue "🚀 Probando bind mount..."
    New-Item -ItemType Directory -Force -Path "bind-mount-data" | Out-Null
    docker run --rm `
        -v "${PWD}/bind-mount-data:/data" `
        ubuntu:latest `
        bash -c "echo 'Datos en bind mount: $(date)' > /data/bind-mount.txt && cat /data/bind-mount.txt"
    
    Write-Blue "`n📊 Comparación:"
    Write-Host "Volumen nombrado - Gestionado por Docker:" -ForegroundColor Yellow
    docker volume inspect mi-volumen-nombrado --format "{{.Mountpoint}}"
    
    Write-Host "`nBind mount - En tu directorio:" -ForegroundColor Yellow
    Write-Host "$(Get-Location)\bind-mount-data"
    Get-Content "bind-mount-data/bind-mount.txt"
    
    # Listar volúmenes
    Write-Blue "`n📋 Volúmenes Docker existentes:"
    docker volume ls | Select-String "mi-volumen"
    
    # Esperar input del usuario
    Write-Host "`nPresiona Enter para continuar..." -ForegroundColor Magenta
    Read-Host
    
    # Limpiar
    docker volume rm mi-volumen-nombrado | Out-Null
    Write-Yellow "🛑 Volumen nombrado eliminado"
}

# Ejemplo 4: Desarrollo con Flask
function Test-DevelopmentWorkflow {
    Write-Green "`n🐍 === EJEMPLO 4: DESARROLLO CON PYTHON Y FLASK ==="
    
    # Crear directorio del proyecto
    Write-Blue "📁 Creando aplicación Flask..."
    New-Item -ItemType Directory -Force -Path "flask-app" | Out-Null
    
    # Crear aplicación Flask
    $flaskApp = @"
from flask import Flask, render_template_string
from datetime import datetime
import os

app = Flask(__name__)

HTML_TEMPLATE = '''
<!DOCTYPE html>
<html>
<head>
    <title>Flask con Docker Volumes</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f0f2f5; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .info { background: #e3f2fd; padding: 15px; border-radius: 5px; margin: 15px 0; border-left: 4px solid #2196f3; }
        code { background: #f5f5f5; padding: 2px 6px; border-radius: 3px; font-family: monospace; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🐍 Flask + Docker Volumes</h1>
            <p>Aplicación ejecutándose en contenedor Docker</p>
        </div>
        
        <div class="info">
            <h3>📊 Información del Contenedor:</h3>
            <p><strong>Timestamp:</strong> {{ timestamp }}</p>
            <p><strong>Working Directory:</strong> <code>{{ working_dir }}</code></p>
            <p><strong>Hostname:</strong> <code>{{ hostname }}</code></p>
        </div>
        
        <div class="info">
            <h3>📁 Volúmenes:</h3>
            <p>Código fuente montado desde: <code>./flask-app</code></p>
            <p>Directorio contenedor: <code>/app</code></p>
            <p>💡 Edita este archivo Python y la aplicación se reiniciará automáticamente!</p>
        </div>
        
        <div class="info">
            <h3>🔄 Para probar:</h3>
            <ol>
                <li>Edita el archivo <code>flask-app/app.py</code></li>
                <li>Modifica el mensaje de bienvenida</li>
                <li>Recarga esta página</li>
                <li>¡Los cambios se reflejan inmediatamente!</li>
            </ol>
        </div>
        
        <div style="text-align: center; margin-top: 30px; color: #666;">
            <p>🐳 Powered by Docker Volumes</p>
        </div>
    </div>
</body>
</html>
'''

@app.route('/')
def home():
    return render_template_string(HTML_TEMPLATE,
        timestamp=datetime.now().strftime('%Y-%m-%d %H:%M:%S'),
        working_dir=os.getcwd(),
        hostname=os.uname().nodename if hasattr(os, 'uname') else 'windows-container'
    )

if __name__ == '__main__':
    print("🚀 Flask app iniciándose...")
    print("📁 Directorio actual:", os.getcwd())
    print("📂 Archivos:", os.listdir('.'))
    app.run(host='0.0.0.0', port=5000, debug=True)
"@
    
    $flaskApp | Out-File -FilePath "flask-app/app.py" -Encoding UTF8
    "flask" | Out-File -FilePath "flask-app/requirements.txt" -Encoding UTF8
    
    Write-Blue "🚀 Iniciando aplicación Flask con volumen..."
    Start-Process docker -ArgumentList @(
        "run", "-d", "-p", "5000:5000",
        "-v", "${PWD}/flask-app:/app",
        "-w", "/app", 
        "--name", "flask-dev",
        "python:3.11-slim",
        "bash", "-c", "pip install -r requirements.txt && python app.py"
    ) -Wait
    
    if ($LASTEXITCODE -eq 0) {
        Write-Green "✅ Aplicación Flask iniciada"
        Write-Blue "🌐 Accede a: http://localhost:5000"
        Write-Yellow "💡 Edita flask-app/app.py para ver cambios en vivo"
        
        # Esperar a que la app esté lista
        Write-Blue "⏳ Esperando a que la aplicación esté lista..."
        Start-Sleep -Seconds 10
        
        # Esperar input del usuario
        Write-Host "`nPresiona Enter para continuar..." -ForegroundColor Magenta
        Read-Host
        
        # Detener contenedor
        docker stop flask-dev | Out-Null
        docker rm flask-dev | Out-Null
        Write-Yellow "🛑 Aplicación Flask detenida"
    } else {
        Write-Red "❌ Error al iniciar aplicación Flask"
    }
}

# Ejemplo 5: Backup y Restore
function Test-BackupRestore {
    Write-Green "`n💾 === EJEMPLO 5: BACKUP Y RESTORE CON VOLÚMENES ==="
    
    Write-Blue "🔧 Creando volumen de datos..."
    docker volume create datos-importantes | Out-Null
    
    # Crear algunos datos
    Write-Blue "📝 Creando datos de ejemplo..."
    docker run --rm `
        -v datos-importantes:/data `
        ubuntu:latest `
        bash -c "
            echo 'Archivo importante 1' > /data/importante1.txt
            echo 'Archivo importante 2' > /data/importante2.txt
            echo 'Datos críticos del $(date)' > /data/backup-test.txt
            mkdir -p /data/subdirectorio
            echo 'Archivo en subdirectorio' > /data/subdirectorio/sub-file.txt
        "
    
    # Crear directorio de backup
    New-Item -ItemType Directory -Force -Path "backups" | Out-Null
    
    # Hacer backup
    Write-Blue "💾 Creando backup del volumen..."
    docker run --rm `
        -v datos-importantes:/source:ro `
        -v "${PWD}/backups:/backup" `
        ubuntu:latest `
        bash -c "cd /source && tar czf /backup/datos-backup-$(date +%Y%m%d-%H%M%S).tar.gz ."
    
    Write-Green "✅ Backup creado en ./backups/"
    Get-ChildItem -Path "backups" -Filter "*.tar.gz" | Format-Table Name, Length, LastWriteTime
    
    # Eliminar volumen original
    Write-Yellow "🗑️  Simulando pérdida de datos (eliminando volumen original)..."
    docker volume rm datos-importantes | Out-Null
    
    # Recrear volumen vacío
    Write-Blue "🔧 Recreando volumen vacío..."
    docker volume create datos-importantes | Out-Null
    
    # Restaurar desde backup
    Write-Blue "📥 Restaurando desde backup..."
    $backupFile = (Get-ChildItem -Path "backups" -Filter "*.tar.gz" | Sort-Object LastWriteTime -Descending | Select-Object -First 1).Name
    
    docker run --rm `
        -v datos-importantes:/target `
        -v "${PWD}/backups:/backup:ro" `
        ubuntu:latest `
        bash -c "cd /target && tar xzf /backup/$backupFile"
    
    # Verificar restauración
    Write-Blue "✅ Verificando datos restaurados..."
    docker run --rm `
        -v datos-importantes:/data `
        ubuntu:latest `
        bash -c "echo '=== Contenido restaurado ==='; ls -la /data/; echo; echo '=== Contenido de archivos ==='; cat /data/*.txt"
    
    Write-Green "✅ Datos restaurados correctamente!"
    
    # Esperar input del usuario
    Write-Host "`nPresiona Enter para continuar..." -ForegroundColor Magenta
    Read-Host
    
    # Limpiar
    docker volume rm datos-importantes | Out-Null
    Write-Yellow "🛑 Volumen de prueba eliminado"
}

# Función principal
function Main {
    Write-Green "🐳 === DEMO COMPLETA: VOLÚMENES DOCKER ==="
    Write-Blue "Esta demo mostrará diferentes usos prácticos de volúmenes Docker"
    
    # Verificar Docker
    if (-not (Test-DockerRunning)) {
        Write-Red "❌ Docker no está ejecutándose o no está instalado"
        Write-Yellow "Por favor, inicia Docker Desktop y vuelve a ejecutar este script"
        return
    }
    
    Write-Green "✅ Docker está ejecutándose correctamente"
    
    # Limpiar contenedores existentes
    Stop-ExistingContainers
    
    # Mostrar menú
    do {
        Write-Host "`n" -ForegroundColor Green
        Write-Green "📋 === MENÚ DE EJEMPLOS ==="
        Write-Host "1. 🌐 Servidor Web con Archivos Locales" -ForegroundColor Cyan
        Write-Host "2. 📂 Múltiples Volúmenes" -ForegroundColor Cyan  
        Write-Host "3. 📦 Volúmenes Nombrados vs Bind Mounts" -ForegroundColor Cyan
        Write-Host "4. 🐍 Desarrollo con Flask" -ForegroundColor Cyan
        Write-Host "5. 💾 Backup y Restore" -ForegroundColor Cyan
        Write-Host "6. 🚀 Ejecutar TODOS los ejemplos" -ForegroundColor Yellow
        Write-Host "0. 🚪 Salir" -ForegroundColor Red
        
        $choice = Read-Host "`nSelecciona una opción (0-6)"
        
        switch ($choice) {
            "1" { Test-WebServerVolumes }
            "2" { Test-MultipleVolumes }
            "3" { Test-NamedVolumes }
            "4" { Test-DevelopmentWorkflow }
            "5" { Test-BackupRestore }
            "6" { 
                Test-WebServerVolumes
                Test-MultipleVolumes
                Test-NamedVolumes
                Test-DevelopmentWorkflow
                Test-BackupRestore
                Write-Green "`n🎉 ¡Todos los ejemplos completados!"
            }
            "0" { 
                Write-Yellow "👋 ¡Gracias por probar los ejemplos de volúmenes Docker!"
                break
            }
            default { Write-Red "❌ Opción inválida. Por favor, selecciona 0-6." }
        }
    } while ($choice -ne "0")
    
    # Limpiar al final
    Write-Blue "`n🧹 Limpiando recursos..."
    Stop-ExistingContainers
    
    # Limpiar directorios creados
    $dirs = @("web-content", "datos", "logs", "config", "flask-app", "bind-mount-data", "backups")
    foreach ($dir in $dirs) {
        if (Test-Path $dir) {
            Remove-Item -Recurse -Force $dir -ErrorAction SilentlyContinue
        }
    }
    
    Write-Green "✅ Limpieza completada"
    Write-Yellow "`n📚 Para aprender más sobre volúmenes Docker:"
    Write-Host "   • Revisa los archivos README.md en este directorio" -ForegroundColor Cyan
    Write-Host "   • Documenta tus propios casos de uso" -ForegroundColor Cyan
    Write-Host "   • Experimenta con diferentes tipos de volúmenes" -ForegroundColor Cyan
    
    Write-Green "`n🐳 ¡Happy Docker Voluming! 🚀"
}

# Ejecutar función principal
Main
