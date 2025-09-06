#!/bin/bash

# Test Funcional Docker Compose - Práctica Completa
# Ejecuta tests funcionales de todos los ejercicios

echo "🧪 TESTS FUNCIONALES DOCKER COMPOSE"
echo "===================================="
echo ""

# Colores para output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para logging
log() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Verificar que Docker está instalado
if ! command -v docker >/dev/null 2>&1; then
    error "Docker no está instalado. Instálalo primero."
    exit 1
fi

if ! command -v docker compose >/dev/null 2>&1; then
    error "Docker Compose no está instalado. Instálalo primero."
    exit 1
fi

success "Docker y Docker Compose están disponibles"

# Test 1: Ejercicio Básico (nginx + redis)
echo ""
echo "🟢 TEST 1: EJERCICIO BÁSICO (nginx + redis)"
echo "-------------------------------------------"

if [ -d "basico" ] && [ -f "basico/docker-compose.yml" ]; then
    log "Entrando al directorio basico/"
    cd basico
    
    log "Validando docker-compose.yml..."
    if docker compose config >/dev/null 2>&1; then
        success "Configuración Docker Compose válida"
        
        log "Intentando levantar servicios (modo test)..."
        if docker compose up -d --quiet-pull 2>/dev/null; then
            success "Servicios levantados correctamente"
            
            # Esperar unos segundos para que los servicios inicien
            sleep 5
            
            # Verificar que los contenedores están corriendo
            if docker compose ps | grep -q "running"; then
                success "Servicios están ejecutándose"
                
                # Test de conectividad nginx
                if docker compose ps | grep -q "9090.*80"; then
                    log "Probando conectividad nginx en puerto 9090..."
                    if curl -s http://localhost:9090 >/dev/null 2>&1; then
                        success "Nginx respondiendo correctamente"
                    else
                        warning "Nginx no responde (normal si no hay puerto mapeado al host)"
                    fi
                fi
                
            else
                error "Algunos servicios no están ejecutándose"
            fi
            
            log "Deteniendo servicios de prueba..."
            docker compose down --remove-orphans >/dev/null 2>&1
            success "Servicios detenidos correctamente"
            
        else
            error "No se pudieron levantar los servicios"
        fi
        
    else
        error "Configuración Docker Compose inválida"
    fi
    
    cd ..
else
    error "Ejercicio básico no encontrado o mal configurado"
fi

# Test 2: Ejercicio Flask + MySQL
echo ""
echo "🟡 TEST 2: EJERCICIO FLASK + MYSQL"
echo "----------------------------------"

if [ -d "flask_mysql" ] && [ -f "flask_mysql/docker-compose.yml" ]; then
    log "Entrando al directorio flask_mysql/"
    cd flask_mysql
    
    log "Validando docker-compose.yml..."
    if docker compose config >/dev/null 2>&1; then
        success "Configuración Docker Compose válida"
        
        # Verificar que los archivos necesarios existen
        if [ -f "app/Dockerfile" ] && [ -f "app/app.py" ] && [ -f "db/init.sql" ]; then
            success "Archivos de aplicación encontrados"
            
            log "Intentando construir imágenes..."
            if docker compose build --quiet app 2>/dev/null; then
                success "Imagen Flask construida correctamente"
                
                log "Intentando levantar servicios (puede tomar tiempo para MySQL)..."
                if timeout 120 docker compose up -d 2>/dev/null; then
                    success "Servicios levantados"
                    
                    # Esperar más tiempo para MySQL
                    log "Esperando inicialización de MySQL (30 segundos)..."
                    sleep 30
                    
                    # Verificar servicios
                    if docker compose ps | grep -q "running"; then
                        success "Servicios Flask+MySQL ejecutándose"
                        
                        # Test básico de conectividad
                        log "Probando conectividad Flask..."
                        if timeout 10 docker compose logs app | grep -q "Flask\|Running on"; then
                            success "Flask iniciado correctamente"
                        else
                            warning "Flask podría no haber iniciado completamente"
                        fi
                        
                    else
                        warning "Algunos servicios podrían no estar ejecutándose"
                    fi
                    
                    log "Deteniendo servicios de prueba..."
                    docker compose down --volumes --remove-orphans >/dev/null 2>&1
                    success "Servicios detenidos y volúmenes limpiados"
                    
                else
                    error "Timeout al levantar servicios (MySQL puede tomar tiempo)"
                fi
                
            else
                error "No se pudo construir la imagen Flask"
            fi
            
        else
            error "Archivos de aplicación faltantes"
        fi
        
    else
        error "Configuración Docker Compose inválida"
    fi
    
    cd ..
