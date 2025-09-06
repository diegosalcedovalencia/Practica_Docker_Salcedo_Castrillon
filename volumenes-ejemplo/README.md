# Volúmenes en Docker - Guía Práctica

Los volúmenes en Docker permiten compartir directorios entre el sistema anfitrión (host) y los contenedores, proporcionando persistencia de datos y facilitando el intercambio de archivos.

## 🎯 ¿Qué son los volúmenes?

Los volúmenes son directorios que se comparten entre el host y el contenedor. Cuando el contenedor es eliminado, los datos en los volúmenes persisten en el sistema anfitrión.

### Ventajas de usar volúmenes:
- **Persistencia**: Los datos sobreviven a la eliminación del contenedor
- **Compartir**: Fácil intercambio de archivos entre host y contenedor
- **Performance**: Mejor rendimiento que copiar archivos
- **Backup**: Los datos están en el sistema host para respaldo
- **Desarrollo**: Cambios en vivo sin reconstruir la imagen

## 🔧 Tipos de Volúmenes

### 1. Bind Mounts (Montajes de vinculación)
Mapea un directorio específico del host al contenedor.

```bash
# Sintaxis básica
docker run -v /ruta/host:/ruta/contenedor imagen
```

### 2. Named Volumes (Volúmenes nombrados)
Docker gestiona el almacenamiento automáticamente.

```bash
# Crear volumen nombrado
docker volume create mi-volumen

# Usar volumen nombrado
docker run -v mi-volumen:/ruta/contenedor imagen
```

### 3. Parámetro --mount
Sintaxis más explícita y moderna.

```bash
docker run --mount type=bind,source=/ruta/host,target=/ruta/contenedor imagen
```

## 📚 Ejemplos Prácticos

### Ejemplo 1: Servidor Web con Archivos Locales

Crear un contenedor de Nginx que sirva archivos desde tu directorio local:

```bash
# Crear directorio para contenido web
mkdir -p ./web-content

# Crear archivo HTML de ejemplo
echo '<h1>¡Hola desde volúmenes Docker!</h1><p>Este archivo está en el host</p>' > ./web-content/index.html

# Ejecutar Nginx con volumen
docker run -d -p 8080:80 \
  -v "$(pwd)/web-content:/usr/share/nginx/html" \
  --name nginx-volumenes nginx:alpine

# Acceder a http://localhost:8080
```

### Ejemplo 2: Base de Datos con Persistencia

Crear un contenedor MySQL con datos persistentes:

```bash
# Crear directorio para datos
mkdir -p ./mysql-data

# Ejecutar MySQL con volumen para datos
docker run -d \
  -p 3306:3306 \
  -e MYSQL_ROOT_PASSWORD=password123 \
  -e MYSQL_DATABASE=mi_db \
  -v "$(pwd)/mysql-data:/var/lib/mysql" \
  --name mysql-persistente mysql:8.0

# Los datos se guardan en ./mysql-data y persisten aunque elimines el contenedor
```

### Ejemplo 3: Aplicación de Desarrollo

Desarrollo con Python y volúmenes:

```bash
# Crear directorio del proyecto
mkdir -p ./mi-app

# Crear aplicación Python simple
cat > ./mi-app/app.py << 'EOF'
from flask import Flask
app = Flask(__name__)

@app.route('/')
def hello():
    return '<h1>¡Hola desde Flask con volúmenes!</h1><p>Los cambios se reflejan inmediatamente</p>'

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
EOF

# Crear requirements.txt
echo "flask" > ./mi-app/requirements.txt

# Ejecutar con Python y volumen
docker run -d -p 5000:5000 \
  -v "$(pwd)/mi-app:/app" \
  -w /app \
  --name flask-dev python:3.11 \
  sh -c "pip install -r requirements.txt && python app.py"
```

### Ejemplo 4: Múltiples Volúmenes

Contenedor con múltiples directorios compartidos:

```bash
# Crear estructura de directorios
mkdir -p ./datos ./logs ./config

# Crear archivo de configuración
echo "debug=true" > ./config/app.conf

# Ejecutar con múltiples volúmenes
docker run -d \
  -v "$(pwd)/datos:/app/data" \
  -v "$(pwd)/logs:/app/logs" \
  -v "$(pwd)/config:/app/config" \
  --name multi-volumenes ubuntu:latest \
  sleep infinity

# Verificar montajes
docker exec multi-volumenes df -h
```

## 🛠️ Comandos Útiles para Volúmenes

### Gestión de volúmenes nombrados

```bash
# Crear volumen
docker volume create mi-volumen

# Listar volúmenes
docker volume ls

# Inspeccionar volumen
docker volume inspect mi-volumen

# Eliminar volumen
docker volume rm mi-volumen

# Eliminar volúmenes no utilizados
docker volume prune
```

