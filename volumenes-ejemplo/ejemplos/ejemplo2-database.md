# Ejemplo 2: Base de Datos con Persistencia

Este ejemplo demuestra cómo usar volúmenes para persistir datos de una base de datos PostgreSQL.

## 🎯 Objetivos

- Crear un contenedor PostgreSQL con datos persistentes
- Demostrar que los datos sobreviven al reinicio del contenedor
- Mostrar backup y restauración usando volúmenes
- Scripts de inicialización automática

## 📁 Estructura del Ejemplo

```
ejemplo2-database/
├── postgres-data/          # Datos de la base de datos (generado automáticamente)
├── init-scripts/           # Scripts de inicialización
│   ├── 01-create-tables.sql
│   └── 02-insert-data.sql
├── backups/                # Directorio para backups
├── docker-compose.yml      # Configuración Docker Compose
└── manage-db.sh           # Script de gestión
```

## 🔧 Configuración

### 1. Crear estructura de directorios

```bash
mkdir -p postgres-data init-scripts backups
```

### 2. Script de inicialización - Crear tablas

**Archivo: `init-scripts/01-create-tables.sql`**
```sql
-- Crear base de datos de ejemplo
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT true
);

CREATE TABLE IF NOT EXISTS productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INTEGER DEFAULT 0,
    categoria VARCHAR(50),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS pedidos (
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER REFERENCES usuarios(id),
    producto_id INTEGER REFERENCES productos(id),
    cantidad INTEGER NOT NULL,
    precio_total DECIMAL(10,2) NOT NULL,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(20) DEFAULT 'pendiente'
);

-- Crear índices para mejorar rendimiento
CREATE INDEX idx_usuarios_email ON usuarios(email);
CREATE INDEX idx_productos_categoria ON productos(categoria);
CREATE INDEX idx_pedidos_usuario ON pedidos(usuario_id);
CREATE INDEX idx_pedidos_fecha ON pedidos(fecha_pedido);

COMMENT ON TABLE usuarios IS 'Tabla de usuarios del sistema';
COMMENT ON TABLE productos IS 'Catálogo de productos';
COMMENT ON TABLE pedidos IS 'Historial de pedidos';
```

### 3. Script de inicialización - Insertar datos

**Archivo: `init-scripts/02-insert-data.sql`**
```sql
-- Insertar usuarios de prueba
INSERT INTO usuarios (nombre, email) VALUES 
('Juan Pérez', 'juan@example.com'),
('María González', 'maria@example.com'),
('Carlos López', 'carlos@example.com'),
('Ana Martínez', 'ana@example.com'),
('Luis Rodríguez', 'luis@example.com');

-- Insertar productos de prueba
INSERT INTO productos (nombre, descripcion, precio, stock, categoria) VALUES 
('Laptop Dell XPS 13', 'Ultrabook con procesador Intel i7, 16GB RAM, 512GB SSD', 1299.99, 15, 'electrónicos'),
('Smartphone Samsung Galaxy', 'Teléfono Android con cámara de 64MP', 699.99, 25, 'electrónicos'),
('Libro: Python para Data Science', 'Guía completa de Python aplicado a ciencia de datos', 39.99, 50, 'libros'),
('Silla Ergonómica', 'Silla de oficina con soporte lumbar ajustable', 299.99, 8, 'muebles'),
('Monitor 4K 27 pulgadas', 'Monitor profesional para diseño y programación', 449.99, 12, 'electrónicos'),
('Mesa de Trabajo Regulable', 'Mesa ajustable en altura para trabajo de pie/sentado', 599.99, 6, 'muebles'),
('Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 199.99, 30, 'electrónicos');

-- Insertar pedidos de ejemplo
INSERT INTO pedidos (usuario_id, producto_id, cantidad, precio_total, estado) VALUES 
(1, 1, 1, 1299.99, 'completado'),
(2, 3, 2, 79.98, 'completado'),
(3, 2, 1, 699.99, 'pendiente'),
(4, 4, 1, 299.99, 'completado'),
(5, 7, 2, 399.98, 'enviado'),
(1, 5, 1, 449.99, 'completado'),
(2, 6, 1, 599.99, 'pendiente');

-- Crear una vista para reportes
CREATE VIEW reporte_ventas AS
SELECT 
    u.nombre as usuario,
    p.nombre as producto,
    p.categoria,
    o.cantidad,
    o.precio_total,
    o.fecha_pedido,
    o.estado
FROM pedidos o
JOIN usuarios u ON o.usuario_id = u.id
JOIN productos p ON o.producto_id = p.id
ORDER BY o.fecha_pedido DESC;

-- Crear función para calcular total de ventas
CREATE OR REPLACE FUNCTION total_ventas_usuario(user_id INTEGER)
RETURNS DECIMAL(10,2) AS $$
DECLARE
    total DECIMAL(10,2);
BEGIN
    SELECT COALESCE(SUM(precio_total), 0) INTO total
    FROM pedidos 
    WHERE usuario_id = user_id AND estado = 'completado';
    
    RETURN total;
END;
$$ LANGUAGE plpgsql;
```

### 4. Docker Compose Configuration