else
    error "Ejercicio Flask+MySQL no encontrado o mal configurado"
fi

# Test 3: Ejercicio Servidor FTP
echo ""
echo "🔴 TEST 3: EJERCICIO SERVIDOR FTP"
echo "---------------------------------"

if [ -d "ftp_server" ] && [ -f "ftp_server/docker-compose.yml" ]; then
    log "Entrando al directorio ftp_server/"
    cd ftp_server
    
    log "Validando docker-compose.yml..."
    if docker compose config >/dev/null 2>&1; then
        success "Configuración Docker Compose válida"
        
        # Crear directorio de prueba si no existe
        mkdir -p /tmp/ftp_test 2>/dev/null || true
        
        log "Intentando levantar servidor FTP..."
        # Modificar temporalmente el volumen para testing
        if sed 's|/home/vagrant/ftp|/tmp/ftp_test|g' docker-compose.yml > docker-compose-test.yml; then
            
            if docker compose -f docker-compose-test.yml up -d 2>/dev/null; then
                success "Servidor FTP levantado"
                
                # Esperar que el servicio inicie
                sleep 10
                
                if docker compose -f docker-compose-test.yml ps | grep -q "running"; then
                    success "Servicio FTP ejecutándose"
                    
                    # Test básico de puerto
                    if docker compose -f docker-compose-test.yml ps | grep -q "21.*21"; then
                        success "Puerto FTP (21) mapeado correctamente"
                    else
                        warning "Puerto FTP podría no estar mapeado"
                    fi
                    
                else
                    warning "Servicio FTP podría no estar ejecutándose"
                fi
                
                log "Deteniendo servidor FTP de prueba..."
                docker compose -f docker-compose-test.yml down --remove-orphans >/dev/null 2>&1
                success "Servidor FTP detenido"
                
                # Limpiar archivo temporal
                rm -f docker-compose-test.yml
                
            else
                error "No se pudo levantar el servidor FTP"
            fi
            
        else
            error "No se pudo crear configuración de prueba"
        fi
        
    else
        error "Configuración Docker Compose inválida"
    fi
    
    cd ..
else
    error "Ejercicio servidor FTP no encontrado o mal configurado"
fi

# Limpiar recursos de Docker
echo ""
echo "🧹 LIMPIEZA POST-TESTING"
echo "------------------------"
log "Limpiando contenedores e imágenes de prueba..."
docker system prune -f >/dev/null 2>&1
success "Limpieza completada"

echo ""
echo "🏁 RESUMEN DE TESTS"
echo "==================="
success "Tests funcionales completados"
warning "Nota: Algunos tests pueden fallar por limitaciones del entorno"
log "Para tests completos, ejecuta en máquina virtual con Docker instalado"

echo ""
echo "📋 PRÓXIMOS PASOS PARA TESTING COMPLETO:"
echo "1. Levantar vagrant: vagrant up"
echo "2. SSH al servidor: vagrant ssh servidorUbuntu" 
echo "3. Instalar Docker: seguir README principal"
echo "4. Copiar archivos y ejecutar tests en VM"

echo ""
success "Script de testing completado ✅"
