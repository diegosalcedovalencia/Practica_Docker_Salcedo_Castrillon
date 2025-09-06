# Ejercicios y Desafíos - Práctica Docker IA

## 🐳 🆕 NUEVA SECCIÓN: Docker Compose

### 🏆 Ejercicios Docker Compose (RECOMENDADOS - Próximo Nivel)

**🔴 IMPORTANTE**: Estos ejercicios son **altamente recomendados** después de completar Docker básico.

#### Ejercicio 5: Orquestación Básica (nginx + redis)
**Objetivo**: Dominar fundamentos de Docker Compose con servicios múltiples.

**Ubicación**: `docker_compose/basico/`

**Pasos**:
1. Configurar vim para YAML
2. Crear docker-compose.yml con nginx y redis
3. Mapear puertos correctamente (9090:80)
4. Ejecutar y verificar servicios
5. Escalar servicio database a 4 instancias
6. Gestionar logs y troubleshooting

**Criterios de evaluación**:
- [ ] docker-compose.yml sin errores de sintaxis
- [ ] Nginx accesible en puerto 9090
- [ ] Redis funcionando correctamente
- [ ] Escalado exitoso de servicios
- [ ] Documentación de comandos utilizados

**Tiempo estimado**: 30 minutos

---

#### Ejercicio 6: Aplicación Web Completa (Flask + MySQL)
**Objetivo**: Implementar stack completo con API REST y base de datos.

**Ubicación**: `docker_compose/flask_mysql/`

**Pasos**:
1. Crear Dockerfile personalizado para Flask
2. Configurar conexión Flask-MySQL
3. Implementar inicialización automática de BD
4. Configurar volúmenes para persistencia
5. Probar API REST y conexión a BD
6. Acceso directo a MySQL con cliente

**Archivos incluidos**:
- `app/Dockerfile` - Imagen Flask personalizada
- `app/app.py` - API REST con conexión MySQL  
- `app/requirements.txt` - Dependencias Python
- `db/init.sql` - Script de inicialización BD
- `docker-compose.yml` - Orquestación completa

**Criterios de evaluación**:
- [ ] API Flask funcionando en puerto 5000
- [ ] JSON con datos correcto: `{"favorite_colors": [{"Lancelot": "blue"}, {"Galahad": "yellow"}]}`
- [ ] Base de datos MySQL inicializada correctamente
- [ ] Conexión directa a MySQL funcional (puerto 32000)
- [ ] Volúmenes configurados apropiadamente
- [ ] Enlaces entre servicios operativos

**Tiempo estimado**: 60 minutos

---

#### Ejercicio 7: Servidor de Archivos (FTP)
**Objetivo**: Configurar servicio de red complejo con volúmenes compartidos.

**Ubicación**: `docker_compose/ftp_server/`

**Pasos**:
1. Configurar servidor FTP con fauria/vsftpd
2. Mapear puertos FTP (21) y rango pasivo
3. Configurar volúmenes compartidos
4. Crear usuarios y contraseñas FTP
5. Probar conectividad desde cliente FTP
6. Demostrar subida/descarga de archivos

**Configuraciones disponibles**:
- `docker-compose.yml` - Imagen fauria/vsftpd (recomendada)
- `docker-compose-panubo.yml` - Imagen alternativa panubo/vsftpd

**Criterios de evaluación**:
- [ ] Servidor FTP accesible en puerto 21
- [ ] Autenticación FTP funcional (ftpuser/ftppass)
- [ ] Volúmenes compartidos operativos
- [ ] Subida/descarga de archivos exitosa
- [ ] Conectividad desde cliente Windows/Linux
- [ ] Manejo de puertos pasivos correcto

**Tiempo estimado**: 45 minutos

---

### 📈 Evaluación Docker Compose

**Puntuación por ejercicio**:
- Ejercicio 5 (Básico): 1.5 puntos
- Ejercicio 6 (Intermedio): 2.0 puntos  
- Ejercicio 7 (Avanzado): 1.5 puntos
- **Total Docker Compose**: 5.0 puntos

**Criterios generales** (todos los ejercicios):
- **Funcionamiento** (40%): Servicios operativos sin errores
- **Configuración** (25%): docker-compose.yml sin errores
- **Conectividad** (20%): Comunicación entre servicios
- **Documentación** (15%): Proceso documentado claramente