### Inspeccionar montajes de contenedor

```bash
# Ver información detallada del contenedor
docker inspect nombre-contenedor

# Ver solo los montajes
docker inspect --format='{{range .Mounts}}{{.Source}}:{{.Destination}} {{end}}' nombre-contenedor
```

## 🔍 Casos de Uso Comunes

### 1. Desarrollo Web
```bash
docker run -d -p 3000:3000 \
  -v "$(pwd):/app" \
  -w /app \
  node:18 npm start
```

### 2. Análisis de Datos
```bash
docker run -p 8888:8888 \
  -v "$(pwd)/notebooks:/home/jovyan/work" \
  jupyter/datascience-notebook
```

### 3. Base de Datos de Desarrollo
```bash
docker run -d \
  -p 5432:5432 \
  -e POSTGRES_PASSWORD=dev123 \
  -v "$(pwd)/postgres-data:/var/lib/postgresql/data" \
  postgres:15
```

### 4. Backup y Restauración
```bash
# Hacer backup
docker run --rm \
  -v mi-volumen:/data \
  -v "$(pwd):/backup" \
  ubuntu tar czf /backup/backup.tar.gz -C /data .

# Restaurar backup
docker run --rm \
  -v mi-volumen:/data \
  -v "$(pwd):/backup" \
  ubuntu tar xzf /backup/backup.tar.gz -C /data
```

## 📝 Consideraciones Importantes

### Permisos de Archivos
```bash
# En Linux/Mac, asegurar permisos correctos
chown -R $(id -u):$(id -g) ./directorio

# En Windows con WSL2, los permisos se manejan automáticamente
```

### Performance
- Los bind mounts pueden ser lentos en Windows/Mac
- Los volúmenes nombrados tienen mejor performance
- Evita montar directorios grandes innecesariamente

### Seguridad
```bash
# Montar como solo lectura
docker run -v "$(pwd)/config:/app/config:ro" imagen

# Evitar montar directorios sensibles del sistema
# ❌ NO hacer: -v /:/host
```

## 🚀 Ejemplos Avanzados

### Docker Compose con Volúmenes
```yaml
# docker-compose.yml
version: '3.8'
services:
  web:
    image: nginx:alpine
    ports:
      - "8080:80"
    volumes:
      - ./html:/usr/share/nginx/html
      - ./nginx.conf:/etc/nginx/nginx.conf:ro
    
  db:
    image: postgres:15
    environment:
      POSTGRES_PASSWORD: secreto
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./init.sql:/docker-entrypoint-initdb.d/init.sql

volumes:
  postgres_data:
```

### Volúmenes Temporales
```bash
# Crear volumen temporal para procesamiento
docker run --rm \
  -v $(mktemp -d):/tmp/work \
  ubuntu:latest \
  bash -c "echo 'Procesando...' > /tmp/work/resultado.txt && cat /tmp/work/resultado.txt"
```

## 🔧 Debugging y Troubleshooting

### Verificar montajes
```bash
# Ver qué está montado en el contenedor
docker exec contenedor mount | grep "/ruta/montaje"

# Verificar permisos
docker exec contenedor ls -la /ruta/montaje
```

### Problemas comunes
1. **Ruta no existe**: Crear el directorio antes de montar
2. **Permisos**: Verificar que el usuario del contenedor tenga acceso
3. **Rutas absolutas**: Usar rutas absolutas o `$(pwd)`
4. **Espacios en rutas**: Usar comillas

## 📖 Documentación de Referencia

### Sintaxis de la bandera -v
```
-v [HOST_PATH]:[CONTAINER_PATH]:[OPTIONS]

Opciones:
- ro: Solo lectura
- rw: Lectura y escritura (por defecto)
- z: Etiquetado SELinux compartido
- Z: Etiquetado SELinux privado
```

### Sintaxis del parámetro --mount
```
--mount type=TYPE,source=SOURCE,target=TARGET[,OPTIONS]

Tipos:
- bind: Montaje directo de directorio/archivo
- volume: Volumen nombrado gestionado por Docker
- tmpfs: Sistema de archivos temporal en memoria
```

## 🎯 Mejores Prácticas

1. **Usa volúmenes nombrados** para datos que necesitan persistir
2. **Usa bind mounts** para desarrollo y archivos de configuración
3. **Organiza tus volúmenes** en una estructura clara
4. **Documenta** qué directorios necesitan ser montados
5. **Haz backup** regularmente de volúmenes importantes
6. **Limpia volúmenes** no utilizados periódicamente

Los volúmenes son una herramienta fundamental para trabajar eficientemente con Docker. ¡Experimenta con estos ejemplos y adapta las técnicas a tus proyectos! 🐳
