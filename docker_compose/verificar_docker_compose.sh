#!/bin/bash

# Script de Verificación Docker Compose - Práctica Completa
# Verifica que todos los ejercicios estén configurados correctamente

echo "🐳 VERIFICADOR DOCKER COMPOSE - Práctica Completa"
echo "================================================="
echo ""

# Colores para output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Contadores
TOTAL_TESTS=0
PASSED_TESTS=0
FAILED_TESTS=0

# Función para mostrar resultado
show_result() {
    local test_name="$1"
    local result="$2"
    TOTAL_TESTS=$((TOTAL_TESTS + 1))
    
    if [ "$result" = "PASS" ]; then
        echo -e "${GREEN}✅ $test_name${NC}"
        PASSED_TESTS=$((PASSED_TESTS + 1))
    else
        echo -e "${RED}❌ $test_name${NC}"
        FAILED_TESTS=$((FAILED_TESTS + 1))
    fi
}

# Función para verificar archivo
check_file() {
    local file_path="$1"
    local description="$2"
    
    if [ -f "$file_path" ]; then
        show_result "$description" "PASS"
        return 0
    else
        show_result "$description - Archivo no encontrado: $file_path" "FAIL"
        return 1
    fi
}

# Función para verificar directorio
check_directory() {
    local dir_path="$1"
    local description="$2"
    
    if [ -d "$dir_path" ]; then
        show_result "$description" "PASS"
        return 0
    else
        show_result "$description - Directorio no encontrado: $dir_path" "FAIL"
        return 1
    fi
}

# Función para verificar Docker Compose file
check_compose_file() {
    local compose_file="$1"
    local description="$2"
    
    if [ -f "$compose_file" ]; then
        # Verificar sintaxis básica con docker compose config
        if docker compose -f "$compose_file" config >/dev/null 2>&1; then
            show_result "$description - Sintaxis válida" "PASS"
            return 0
        else
            show_result "$description - Sintaxis inválida" "FAIL"
            return 1
        fi
    else
        show_result "$description - Archivo no encontrado" "FAIL"
        return 1
    fi
}

echo "🔍 VERIFICANDO ESTRUCTURA DE DIRECTORIOS"
echo "-----------------------------------------"

# Verificar estructura principal
check_directory "." "Directorio docker_compose existe"
check_file "README.md" "Guía maestra Docker Compose"

# Verificar ejercicio básico
echo ""
echo "🟢 EJERCICIO BÁSICO (nginx + redis)"
check_directory "basico" "Directorio básico"
check_file "basico/README.md" "Guía ejercicio básico"
check_file "basico/docker-compose.yml" "Docker Compose básico"
check_file "basico/vimrc_config.txt" "Configuración vim"

# Verificar ejercicio Flask + MySQL
echo ""
echo "🟡 EJERCICIO FLASK + MYSQL"
check_directory "flask_mysql" "Directorio flask_mysql"
check_file "flask_mysql/README.md" "Guía Flask + MySQL"
check_file "flask_mysql/docker-compose.yml" "Docker Compose Flask"
check_directory "flask_mysql/app" "Directorio app"
check_file "flask_mysql/app/Dockerfile" "Dockerfile Flask"
check_file "flask_mysql/app/app.py" "Aplicación Flask"
check_file "flask_mysql/app/requirements.txt" "Dependencias Python"
check_directory "flask_mysql/db" "Directorio db"
check_file "flask_mysql/db/init.sql" "Script inicialización BD"

# Verificar ejercicio FTP
echo ""
echo "🔴 EJERCICIO SERVIDOR FTP"
check_directory "ftp_server" "Directorio ftp_server"
check_file "ftp_server/README.md" "Guía servidor FTP"
check_file "ftp_server/docker-compose.yml" "Docker Compose FTP"
check_file "ftp_server/docker-compose-panubo.yml" "Docker Compose alternativo"

