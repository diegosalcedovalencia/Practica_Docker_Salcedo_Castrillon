# Ejemplo 1: Servidor Web con Archivos Locales

Este ejemplo demuestra cómo usar volúmenes para servir contenido web estático desde el host.

## 📁 Estructura del Ejemplo

```
ejemplo1-web-server/
├── web-content/
│   ├── index.html
│   ├── styles.css
│   ├── script.js
│   └── images/
└── docker-commands.sh
```

## 🔧 Paso a Paso

### 1. Crear directorio para contenido web

```bash
mkdir -p web-content/images
cd web-content
```

### 2. Crear archivo HTML

```html
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Servidor Web con Volúmenes Docker</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <header>
        <h1>🐳 Servidor Web con Volúmenes Docker</h1>
        <p>Este contenido se sirve desde archivos locales usando volúmenes</p>
    </header>
    
    <main>
        <section class="demo">
            <h2>Demostración de Volúmenes</h2>
            <div class="card">
                <h3>✨ Ventajas</h3>
                <ul>
                    <li>Edición en tiempo real</li>
                    <li>Persistencia de datos</li>
                    <li>Fácil desarrollo</li>
                    <li>Backup automático</li>
                </ul>
            </div>
            
            <div class="card">
                <h3>🔄 Funcionamiento</h3>
                <p>Los archivos en <code>./web-content/</code> se mapean a <code>/usr/share/nginx/html/</code> dentro del contenedor.</p>
                <p>Cualquier cambio aquí se refleja inmediatamente en el navegador.</p>
            </div>
            
            <div class="card">
                <h3>⚡ Prueba en Vivo</h3>
                <p id="timestamp">Cargado: </p>
                <button onclick="actualizarHora()">Actualizar Hora</button>
            </div>
        </section>
        
        <section class="info">
            <h2>Información del Contenedor</h2>
            <div class="info-grid">
                <div>
                    <strong>Host Path:</strong>
                    <code>./web-content</code>
                </div>
                <div>
                    <strong>Container Path:</strong>
                    <code>/usr/share/nginx/html</code>
                </div>
                <div>
                    <strong>Comando Docker:</strong>
                    <code>docker run -v "$(pwd)/web-content:/usr/share/nginx/html" nginx:alpine</code>
                </div>
            </div>
        </section>
    </main>
    
    <footer>
        <p>💡 Edita este archivo HTML y recarga la página para ver los cambios</p>
    </footer>
    
    <script src="script.js"></script>
</body>
</html>
```

### 3. Crear estilos CSS

```css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    line-height: 1.6;
    color: #333;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
}

header {
    background: rgba(255, 255, 255, 0.95);
    text-align: center;
    padding: 2rem;
    margin: 2rem;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

header h1 {
    color: #667eea;
    margin-bottom: 0.5rem;
    font-size: 2.5rem;
}

header p {
    color: #666;
    font-size: 1.1rem;
}

main {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 2rem;
}

.demo {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 2rem;
    margin-bottom: 3rem;
}

.demo h2 {
    grid-column: 1 / -1;
    text-align: center;
    color: white;
    font-size: 2rem;
    margin-bottom: 1rem;
}

.card {
    background: rgba(255, 255, 255, 0.95);
    padding: 2rem;
    border-radius: 15px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    transition: transform 0.3s ease;
}

.card:hover {
    transform: translateY(-5px);
}

.card h3 {
    color: #667eea;
    margin-bottom: 1rem;
    font-size: 1.3rem;
}

.card ul {
    list-style: none;
    padding-left: 0;
}

.card li {
    padding: 0.3rem 0;
    position: relative;
    padding-left: 1.5rem;
}

.card li::before {
    content: "✓";
    position: absolute;
    left: 0;
    color: #667eea;
    font-weight: bold;
}

code {
    background: #f4f4f4;
    padding: 0.2rem 0.5rem;
    border-radius: 3px;
    font-family: 'Courier New', monospace;
    color: #e91e63;
}

button {
    background: #667eea;
    color: white;
    border: none;
    padding: 0.8rem 1.5rem;
    border-radius: 5px;
    cursor: pointer;
    font-size: 1rem;
    transition: background 0.3s ease;
    margin-top: 1rem;
}

button:hover {
    background: #5a67d8;
}

.info {
    background: rgba(255, 255, 255, 0.95);
    padding: 2rem;
    border-radius: 15px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    margin-bottom: 2rem;
}

.info h2 {
    color: #667eea;
    margin-bottom: 1.5rem;
    text-align: center;
}

.info-grid {
    display: grid;
    gap: 1rem;
}

.info-grid > div {
    padding: 1rem;
    background: #f8f9fa;
    border-radius: 8px;
    border-left: 4px solid #667eea;
}

.info-grid strong {
    color: #333;
    display: block;
    margin-bottom: 0.5rem;
}

footer {
    text-align: center;
    color: white;
    padding: 2rem;
    background: rgba(0,0,0,0.2);
    margin: 2rem;
    border-radius: 15px;
    font-size: 1.1rem;
}

@media (max-width: 768px) {
    header h1 {
        font-size: 2rem;
    }
    
    .demo {
        grid-template-columns: 1fr;
    }
    
    main {
        padding: 0 1rem;
    }
}
```

