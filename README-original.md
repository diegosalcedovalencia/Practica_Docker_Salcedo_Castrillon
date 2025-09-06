# Práctica Docker IA - Paso a Paso Completo

## 📋 Objetivo
Comprender la instalación y uso de la plataforma de contenedores Docker mediante ejercicios prácticos.

## 🛠️ Herramientas Necesarias
- **Vagrant** - Para crear máquinas virtuales
- **VirtualBox** - Hipervisor para las máquinas virtuales
- **Docker Community Edition** - Plataforma de contenedores
- **Ubuntu 22.04** - Sistema operativo base

## 📁 Estructura del Proyecto
```
Practica_Docker_IA/
├── README.md                    # Este archivo
├── vagrant/
│   └── Vagrantfile             # Configuración de máquinas virtuales
├── test_docker/
│   ├── Dockerfile              # Docker personalizado 1
│   └── html1/
│       └── index.html          # Página web ejemplo
├── test_docker2/
│   ├── Dockerfile              # Docker con volúmenes
│   └── voldocker/
│       ├── index.html          # Página principal
│       └── pagina1.html        # Página secundaria
├── docker_compose/             # 🆕 NUEVA SECCIÓN
│   ├── README.md              # Guía maestra Docker Compose
│   ├── basico/                # Ejercicio nginx + redis
│   ├── flask_mysql/           # Aplicación Flask + MySQL
│   └── ftp_server/            # Servidor FTP
├── ejercicios/
│   └── [archivos de ejercicios]
└── documentacion/
    └── Guia_Instalacion_Docker.md
```

## 🚀 PASO A PASO COMPLETO

### FASE 1: Preparación del Entorno

#### Paso 1.1: Verificar Requisitos
```bash
# Verificar que tienes Vagrant instalado
vagrant --version

# Verificar que tienes VirtualBox instalado
vboxmanage --version
```

#### Paso 1.2: Configurar Máquinas Virtuales
```bash
# Ir al directorio vagrant
cd vagrant/

# Levantar las máquinas virtuales
vagrant up

# Conectarse al servidor Ubuntu (donde instalaremos Docker)
vagrant ssh servidorUbuntu
```

### FASE 2: Instalación de Docker

#### Paso 2.1: Limpiar instalaciones anteriores
```bash
for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc; do sudo apt-get remove $pkg; done
```

#### Paso 2.2: Configurar repositorio Docker
```bash
# Actualizar sistema e instalar dependencias
sudo apt-get update
sudo apt-get install ca-certificates curl

# Crear directorio para llaves
sudo install -m 0755 -d /etc/apt/keyrings

# Descargar llave GPG de Docker
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Agregar repositorio
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update
```

#### Paso 2.3: Instalar Docker
```bash
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

#### Paso 2.4: Verificar instalación
```bash
# Probar Docker con imagen hello-world
sudo docker run hello-world

# Verificar que el servicio está corriendo
sudo systemctl status docker

# Ver información de Docker
sudo docker info
```

#### Paso 2.5: Configurar usuario (opcional pero recomendado)
```bash
# Agregar usuario al grupo docker
sudo usermod -aG docker $USER

# Salir y volver a conectar para aplicar cambios
exit
vagrant ssh servidorUbuntu

# Ahora puedes usar docker sin sudo
docker --version
```

### FASE 3: Trabajar con Imágenes Existentes

#### Paso 3.1: Buscar imágenes
```bash
# Buscar imágenes de Apache
docker search apache

# Buscar imágenes de Ubuntu
docker search ubuntu
```

#### Paso 3.2: Descargar y usar imagen Apache
```bash
# Descargar imagen de Apache HTTP Server
docker pull httpd

# Ver imágenes descargadas
docker images

# Ejecutar contenedor Apache
docker run -d --name web1 -p 8800:80 httpd

# Verificar que está corriendo
docker ps
```

#### Paso 3.3: Probar el servidor web
```bash
# Desde otra terminal o navegador web, probar:
# http://192.168.100.3:8800
curl http://localhost:8800
```

#### Paso 3.4: Gestionar contenedores
```bash
# Ver todos los contenedores (corriendo y detenidos)
docker container ls -a

# Detener contenedor
docker container stop web1

# Eliminar contenedor
docker container rm web1