echo ""
echo "🧪 VERIFICANDO SINTAXIS DOCKER COMPOSE"
echo "--------------------------------------"

# Verificar sintaxis de archivos Docker Compose
if command -v docker >/dev/null 2>&1; then
    check_compose_file "basico/docker-compose.yml" "Compose básico"
    check_compose_file "flask_mysql/docker-compose.yml" "Compose Flask"
    check_compose_file "ftp_server/docker-compose.yml" "Compose FTP"
    check_compose_file "ftp_server/docker-compose-panubo.yml" "Compose FTP alternativo"
else
    show_result "Docker no está instalado - Saltando verificación de sintaxis" "FAIL"
fi

echo ""
echo "📊 VERIFICANDO CONTENIDO DE ARCHIVOS"
echo "------------------------------------"

# Verificar contenido clave en archivos
if [ -f "basico/docker-compose.yml" ]; then
    if grep -q "nginx" "basico/docker-compose.yml" && grep -q "redis" "basico/docker-compose.yml"; then
        show_result "Compose básico contiene nginx y redis" "PASS"
    else
        show_result "Compose básico no contiene servicios esperados" "FAIL"
    fi
fi

if [ -f "flask_mysql/docker-compose.yml" ]; then
    if grep -q "mysql" "flask_mysql/docker-compose.yml" && grep -q "build" "flask_mysql/docker-compose.yml"; then
        show_result "Compose Flask contiene MySQL y build" "PASS"
    else
        show_result "Compose Flask no contiene configuración esperada" "FAIL"
    fi
fi

if [ -f "ftp_server/docker-compose.yml" ]; then
    if grep -q "vsftpd" "ftp_server/docker-compose.yml" && grep -q "21:21" "ftp_server/docker-compose.yml"; then
        show_result "Compose FTP contiene vsftpd y puerto 21" "PASS"
    else
        show_result "Compose FTP no contiene configuración esperada" "FAIL"
    fi
fi

# Verificar aplicación Flask
if [ -f "flask_mysql/app/app.py" ]; then
    if grep -q "Flask" "flask_mysql/app/app.py" && grep -q "mysql.connector" "flask_mysql/app/app.py"; then
        show_result "App Flask contiene imports necesarios" "PASS"
    else
        show_result "App Flask no contiene imports esperados" "FAIL"
    fi
fi

# Verificar script SQL
if [ -f "flask_mysql/db/init.sql" ]; then
    if grep -q "CREATE DATABASE" "flask_mysql/db/init.sql" && grep -q "INSERT" "flask_mysql/db/init.sql"; then
        show_result "Script SQL contiene CREATE e INSERT" "PASS"
    else
        show_result "Script SQL no contiene comandos esperados" "FAIL"
    fi
fi

echo ""
echo "🏆 RESUMEN DE VERIFICACIÓN"
echo "========================="
echo -e "Total de pruebas: ${BLUE}$TOTAL_TESTS${NC}"
echo -e "Pruebas exitosas: ${GREEN}$PASSED_TESTS${NC}"
echo -e "Pruebas fallidas: ${RED}$FAILED_TESTS${NC}"

if [ $FAILED_TESTS -eq 0 ]; then
    echo ""
    echo -e "${GREEN}🎉 ¡EXCELENTE! Todos los ejercicios Docker Compose están correctamente configurados.${NC}"
    echo -e "${GREEN}✅ El proyecto está listo para ser usado.${NC}"
    echo ""
    echo "📋 PRÓXIMOS PASOS:"
    echo "1. Levantar máquinas virtuales: vagrant up"
    echo "2. Instalar Docker en servidorUbuntu"
    echo "3. Comenzar con ejercicio básico: cd basico/"
    exit 0
else
    echo ""
    echo -e "${RED}⚠️  Se encontraron $FAILED_TESTS errores en la configuración.${NC}"
    echo -e "${YELLOW}🔧 Por favor, revisa los archivos faltantes o con errores.${NC}"
    exit 1
fi
