# 🐳 Docker Compose Básico - Nginx + Redis

## 📋 Objetivo
Aprender los fundamentos de Docker Compose orquestando múltiples contenedores.

## 🏗️ Servicios Incluidos
- **Web**: Servidor nginx (puerto 9090)
- **Database**: Servidor redis (puerto 6379)

## 🚀 GUÍA PASO A PASO

### PASO 1: Configurar Vim para YAML (dentro de la VM)
```bash
# Conectarse al servidor Ubuntu
vagrant ssh servidorUbuntu

# Configurar vim para trabajar con YAML
vim ~/.vimrc

# Agregar estas líneas al archivo:
" Configuracion para trabajar con archivos yaml
au! BufNewFile,BufReadPost *.{yaml,yml} set filetype=yaml foldmethod=indent
autocmd FileType yaml setlocal ts=2 sts=2 sw=2 expandtab
```

### PASO 2: Crear directorio de trabajo
```bash
mkdir dockerComposeTest
cd dockerComposeTest
```

### PASO 3: Crear docker-compose.yml
```bash
# Crear el archivo
touch docker-compose.yml
vim docker-compose.yml
```

### PASO 4: Contenido del docker-compose.yml
```yaml
services:
  
  web:
    image: nginx
    ports:
    - 9090:80/tcp

  database:
    image: redis
```

### PASO 5: Verificar configuración
```bash
# Validar el archivo docker-compose
docker compose config
```

### PASO 6: Ejecutar la aplicación
```bash
# Levantar contenedores en segundo plano
sudo docker compose up -d

# Verificar estado
sudo docker compose ps
sudo docker ps
```

### PASO 7: Probar la aplicación
- Abrir navegador web
- Ir a: `http://192.168.100.3:9090`
- Deberías ver la página de bienvenida de nginx

### PASO 8: Escalar servicios
```bash
# Escalar el servicio database a 4 instancias
sudo docker compose up -d --scale database=4

# Verificar escalado
sudo docker ps
```

### PASO 9: Gestión de contenedores
```bash
# Ver logs
sudo docker compose logs

# Reiniciar un servicio específico
sudo docker compose up -d --no-deps --build web

# Detener todo
sudo docker compose down
```

## 📊 Comandos Útiles

### Verificación
```bash
# Estado de servicios
sudo docker compose ps

# Logs de todos los servicios
sudo docker compose logs

# Logs de un servicio específico
sudo docker compose logs web
```

### Gestión
```bash
# Iniciar servicios
sudo docker compose up -d

# Parar servicios
sudo docker compose stop

# Eliminar todo (contenedores, redes, volúmenes)
sudo docker compose down

# Reconstruir imágenes
sudo docker compose up -d --build
```

## ✅ Verificación de Funcionamiento

Marca tu progreso:
- [ ] Configuración de vim completada
- [ ] docker-compose.yml creado correctamente
- [ ] `docker compose config` ejecutado exitosamente
- [ ] Contenedores levantados correctamente
- [ ] Nginx accesible desde navegador (puerto 9090)
- [ ] Escalado de database a 4 instancias exitoso
- [ ] Contenedores detenidos correctamente

## 🔍 Solución de Problemas

### Error: "Permission denied"
```bash
sudo usermod -aG docker $USER
# Logout y login nuevamente
```

### Error: "Port already in use"
```bash
# Cambiar puerto en docker-compose.yml
ports:
- 9091:80/tcp
```

### Error: "Network conflict"
```bash
# Limpiar networks
sudo docker network prune
```

## 🎯 Conceptos Aprendidos
- ✅ Orquestación multi-contenedor
- ✅ Mapeo de puertos
- ✅ Escalado horizontal
- ✅ Gestión de servicios
- ✅ Validación de configuraciones
- ✅ Networks automáticas en Docker Compose

¡Felicitaciones! Has completado tu primer ejercicio de Docker Compose. 🎉