# Ver logs de un contenedor
docker logs web1
```

### FASE 4: Crear Imagen Docker Personalizada

#### Paso 4.1: Preparar archivos
```bash
# Crear directorio de trabajo
mkdir ~/test_docker
cd ~/test_docker

# Crear directorio para archivos HTML
mkdir html1

# Crear página web personalizada
cat > html1/index.html << EOF
<h1>Bienvenidos al servidor de prueba</h1>
<p>Esta es una imagen Docker personalizada creada en la práctica.</p>
<p>Servidor funcionando correctamente!</p>
EOF
```

#### Paso 4.2: Crear Dockerfile
```bash
cat > Dockerfile << EOF
FROM ubuntu
RUN apt update
RUN apt install -y apache2
RUN apt install -y apache2-utils
RUN apt clean
COPY html1/ /var/www/html/
EXPOSE 80
CMD ["apache2ctl", "-D", "FOREGROUND"]
EOF
```

#### Paso 4.3: Construir imagen personalizada
```bash
# Construir imagen (reemplaza 'tuusuario' por tu nombre)
docker build -t tuusuario/ubuntuweb .

# Ver la nueva imagen
docker images
```

#### Paso 4.4: Ejecutar imagen personalizada
```bash
# Crear y ejecutar contenedor
docker run --name webprueba -d -p 9000:80 tuusuario/ubuntuweb

# Verificar que está corriendo
docker ps

# Probar en navegador: http://192.168.100.3:9000
```

### FASE 5: Subir Imagen a Docker Hub

#### Paso 5.1: Crear cuenta en Docker Hub
1. Ir a https://hub.docker.com
2. Crear cuenta gratuita
3. Verificar email

#### Paso 5.2: Hacer login desde terminal
```bash
docker login
# Introducir usuario y contraseña de Docker Hub
```

#### Paso 5.3: Etiquetar y subir imagen
```bash
# Crear tag con versión
docker tag tuusuario/ubuntuweb tuusuario/ubuntuweb:v1

# Verificar tags
docker images

# Subir imagen a Docker Hub
docker push tuusuario/ubuntuweb:v1
```

#### Paso 5.4: Probar descarga en otra máquina
```bash
# Conectarse al cliente Ubuntu
exit  # salir de servidorUbuntu
vagrant ssh clienteUbuntu

# Instalar Docker en cliente (repetir pasos de instalación)
# Luego probar descarga automática:
sudo docker run --name webcliente -d -p 9900:80 tuusuario/ubuntuweb:v1

# Verificar: http://192.168.100.2:9900
```

### FASE 6: Trabajar con Volúmenes

#### Paso 6.1: Preparar archivos con volúmenes
```bash
# Crear directorio para volúmenes
mkdir ~/test_docker2
cd ~/test_docker2
mkdir voldocker

# Crear páginas HTML
cat > voldocker/index.html << EOF
<h1>Prueba directorios</h1>
<a href="pagina1.html">Ir a pagina1</a>
<p>Esta página demuestra el uso de volúmenes en Docker</p>
EOF

cat > voldocker/pagina1.html << EOF
<h1>Página 1</h1>
<p>Esta es la página 1 del ejemplo de volúmenes.</p>
<a href="index.html">Volver al inicio</a>
<p>Los archivos se están sirviendo desde un volumen compartido!</p>
EOF
```

#### Paso 6.2: Crear Dockerfile para volúmenes
```bash
cat > Dockerfile << EOF
FROM ubuntu
RUN apt update
RUN apt install -y apache2
RUN apt install -y apache2-utils
RUN apt clean
COPY voldocker/ /var/www/html/
EXPOSE 80
CMD ["apache2ctl", "-D", "FOREGROUND"]
EOF
```

#### Paso 6.3: Construir y probar
```bash
# Construir imagen
docker build -t tuusuario/testdir .

# Ejecutar con volumen
docker run -d --name webcontainer -p 9910:80 tuusuario/testdir

# Probar: http://192.168.100.3:9910
```

## ✅ Verificaciones de Funcionamiento

### Checklist de Verificación:
- [ ] Vagrant y VirtualBox funcionando
- [ ] Máquinas virtuales levantadas correctamente
- [ ] Docker instalado sin errores
- [ ] Comando `docker run hello-world` exitoso
- [ ] Imagen Apache funcionando en puerto 8800
- [ ] Imagen personalizada construida exitosamente
- [ ] Imagen personalizada funcionando en puerto 9000
- [ ] Login en Docker Hub exitoso
- [ ] Imagen subida a Docker Hub correctamente
- [ ] Descarga de imagen desde Docker Hub funcionando
- [ ] Ejemplo con volúmenes funcionando

### Comandos Útiles para Verificación:
```bash
# Ver todas las imágenes
docker images

