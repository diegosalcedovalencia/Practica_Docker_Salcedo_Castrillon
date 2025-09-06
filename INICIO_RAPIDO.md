# 🚀 INICIO RÁPIDO - Práctica Docker IA

## ✅ Checklist Pre-Inicio

### Requisitos del Sistema
- [ ] **Vagrant instalado** - Verificar con `vagrant --version`
- [ ] **VirtualBox instalado** - Verificar con `vboxmanage --version`
- [ ] **Mínimo 8GB RAM** - Recomendado para 2 VMs
- [ ] **20GB espacio libre** - Para VMs e imágenes Docker
- [ ] **Conexión a internet** - Para descargas

### Verificación Inicial
```bash
# Ejecuta estos comandos para verificar
vagrant --version
vboxmanage --version
```

## 🎯 EMPEZAR AHORA - 3 PASOS

### PASO 1: Levantar Máquinas Virtuales (5-10 min)
```bash
# En Windows (PowerShell)
cd C:\Users\diego\Practica_Docker_IA\vagrant

# Levantar las máquinas virtuales
vagrant up

# Conectarse al servidor
vagrant ssh servidorUbuntu
```

**¿Problemas?**
- Si Vagrant no encuentra VirtualBox: Reinstalar VirtualBox
- Si la descarga es lenta: Esperar, es normal la primera vez
- Si hay error de memoria: Cerrar otros programas

### PASO 2: Instalar Docker (10-15 min)
```bash
# Una vez dentro de servidorUbuntu, ejecutar TODOS estos comandos:

# 2.1 Limpiar instalaciones anteriores
for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc; do sudo apt-get remove $pkg; done

# 2.2 Configurar repositorio
sudo apt-get update
sudo apt-get install ca-certificates curl -y
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# 2.3 Agregar repositorio
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update

# 2.4 Instalar Docker
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
```

### PASO 3: Verificar que Todo Funciona (2-3 min)
```bash
# Probar Docker
sudo docker run hello-world

# Si ves "Hello from Docker!" ¡ÉXITO! 🎉
```

## 🔄 PRIMER EJERCICIO PRÁCTICO

### Ejecutar Servidor Web Apache (5 min)
```bash
# Descargar imagen Apache
sudo docker pull httpd

# Ejecutar servidor web en puerto 8800
sudo docker run -d --name mi_web -p 8800:80 httpd

# Verificar que está corriendo
sudo docker ps
```

### Probar en Navegador
1. Abrir navegador web
2. Ir a: `http://192.168.100.3:8800`
3. Deberías ver: "It works!" de Apache

**¡Si ves la página de Apache, ya tienes Docker funcionando!** ✅

## 📋 SIGUIENTES PASOS

Una vez que tengas Docker funcionando:

1. **Seguir el README.md completo** - Para ejercicios avanzados
2. **Crear tu primera imagen personalizada** - Sección FASE 4 del README
3. **Subir imagen a Docker Hub** - Sección FASE 5 del README
4. **Hacer ejercicios adicionales** - Ver carpeta `ejercicios/`

## 🆘 SOLUCIÓN RÁPIDA DE PROBLEMAS

### Docker no funciona
```bash
# Verificar que Docker está corriendo
sudo systemctl status docker

# Si no está corriendo, iniciarlo
sudo systemctl start docker

# Agregar usuario al grupo docker (opcional)
sudo usermod -aG docker $USER
exit
vagrant ssh servidorUbuntu
```

### No puedo acceder al sitio web
```bash
# Verificar que el contenedor está corriendo
docker ps

# Verificar IP de la máquina virtual
ip addr show

# La IP debe ser 192.168.100.3 para servidorUbuntu
```

### Vagrant no funciona
```bash
# En el directorio vagrant, reiniciar VMs
vagrant halt
vagrant up

# Si sigue fallando, destruir y recrear
vagrant destroy
vagrant up
```

## 📞 CONTACTO PARA DUDAS

- **Revisar documentación completa**: `README.md`
- **Ver ejercicios**: `ejercicios/Ejercicios_Completos.md`
- **Guía detallada**: `documentacion/Guia_Instalacion_Docker.md`

---

## 🎯 CRONOGRAMA SUGERIDO

### Sesión 1 (2 horas):
- [ ] Configurar entorno (Vagrant + VMs)
- [ ] Instalar Docker
- [ ] Ejercicios básicos con imágenes existentes

### Sesión 2 (2 horas):
- [ ] Crear imagen Docker personalizada
- [ ] Trabajar con volúmenes
- [ ] Subir imagen a Docker Hub

### Sesión 3 (2 horas):
- [ ] Ejercicios avanzados
- [ ] Contenedor para Data Science
- [ ] Desafíos opcionales

**¡Éxito en tu práctica!** 🚀

---

## 📊 PROGRESO

Marca tu progreso:

- [ ] ✅ Máquinas virtuales funcionando
- [ ] ✅ Docker instalado correctamente  
- [ ] ✅ Primer contenedor ejecutado
- [ ] ✅ Imagen personalizada creada
- [ ] ✅ Imagen subida a Docker Hub
- [ ] ✅ Ejercicios completados
- [ ] ✅ Práctica finalizada

**¡Cuando completes todos los puntos, serás un experto en Docker!** 🏆