**Bonificaciones disponibles**:
- 🔥 **Completar los 3 ejercicios**: +0.5 puntos extra
- 📄 **Documentación excepcional**: +0.3 puntos extra
- ⚙️ **Configuraciones personalizadas**: +0.2 puntos extra

### 🛠️ Scripts de Verificación

En `docker_compose/` encontrarás:
- **`verificar_docker_compose.sh`** - Verifica estructura y sintaxis
- **`test_ejercicios.sh`** - Tests funcionales automatizados

### 📚 Recursos Adicionales
- **Guía Maestra**: `docker_compose/README.md`
- **Documentación Oficial**: https://docs.docker.com/compose/
- **Tutorial Flask+MySQL**: https://github.com/stavshamir/docker-tutorial

---

## 📋 Ejercicios Obligatorios (Docker Básico)

### Ejercicio 1: Imagen Propia + Docker Hub
**Objetivo**: Construir una imagen propia de Docker con un sitio web personalizado y subirlo a Docker Hub.

**Pasos**:
1. Crear un sitio web con múltiples páginas HTML
2. Incluir CSS y JavaScript personalizados
3. Crear Dockerfile optimizado
4. Subir a tu repositorio de Docker Hub
5. Documentar el proceso

**Criterios de evaluación**:
- [ ] Sitio web funcional con diseño personalizado
- [ ] Imagen subida correctamente a Docker Hub
- [ ] Documentación clara del proceso
- [ ] Contenedor funciona en diferentes máquinas

---

### Ejercicio 2: Contenedor para Data Science e IA
**Objetivo**: Generar y probar un contenedor Docker con Jupyter Notebooks y librerías de Data Science e IA.

**Librerías requeridas**:
- Jupyter Notebook
- TensorFlow
- Scikit-learn
- Pandas
- Numpy
- Matplotlib
- Seaborn

**Pasos**:
1. Crear Dockerfile basado en Python 3.8+
2. Instalar todas las librerías necesarias
3. Configurar Jupyter Notebook
4. Crear notebook de ejemplo con análisis de datos
5. Probar el contenedor

**Archivo Dockerfile ejemplo**:
```dockerfile
FROM python:3.8

WORKDIR /app

# Instalar librerías de sistema necesarias
RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Instalar librerías de Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Configurar Jupyter
RUN jupyter notebook --generate-config
RUN echo "c.NotebookApp.token = ''" >> ~/.jupyter/jupyter_notebook_config.py
RUN echo "c.NotebookApp.password = ''" >> ~/.jupyter/jupyter_notebook_config.py

EXPOSE 8888

CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
```

**Requirements.txt**:
```
jupyter==1.0.0
tensorflow==2.12.0
scikit-learn==1.3.0
pandas==2.0.3
numpy==1.24.3
matplotlib==3.7.1
seaborn==0.12.2
plotly==5.15.0
```

---

### Ejercicio 3: Volúmenes Docker
**Objetivo**: Implementar un ejemplo completo usando volúmenes Docker para compartir directorios.

**Pasos**:
1. Crear aplicación web que permita subir archivos
2. Usar volúmenes para persistir datos
3. Demostrar que los datos persisten al recrear el contenedor
4. Implementar backup automático

**Comandos de ejemplo**:
```bash
# Crear volumen named
docker volume create mi_volumen

# Ejecutar contenedor con volumen
docker run -d --name webapp -p 8080:80 -v mi_volumen:/var/www/html mi_imagen

# Listar volúmenes
docker volume ls

# Inspeccionar volumen
docker volume inspect mi_volumen
```

---

### Ejercicio 4: Contenedor TensorFlow + Scikit-learn
**Objetivo**: Clonar y experimentar con contenedor que incluye TensorFlow y scikit-learn.

**Repositorio base**: https://github.com/asashiho/ml-jupyter-python3

**Modificaciones requeridas**:
1. Actualizar versiones de librerías
2. Corregir problemas conocidos (libav-tools, sklearn vs scikit-learn)
3. Agregar ejemplos propios de ML
4. Documentar el proceso

**Notas importantes**:
- Si aparece error con 'libav-tools', comentar la línea en Dockerfile
- Cambiar 'sklearn' por 'scikit-learn' en instalación de librerías