# Ver todos los contenedores
docker ps -a

# Ver logs de un contenedor
docker logs nombre_contenedor

# Inspeccionar un contenedor
docker inspect nombre_contenedor

# Ver uso de espacio de Docker
docker system df

# Limpiar sistema (opcional)
docker system prune
```

---

## 🐳 FASE 7: DOCKER COMPOSE - Orquestación Multi-Contenedor

🆕 **NUEVA SECCIÓN COMPLETA**: Una vez dominado Docker básico, continúa con **Docker Compose** para aplicaciones complejas.

### 🚀 Inicio Rápido Docker Compose
```bash
# Navegar a la sección Docker Compose
cd docker_compose/

# Leer la guía maestra
cat README.md

# Comenzar con ejercicio básico
cd basico/
```

### 🌟 Ejercicios Docker Compose Disponibles:

#### 1. **Básico**: Nginx + Redis (30 min)
- **Ubicación**: `docker_compose/basico/`
- **Objetivo**: Fundamentos de orquestación
- **Aprende**: Servicios, puertos, escalado

#### 2. **Intermedio**: Flask + MySQL (60 min)
- **Ubicación**: `docker_compose/flask_mysql/`
- **Objetivo**: Aplicación web completa
- **Aprende**: API REST, base de datos, volúmenes

#### 3. **Avanzado**: Servidor FTP (45 min)
- **Ubicación**: `docker_compose/ftp_server/`
- **Objetivo**: Servicios de red complejos
- **Aprende**: Networking, archivos, configuración

### 📚 ¿Qué es Docker Compose?
Docker Compose permite definir y ejecutar aplicaciones Docker de **múltiples contenedores**. Con un solo archivo `docker-compose.yml` puedes:

- ✅ Orquestar múltiples servicios
- ✅ Definir redes automáticamente
- ✅ Gestionar volúmenes compartidos
- ✅ Escalar servicios horizontalmente
- ✅ Simplificar comandos complejos

### 🔄 Docker vs Docker Compose

**Docker Básico** (lo que acabas de aprender):
```bash
# Un contenedor a la vez
docker run -d --name web -p 80:80 nginx
docker run -d --name db mysql:5.7
# Sin conexión automática entre contenedores
```

**Docker Compose** (próximo nivel):
```yaml
# docker-compose.yml - Toda la aplicación
services:
  web:
    image: nginx
    ports: ["80:80"]
  db:
    image: mysql:5.7
# Red automática entre servicios
```

```bash
# Un solo comando para toda la aplicación
docker compose up -d
```

---

## 🎯 Próximos Pasos - Ejercicios

Una vez completados todos los pasos anteriores, puedes continuar con:

### 🔴 **RECOMENDADO**: Docker Compose (Próximo nivel)
- **Ubicación**: `docker_compose/` - Ver guía completa
- **Ejercicios**: 3 niveles progresivos (básico → avanzado)
- **Tiempo**: 2-3 horas total

### 🟡 Ejercicios Adicionales:
1. **Ejercicio 1**: Crear sitio web personalizado y subirlo a Docker Hub
2. **Ejercicio 2**: Contenedor para Data Science e IA con Jupyter
3. **Ejercicio 3**: Implementar volúmenes Docker
4. **Ejercicio 4**: Contenedor con TensorFlow + Scikit-learn
5. **Desafíos avanzados**: CUDA, LXD, Flask

## 🆘 Solución de Problemas

### Error: "Permission denied"
```bash
sudo usermod -aG docker $USER
# Luego logout y login nuevamente
```

### Error: "Docker daemon not running"
```bash
sudo systemctl start docker
sudo systemctl enable docker
```

### Error: "Unable to locate package"
```bash
# Verificar que se agregó correctamente el repositorio
sudo apt-get update
```

---

**¡Felicitaciones!** Si completaste todos los pasos, ya dominas los conceptos básicos de Docker y puedes continuar con ejercicios más avanzados.
