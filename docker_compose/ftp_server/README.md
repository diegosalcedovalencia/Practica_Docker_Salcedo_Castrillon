# 📁 Docker Compose - Servidor FTP

## 📋 Objetivo
Implementar un servidor FTP funcional usando Docker Compose con volúmenes compartidos.

## 🏗️ Servicios Incluidos
- **FTP Server**: `fauria/vsftpd` o `panubo/vsftpd`
- **Puerto**: 21 (FTP) + rango pasivo 21100-21110
- **Volumen**: `/home/vagrant/ftp` ↔ `/srv`

## 📁 Estructura del Proyecto
```
ftp_server/
├── docker-compose.yml         # Configuración principal (fauria/vsftpd)
├── docker-compose-panubo.yml  # Configuración alternativa (panubo/vsftpd)
└── README.md                 # Esta guía
```

## 🚀 GUÍA PASO A PASO

### PASO 1: Conectarse al servidor
```bash
# Conectarse al servidor Ubuntu
vagrant ssh servidorUbuntu
```

### PASO 2: Verificar y detener vsftpd local
```bash
# Verificar si vsftpd está corriendo localmente
sudo systemctl status vsftpd

# Si está corriendo, detenerlo
sudo systemctl stop vsftpd
sudo systemctl disable vsftpd
```

### PASO 3: Crear directorio de trabajo
```bash
# Crear directorio para el proyecto
mkdir ~/ftp_server
cd ~/ftp_server

# Crear directorio compartido para FTP
mkdir /home/vagrant/ftp

# Dar permisos completos al directorio
chmod 777 /home/vagrant/ftp
```

### PASO 4: Crear docker-compose.yml
```bash
vim docker-compose.yml
```

Contenido:
```yaml
version: '3'

services:
  ftp:
    image: fauria/vsftpd
    ports:
      - "21:21"
      - "21100-21110:21100-21110"
    volumes:
      - /home/vagrant/ftp:/srv
    environment:
      - FTP_USER=ftpuser
      - FTP_PASS=ftppass
      - PASV_ADDRESS=192.168.100.3
      - PASV_MIN_PORT=21100
      - PASV_MAX_PORT=21110
    restart: unless-stopped
```

### PASO 5: Validar configuración
```bash
# Verificar sintaxis
docker compose config

# Ver configuración procesada
docker compose config --services
```

### PASO 6: Ejecutar servidor FTP
```bash
# Levantar el servidor FTP
sudo docker compose up -d

# Verificar estado
sudo docker compose ps
sudo docker ps
```

### PASO 7: Crear archivos de prueba
```bash
# Crear algunos archivos de prueba en el directorio FTP
echo "Archivo de prueba 1" > /home/vagrant/ftp/test1.txt
echo "Archivo de prueba 2" > /home/vagrant/ftp/test2.txt
mkdir /home/vagrant/ftp/carpeta_prueba
echo "Contenido de carpeta" > /home/vagrant/ftp/carpeta_prueba/archivo.txt

# Verificar archivos creados
ls -la /home/vagrant/ftp/
```

### PASO 8: Probar conexión FTP

#### Desde línea de comandos (dentro de la VM):
```bash
# Instalar cliente FTP
sudo apt-get install ftp -y

# Conectar al servidor FTP
ftp 192.168.100.3

# Usar credenciales:
# Usuario: ftpuser
# Contraseña: ftppass

# Comandos útiles dentro del FTP:
# ls          - Listar archivos
# get archivo - Descargar archivo
# put archivo - Subir archivo
# cd directorio - Cambiar directorio
# pwd         - Mostrar directorio actual
# quit        - Salir
```

#### Desde cliente Windows (FileZilla, WinSCP, etc.):
- **Servidor**: `192.168.100.3`
- **Puerto**: `21`
- **Usuario**: `ftpuser`
- **Contraseña**: `ftppass`
- **Tipo**: FTP (no SFTP)

### PASO 9: Gestión del servicio
```bash
# Ver logs del servidor FTP
sudo docker compose logs

# Logs en tiempo real
sudo docker compose logs -f

# Reiniciar servicio
sudo docker compose restart

# Detener servicio
sudo docker compose down
```

## 📊 Configuraciones Avanzadas