---

## 🚀 Desafíos Avanzados (Puntos Extra)

### Desafío 1: CUDA + Python + Docker (1.0 punto extra)
**Objetivo**: Demostrar funcionamiento de contenedor Docker con aceleración por GPUs.

**Requisitos**:
- Máquina con GPU CUDA disponible
- NVIDIA Docker instalado
- Contenedor funcional con CUDA

**Referencias**:
- https://developer.nvidia.com/how-to-cuda-python
- Anaconda Python distribution
- `conda install numba cudatoolkit pyculib`

**Validación**:
- Demostrar código Python corriendo en GPU
- Comparar rendimiento CPU vs GPU
- Documentar proceso de instalación

---

### Desafío 2: Docker en LXD (0.5 puntos extra)
**Objetivo**: Configurar contenedor Docker dentro de LXD.

**Conceptos**:
- LXD = contenedores de sistema (distribución Linux completa)
- Docker = contenedores de aplicación (proceso único)
- Demostrar uso híbrido

**Referencias**:
- https://stgraber.org/2016/04/13/lxd-2-0-docker-in-lxd-712/

**Pasos**:
1. Instalar y configurar LXD
2. Crear contenedor LXD con Ubuntu
3. Instalar Docker dentro del contenedor LXD
4. Ejecutar aplicación web en Docker dentro de LXD

---

### Desafío 3: Docker + Flask (0.5 puntos extra)
**Objetivo**: Implementar aplicación web Flask en Docker.

**Repositorio base**: https://github.com/omondragon/docker-flask-example

**Tareas**:
1. Clonar repositorio
2. Entender estructura de la aplicación
3. Construir imagen Docker
4. Ejecutar aplicación (puerto 5000)
5. Personalizar aplicación con funcionalidades propias

**Referencias Flask**:
- https://flask.palletsprojects.com/en/1.1.x/

---

## 📝 Entregables

Para cada ejercicio, debes entregar:

### Documentación requerida:
1. **README.md** con instrucciones paso a paso
2. **Dockerfile(s)** comentados
3. **Screenshots** de funcionamiento
4. **Comandos utilizados** con explicaciones
5. **Problemas encontrados** y sus soluciones

### Estructura de entrega:
```
Ejercicio_X/
├── README.md
├── Dockerfile
├── src/
│   └── [código fuente]
├── docs/
│   └── screenshots/
├── docker-compose.yml (si aplica)
└── requirements.txt (si aplica)
```

### Criterios de evaluación:
- **Funcionamiento** (40%): El contenedor funciona correctamente
- **Documentación** (30%): Clara, completa y bien estructurada
- **Buenas prácticas** (20%): Dockerfile optimizado, seguridad
- **Creatividad** (10%): Funcionalidades adicionales, diseño

---

## 🛠️ Herramientas Adicionales Recomendadas

### Docker Compose
Para ejercicios con múltiples contenedores:
```yaml
version: '3.8'
services:
  web:
    build: .
    ports:
      - "8080:80"
    volumes:
      - ./src:/var/www/html
  db:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: password
```

### Optimización de Imágenes
```dockerfile
# Usar imágenes base ligeras
FROM python:3.8-slim

# Multi-stage builds
FROM node:16 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production

FROM node:16-alpine
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY . .
CMD ["node", "server.js"]
```

### Comandos Útiles
```bash
# Limpiar sistema
docker system prune -a

# Ver tamaño de imágenes
docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}"

# Monitorear contenedores
docker stats

# Exportar/Importar imágenes
docker save -o imagen.tar mi_imagen:tag
docker load -i imagen.tar
```

---

## 🎯 Consejos para el Éxito

1. **Planifica antes de codificar**: Diseña la arquitectura del contenedor
2. **Usa .dockerignore**: Excluye archivos innecesarios
3. **Optimiza capas**: Combina comandos RUN cuando sea posible
4. **Documenta todo**: Cada decisión técnica debe estar justificada
5. **Prueba en diferentes entornos**: No solo en tu máquina local
6. **Implementa salud checks**: Para contenedores de producción
7. **Considera la seguridad**: No uses usuario root innecesariamente

**¡Éxito en tus ejercicios!** 🚀