**Archivo: `docker-compose.yml`**
```yaml
version: '3.8'

services:
  postgres:
    image: postgres:15
    container_name: postgres-persistente
    environment:
      POSTGRES_DB: tienda_db
      POSTGRES_USER: admin
      POSTGRES_PASSWORD: secreto123
      PGDATA: /var/lib/postgresql/data/pgdata
    ports:
      - "5432:5432"
    volumes:
      # Volumen para persistir datos
      - ./postgres-data:/var/lib/postgresql/data
      # Scripts de inicialización
      - ./init-scripts:/docker-entrypoint-initdb.d
    restart: unless-stopped
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U admin -d tienda_db"]
      interval: 10s
      timeout: 5s
      retries: 5

  adminer:
    image: adminer:latest
    container_name: adminer-web
    ports:
      - "8080:8080"
    depends_on:
      - postgres
    restart: unless-stopped
    environment:
      ADMINER_DEFAULT_SERVER: postgres
      ADMINER_DESIGN: pepa-linha

volumes:
  postgres_data:
```

### 5. Script de gestión

**Archivo: `manage-db.sh`**
```bash
#!/bin/bash

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuración
DB_CONTAINER="postgres-persistente"
DB_NAME="tienda_db"
DB_USER="admin"
BACKUP_DIR="./backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

print_usage() {
    echo "📚 Uso: $0 {start|stop|restart|status|backup|restore|psql|logs|clean}"
    echo ""
    echo "Comandos disponibles:"
    echo "  start     - Iniciar base de datos"
    echo "  stop      - Detener base de datos"
    echo "  restart   - Reiniciar base de datos"
    echo "  status    - Ver estado del contenedor"
    echo "  backup    - Crear backup de la base de datos"
    echo "  restore   - Restaurar desde backup"
    echo "  psql      - Conectar a PostgreSQL"
    echo "  logs      - Ver logs del contenedor"
    echo "  clean     - Limpiar contenedores y volúmenes"
}

start_db() {
    echo -e "${GREEN}🚀 Iniciando base de datos PostgreSQL...${NC}"
    
    # Crear directorios necesarios
    mkdir -p postgres-data init-scripts backups
    
    # Iniciar con Docker Compose
    docker-compose up -d postgres
    
    # Esperar a que esté listo
    echo -e "${YELLOW}⏳ Esperando a que PostgreSQL esté listo...${NC}"
    sleep 10
    
    # Verificar estado
    if docker ps | grep -q $DB_CONTAINER; then
        echo -e "${GREEN}✅ PostgreSQL iniciado correctamente${NC}"
        echo -e "${BLUE}🌐 Adminer disponible en: http://localhost:8080${NC}"
        echo -e "${BLUE}📊 Datos guardados en: $(pwd)/postgres-data${NC}"
    else
        echo -e "${RED}❌ Error al iniciar PostgreSQL${NC}"
        return 1
    fi
}

stop_db() {
    echo -e "${YELLOW}🛑 Deteniendo base de datos...${NC}"
    docker-compose down
    echo -e "${GREEN}✅ Base de datos detenida${NC}"
}

restart_db() {
    echo -e "${YELLOW}🔄 Reiniciando base de datos...${NC}"
    stop_db
    sleep 3
    start_db
}

status_db() {
    echo -e "${BLUE}📊 Estado de la base de datos:${NC}"
    docker-compose ps
    
    if docker ps | grep -q $DB_CONTAINER; then
        echo ""
        echo -e "${GREEN}✅ PostgreSQL está ejecutándose${NC}"
        
        # Información del contenedor
        echo -e "${BLUE}📦 Información del contenedor:${NC}"
        docker inspect $DB_CONTAINER --format='{{range .Mounts}}{{.Source}} -> {{.Destination}} ({{.Type}}){{"\n"}}{{end}}'
        
        # Tamaño de los datos
        if [ -d "./postgres-data" ]; then
            SIZE=$(du -sh ./postgres-data 2>/dev/null | cut -f1)
            echo -e "${BLUE}💾 Tamaño de datos: ${SIZE}${NC}"
        fi
    else
        echo -e "${RED}❌ PostgreSQL no está ejecutándose${NC}"
    fi
}

backup_db() {
    echo -e "${GREEN}💾 Creando backup de la base de datos...${NC}"
    
    mkdir -p $BACKUP_DIR
    
    # Crear backup usando pg_dump
    docker exec $DB_CONTAINER pg_dump -U $DB_USER $DB_NAME > "$BACKUP_DIR/backup_$TIMESTAMP.sql"
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Backup creado: $BACKUP_DIR/backup_$TIMESTAMP.sql${NC}"
        
        # Comprimir backup
        gzip "$BACKUP_DIR/backup_$TIMESTAMP.sql"
        echo -e "${GREEN}🗜️  Backup comprimido: $BACKUP_DIR/backup_$TIMESTAMP.sql.gz${NC}"
    else
        echo -e "${RED}❌ Error al crear backup${NC}"
    fi
}

restore_db() {
    echo -e "${YELLOW}📥 Restaurar desde backup${NC}"
    
    # Listar backups disponibles
    echo "Backups disponibles:"
    ls -la $BACKUP_DIR/*.sql.gz 2>/dev/null || (echo "No hay backups disponibles" && return 1)
    
    read -p "Ingrese el nombre del archivo de backup: " backup_file
    
    if [ ! -f "$BACKUP_DIR/$backup_file" ]; then
        echo -e "${RED}❌ Archivo de backup no encontrado${NC}"
        return 1
    fi
    
    # Descomprimir si es necesario
    if [[ $backup_file == *.gz ]]; then
        gunzip -c "$BACKUP_DIR/$backup_file" | docker exec -i $DB_CONTAINER psql -U $DB_USER $DB_NAME
    else
        docker exec -i $DB_CONTAINER psql -U $DB_USER $DB_NAME < "$BACKUP_DIR/$backup_file"
    fi
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Backup restaurado correctamente${NC}"
    else
        echo -e "${RED}❌ Error al restaurar backup${NC}"
    fi
}

connect_psql() {
    echo -e "${BLUE}🐘 Conectando a PostgreSQL...${NC}"
    echo "Comandos útiles:"
    echo "  \\dt          - Listar tablas"
    echo "  \\d tabla     - Describir tabla"
    echo "  \\q           - Salir"
    echo ""
    
    docker exec -it $DB_CONTAINER psql -U $DB_USER $DB_NAME
}

show_logs() {
    echo -e "${BLUE}📋 Logs de PostgreSQL:${NC}"
    docker logs -f $DB_CONTAINER
}

clean_all() {
    echo -e "${RED}⚠️  ADVERTENCIA: Esto eliminará TODOS los datos!${NC}"
    read -p "¿Está seguro? (yes/no): " confirm
    
    if [ "$confirm" = "yes" ]; then
        echo -e "${YELLOW}🧹 Limpiando contenedores y datos...${NC}"
        docker-compose down -v
        sudo rm -rf postgres-data/*
        echo -e "${GREEN}✅ Limpieza completada${NC}"
    else
        echo -e "${BLUE}ℹ️  Operación cancelada${NC}"
    fi
}

# Función principal
case "$1" in
    start)
        start_db
        ;;
    stop)
        stop_db
        ;;
    restart)
        restart_db
        ;;
    status)
        status_db
        ;;
    backup)
        backup_db
        ;;
    restore)
        restore_db
        ;;
    psql)
        connect_psql
        ;;
    logs)
        show_logs
        ;;
    clean)
        clean_all
        ;;
    *)
        print_usage
        exit 1
        ;;
esac
```

