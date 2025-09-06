# 🐳 Proyecto Docker para Desarrollo e Inteligencia Artificial

[![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/)
[![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org/)
[![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)](https://jupyter.org/)
[![TensorFlow](https://img.shields.io/badge/TensorFlow-FF6F00?style=for-the-badge&logo=tensorflow&logoColor=white)](https://tensorflow.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)](https://postgresql.org/)

Proyecto educativo completo que demuestra el uso práctico de Docker para:
- 🎯 **Desarrollo de Aplicaciones Web**
- 🧠 **Inteligencia Artificial y Data Science**
- 💾 **Gestión de Volúmenes y Persistencia de Datos**
- 🗄️ **Integración con Bases de Datos**
- 🚀 **Automatización con Docker Compose**
- 🌐 **Despliegue en Contenedores**

## ✅ Estado del Proyecto

**🎉 PROYECTO 100% COMPLETADO** - Todos los ejercicios funcionando correctamente

| Componente | Estado | Puerto | Descripción |
|------------|--------|--------|-------------|
| 🌐 Sitio Web Principal | ✅ | 8080 | Nginx con volúmenes |
| 🌍 Hello World Personalizable | ✅ | 8091 | Demo sincronización |
| 🗄️ PostgreSQL | ✅ | 5432 | Base de datos persistente |
| 🛠️ Adminer | ✅ | 8081 | Administrador BD |
| 📊 Jupyter Data Science | ✅ | 8888 | Análisis de datos |
| 🤖 TensorFlow ML | ✅ | 8889 | Machine Learning |
| 📦 DockerHub | ✅ | - | Imagen pública subida |

Consulta [PROYECTO_COMPLETADO.md](PROYECTO_COMPLETADO.md) para ver el estado detallado.

## 🚀 Inicio Rápido

### Opción 1: Inicio Automático
```powershell
# Ejecutar todos los contenedores de una vez
cd volumenes-ejemplo
.\start-project.ps1
```

### Opción 2: Manual
```bash
# Servidor web principal
docker run -d -p 8080:80 -v "${PWD}/sitio-web:/usr/share/nginx/html" --name mi-sitio-web nginx:alpine

# Hello World personalizable
docker run -d -p 8091:80 -v "${PWD}/hello-world-content:/usr/share/nginx/html" --name hello-world-volumes nginx:alpine

# PostgreSQL con volúmenes
docker run -d -p 5432:5432 -e POSTGRES_USER=admin -e POSTGRES_PASSWORD=secreto123 -e POSTGRES_DB=tienda_db -v postgres-data:/var/lib/postgresql/data --name postgres-volumes postgres:15

# Jupyter Data Science
docker run -d -p 8888:8888 -v "${PWD}/notebooks:/home/jovyan/work" jupyter/datascience-notebook
```

Consulta [INICIO_RAPIDO.md](INICIO_RAPIDO.md) para más detalles.

## 📁 Estructura del Proyecto

```
🐳 Practica_Docker_IA/
├── 📂 volumenes-ejemplo/          # ⭐ Ejemplos de volúmenes Docker
│   ├── 🌐 web-content/           # Contenido web sincronizable
│   ├── 🌍 hello-world-content/   # Demo Hello World editable
│   ├── 📄 start-project.ps1      # Script de inicio automático
│   └── 📄 README.md              # Documentación de volúmenes
├── 📂 data-science-container/     # 📊 Contenedor para Data Science
│   ├── 📄 Dockerfile             # Imagen personalizada Python DS
│   ├── 📄 requirements.txt       # Dependencias Python
│   └── 📂 notebooks/             # Jupyter Notebooks
├── 📂 sitio-web-personalizado/    # 🌐 Sitio web personalizado
│   ├── 📄 Dockerfile             # Imagen web personalizada
│   ├── 🎨 index.html             # Página principal
│   └── 📦 README.md              # Documentación del sitio
├── 📂 docker_compose/             # 🐙 Ejemplos con Docker Compose
│   ├── 📂 basico/                # Compose básico
│   ├── 📂 flask_mysql/           # Flask + MySQL
│   └── 📂 ftp_server/            # Servidor FTP
├── 📂 tensorflow-ml-data/         # 🤖 Datos de Machine Learning
├── 📂 jupyter-datascience/        # 📈 Notebooks de Data Science
├── 📂 documentacion/              # 📚 Guías y documentación
├── 📂 ejercicios/                 # 🎯 Ejercicios prácticos
└── 📄 .gitignore                  # Archivos ignorados por Git
```

## 🌐 URLs de Acceso

### Local (localhost)
- **Sitio Principal**: http://localhost:8080
- **Hello World Demo**: http://localhost:8091
- **Jupyter Data Science**: http://localhost:8888
- **TensorFlow ML**: http://localhost:8889
- **Adminer (BD)**: http://localhost:8081
- **PostgreSQL**: localhost:5432

### Red Local (192.168.x.x)
Todas las URLs también están accesibles desde la red local reemplazando `localhost` por tu IP.

## 🛠️ Tecnologías Utilizadas

| Tecnología | Versión | Propósito |
|------------|---------|----------|
| 🐳 Docker | Latest | Contenedorización |
| 🌐 Nginx | Alpine | Servidor web |
| 🗄️ PostgreSQL | 15 | Base de datos |
| 🛠️ Adminer | Latest | Admin BD |
| 🐍 Python | 3.11+ | Data Science/ML |
| 📊 Jupyter | Latest | Notebooks interactivos |
| 🤖 TensorFlow | 2.x | Machine Learning |
| 📈 Pandas | Latest | Análisis de datos |
| 🔢 NumPy | Latest | Computación numérica |
| 🎨 Matplotlib | Latest | Visualización |

## 📚 Documentación Completa

- 📖 [Guía de Instalación de Docker](documentacion/Guia_Instalacion_Docker.md)
- 🎯 [Ejercicios Completos](ejercicios/Ejercicios_Completos.md)
- ✅ [Verificación del Proyecto](VERIFICACION_PROYECTO.md)
- 🚀 [Guía de Inicio Rápido](INICIO_RAPIDO.md)
- 🏁 [Estado de Completado](PROYECTO_COMPLETADO.md)

## 🎯 Características Principales

### ✨ Sincronización de Volúmenes
- **Tiempo real**: Los cambios se reflejan instantáneamente
- **Bidireccional**: Host ↔ Contenedor
- **Persistencia**: Los datos sobreviven a reinicios
- **Demostración visual**: Hello World personalizable

### 🧠 Inteligencia Artificial
- **Jupyter Notebooks** listos para usar
- **TensorFlow** preconfigurado
- **Bibliotecas de Data Science** incluidas
- **Ejemplos prácticos** de ML

### 🗄️ Base de Datos
- **PostgreSQL** con persistencia
- **Adminer** para administración web
- **Datos de prueba** incluidos
- **Backups automáticos**

### 🚀 Despliegue
- **DockerHub** con imagen pública
- **Scripts de automatización**
- **Configuración de red** para acceso remoto
- **Monitoreo** de contenedores

## 📋 Comandos Útiles

```powershell
# Ver todos los contenedores
docker ps -a

# Ver volúmenes
docker volume ls

# Verificar conectividad web
Invoke-WebRequest -Uri http://localhost:8080

# Logs de un contenedor
docker logs [nombre-contenedor]

# Acceder a un contenedor
docker exec -it [nombre-contenedor] /bin/bash

# Detener todos los contenedores
docker stop $(docker ps -q)

# Limpiar recursos no utilizados
docker system prune -f
```

## 🤝 Contribuciones

Este es un proyecto educativo. Si encuentras mejoras o tienes sugerencias:
1. 🍴 Fork del repositorio
2. 🌟 Crea tu rama de feature
3. 📝 Commit tus cambios
4. 🚀 Push a la rama
5. 🔄 Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Consulta el archivo LICENSE para más detalles.

---

⭐ **¿Te resultó útil este proyecto? ¡Dale una estrella en GitHub!** ⭐