### Variables de Entorno Disponibles
- **FTP_USER**: Usuario FTP (obligatorio)
- **FTP_PASS**: Contraseña FTP (obligatorio)
- **PASV_ADDRESS**: IP para modo pasivo
- **PASV_MIN_PORT**: Puerto mínimo para modo pasivo
- **PASV_MAX_PORT**: Puerto máximo para modo pasivo

### Configuración para múltiples usuarios
```yaml
environment:
  - FTP_USER=user1
  - FTP_PASS=pass1
  - ADDITIONAL_USERS=user2:pass2,user3:pass3
```

## 🔍 Explicación Técnica

### Modo Pasivo FTP
- FTP utiliza dos canales: comando (puerto 21) y datos
- En modo pasivo, el servidor indica qué puertos usar para datos
- Rango 21100-21110 permite múltiples conexiones simultáneas

### Volúmenes Docker
- `/home/vagrant/ftp` (host) ↔ `/srv` (contenedor)
- Permite persistencia de archivos
- Archivos sobreviven a reinicios del contenedor

### Networking
- Puerto 21: Canal de comandos FTP
- Puertos 21100-21110: Canales de datos en modo pasivo
- Reinicio automático con `restart: unless-stopped`

## ✅ Verificación de Funcionamiento

Marca tu progreso:
- [ ] vsftpd local detenido correctamente
- [ ] Directorio `/home/vagrant/ftp` creado con permisos 777
- [ ] docker-compose.yml creado y validado
- [ ] Servidor FTP levantado sin errores
- [ ] Archivos de prueba creados
- [ ] Conexión FTP exitosa desde línea de comandos
- [ ] Listado de archivos correcto via FTP
- [ ] Descarga/subida de archivos funcional

## 🆘 Solución de Problemas

### Error: "Port 21 already in use"
```bash
# Verificar qué proceso usa el puerto 21
sudo netstat -tulpn | grep :21

# Detener vsftpd local si está corriendo
sudo systemctl stop vsftpd
sudo systemctl disable vsftpd
```

### Error: "Connection refused"
```bash
# Verificar estado del contenedor
sudo docker compose ps

# Ver logs para errores
sudo docker compose logs

# Verificar puertos abiertos
sudo netstat -tulpn | grep -E "(21|211)"
```

### Error: "Permission denied" al acceder archivos
```bash
# Verificar permisos del directorio
ls -la /home/vagrant/ftp

# Corregir permisos si es necesario
sudo chmod 777 /home/vagrant/ftp
sudo chown -R vagrant:vagrant /home/vagrant/ftp
```

### Conexión FTP falla en modo pasivo
```bash
# Verificar configuración de PASV_ADDRESS
# Debe coincidir con la IP de la VM (192.168.100.3)

# Verificar que los puertos pasivos estén abiertos
sudo netstat -tulpn | grep -E "211"
```

## 🎯 Ejercicios Adicionales

### Ejercicio 1: Configuración Personalizada
- Cambiar usuario y contraseña FTP
- Modificar rango de puertos pasivos
- Probar conexión con nuevas credenciales

### Ejercicio 2: Volúmenes Múltiples
- Crear directorio separado para cada usuario
- Configurar múltiples puntos de montaje
- Verificar aislamiento de archivos

### Ejercicio 3: Monitoreo y Logs
- Configurar logging detallado
- Monitorear conexiones en tiempo real
- Implementar rotación de logs

## 📚 Referencias

- **Imagen fauria/vsftpd**: https://hub.docker.com/r/fauria/vsftpd
- **Imagen panubo/vsftpd**: https://hub.docker.com/r/panubo/vsftpd
- **Video tutorial**: https://www.youtube.com/watch?v=y9sPUF7vRC0&t=181s
- **Documentación vsftpd**: https://security.appspot.com/vsftpd.html

## 🏆 Conceptos Aprendidos

- ✅ Configuración de servicios FTP
- ✅ Gestión de volúmenes persistentes
- ✅ Configuración de networking avanzado
- ✅ Variables de entorno para configuración
- ✅ Modo pasivo FTP y puertos
- ✅ Troubleshooting de servicios de red

¡Excelente! Has implementado un servidor FTP completo con Docker Compose. 🎉