### 4. Crear JavaScript

```javascript
function actualizarHora() {
    const timestamp = document.getElementById('timestamp');
    const ahora = new Date();
    timestamp.textContent = `Actualizado: ${ahora.toLocaleString('es-ES')}`;
}

// Cargar hora inicial
document.addEventListener('DOMContentLoaded', function() {
    actualizarHora();
    
    // Auto-actualizar cada 30 segundos
    setInterval(actualizarHora, 30000);
    
    // Mostrar información del navegador
    console.log('🐳 Docker Volume Demo');
    console.log('Navegador:', navigator.userAgent);
    console.log('Resolución:', window.screen.width + 'x' + window.screen.height);
    console.log('Hora actual:', new Date().toISOString());
});

// Animaciones adicionales
window.addEventListener('load', function() {
    const cards = document.querySelectorAll('.card');
    cards.forEach((card, index) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(30px)';
        
        setTimeout(() => {
            card.style.transition = 'all 0.6s ease';
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, index * 200);
    });
});
```

### 5. Crear script de comandos Docker

```bash
#!/bin/bash

# Ejemplo 1: Servidor Web con Volúmenes Docker
echo "🐳 Configurando servidor web con volúmenes..."

# Crear directorio si no existe
mkdir -p web-content

# Verificar si los archivos existen
if [ ! -f "web-content/index.html" ]; then
    echo "⚠️  Los archivos web no existen. Créalos primero."
    exit 1
fi

# Detener contenedor anterior si existe
echo "🛑 Deteniendo contenedor anterior..."
docker stop nginx-volumes 2>/dev/null || true
docker rm nginx-volumes 2>/dev/null || true

# Ejecutar nuevo contenedor con volumen
echo "🚀 Iniciando servidor web con volumen..."
docker run -d \
    -p 8080:80 \
    -v "$(pwd)/web-content:/usr/share/nginx/html:ro" \
    --name nginx-volumes \
    nginx:alpine

# Verificar que esté ejecutándose
if [ $? -eq 0 ]; then
    echo "✅ Servidor iniciado correctamente"
    echo "🌐 Accede a: http://localhost:8080"
    echo ""
    echo "📁 Archivos locales en: $(pwd)/web-content"
    echo "📦 Archivos del contenedor en: /usr/share/nginx/html"
    echo ""
    echo "💡 Edita los archivos HTML/CSS/JS y recarga el navegador para ver cambios"
    echo ""
    echo "🔧 Comandos útiles:"
    echo "   docker logs nginx-volumes    # Ver logs"
    echo "   docker exec -it nginx-volumes sh  # Acceder al contenedor"
    echo "   docker stop nginx-volumes    # Detener"
else
    echo "❌ Error al iniciar el contenedor"
    exit 1
fi
```

## 🚀 Cómo Ejecutar

### En Windows (PowerShell)
```powershell
# Crear directorio
mkdir web-content
cd web-content

# Crear archivos (copiar el contenido de arriba)
# Luego ejecutar:
docker run -d -p 8080:80 -v "${PWD}:/usr/share/nginx/html:ro" --name nginx-volumes nginx:alpine
```

### En Linux/Mac
```bash
# Hacer ejecutable el script
chmod +x docker-commands.sh

# Ejecutar
./docker-commands.sh
```

## ✨ Funcionalidades

1. **Edición en vivo**: Modifica HTML, CSS o JS y recarga para ver cambios
2. **Persistencia**: Los archivos permanecen en tu sistema local
3. **Solo lectura**: El volumen está montado como read-only para seguridad
4. **Responsive**: Funciona en dispositivos móviles

## 🔧 Comandos de Gestión

```bash
# Ver logs del contenedor
docker logs nginx-volumes

# Entrar al contenedor
docker exec -it nginx-volumes sh

# Ver archivos del contenedor
docker exec nginx-volumes ls -la /usr/share/nginx/html

# Detener y limpiar
docker stop nginx-volumes
docker rm nginx-volumes
```

## 💡 Casos de Uso

- Desarrollo web local
- Prototipado rápido
- Pruebas de contenido estático
- Documentación de proyectos
- Demos y presentaciones

¡Experimenta editando los archivos y viendo los cambios en tiempo real! 🚀
