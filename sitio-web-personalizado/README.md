# Sitio Web Personalizado - Docker

Este proyecto demuestra cómo crear una imagen Docker personalizada con un sitio web estático usando Nginx.

## 🚀 Características

- Sitio web responsive con HTML, CSS y JavaScript
- Servidor web Nginx optimizado
- Configuración de seguridad básica
- Información del contenedor en tiempo real
- Diseño moderno y animaciones

## 📦 Estructura del Proyecto

```
sitio-web-personalizado/
├── Dockerfile          # Configuración de la imagen Docker
├── index.html          # Página principal
├── styles.css          # Estilos CSS
├── script.js           # JavaScript interactivo
└── README.md           # Este archivo
```

## 🛠️ Construcción y Ejecución

### Prerequisitos
- Docker Desktop instalado y ejecutándose
- Cuenta en Docker Hub (opcional, para subir la imagen)

### 1. Construir la imagen

```bash
docker build -t sitio-web-personalizado:1.0 .
```

### 2. Ejecutar el contenedor

```bash
docker run -d -p 8080:80 --name mi-sitio-web sitio-web-personalizado:1.0
```

### 3. Acceder al sitio web

Abre tu navegador y ve a: http://localhost:8080

### 4. Detener y eliminar el contenedor

```bash
docker stop mi-sitio-web
docker rm mi-sitio-web
```

## 🐳 Subir a Docker Hub

### 1. Tagear la imagen

```bash
docker tag sitio-web-personalizado:1.0 tu-usuario/sitio-web-personalizado:1.0
```

### 2. Iniciar sesión en Docker Hub

```bash
docker login
```

### 3. Subir la imagen

```bash
docker push tu-usuario/sitio-web-personalizado:1.0
```

## 🔧 Personalización

Para personalizar el sitio web:

1. Modifica `index.html`, `styles.css` y `script.js`
2. Reconstruye la imagen
3. Ejecuta el nuevo contenedor

## 📋 Comandos Útiles

```bash
# Ver imágenes locales
docker images

# Ver contenedores en ejecución
docker ps

# Ver logs del contenedor
docker logs mi-sitio-web

# Ejecutar bash dentro del contenedor
docker exec -it mi-sitio-web sh

# Eliminar imagen
docker rmi sitio-web-personalizado:1.0
```

## 🎨 Características del Sitio Web

- **Diseño Responsive**: Se adapta a diferentes tamaños de pantalla
- **Navegación Suave**: Scroll animado entre secciones
- **Información Docker**: Muestra información del contenedor
- **Animaciones**: Efectos visuales atractivos
- **Optimización**: Caché y compresión configurados

## 🔒 Seguridad

El Dockerfile incluye configuraciones de seguridad básicas:
- Headers de seguridad HTTP
- Configuración optimizada de Nginx
- Usuario no privilegiado (heredado de nginx:alpine)

## 📄 Licencia

Este proyecto es para fines educativos y de práctica con Docker.