## 🚀 Cómo Ejecutar

### 1. Iniciar la base de datos

```bash
# Dar permisos de ejecución al script
chmod +x manage-db.sh

# Iniciar la base de datos
./manage-db.sh start
```

### 2. Acceder a la base de datos

```bash
# Via línea de comandos
./manage-db.sh psql

# Via interfaz web (Adminer)
# Ir a: http://localhost:8080
# Server: postgres
# Username: admin
# Password: secreto123
# Database: tienda_db
```

### 3. Probar persistencia

```bash
# Detener contenedor
./manage-db.sh stop

# Reiniciar contenedor
./manage-db.sh start

# Los datos deberían seguir ahí
./manage-db.sh psql
```

## 📊 Consultas de Ejemplo

```sql
-- Ver todos los usuarios
SELECT * FROM usuarios;

-- Ver reporte de ventas
SELECT * FROM reporte_ventas;

-- Calcular total de ventas por usuario
SELECT 
    nombre,
    total_ventas_usuario(id) as total_gastado
FROM usuarios;

-- Productos más vendidos
SELECT 
    p.nombre,
    p.categoria,
    SUM(o.cantidad) as total_vendido,
    SUM(o.precio_total) as ingresos
FROM productos p
JOIN pedidos o ON p.id = o.producto_id
WHERE o.estado = 'completado'
GROUP BY p.id, p.nombre, p.categoria
ORDER BY total_vendido DESC;
```

## 💾 Gestión de Backups

```bash
# Crear backup
./manage-db.sh backup

# Listar backups
ls -la backups/

# Restaurar backup
./manage-db.sh restore
```

## 🔧 Comandos Útiles

```bash
# Ver estado
./manage-db.sh status

# Ver logs
./manage-db.sh logs

# Conectar a PostgreSQL
./manage-db.sh psql

# Reiniciar (mantiene datos)
./manage-db.sh restart

# Limpiar todo (CUIDADO: elimina datos)
./manage-db.sh clean
```

## 💡 Casos de Uso

- **Desarrollo**: Base de datos local con datos persistentes
- **Testing**: Datos de prueba que no se pierden
- **Backup**: Estrategia de respaldo automática
- **Migración**: Mover datos entre entornos

## 🎯 Puntos Clave Aprendidos

1. Los datos persisten aunque elimines el contenedor
2. Los scripts de inicialización solo se ejecutan en el primer arranque
3. Los volúmenes permiten backup y restore fáciles
4. Docker Compose simplifica la gestión de configuraciones complejas

¡Experimenta insertando datos, reiniciando contenedores y verificando la persistencia! 🗃️
