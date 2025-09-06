# 🐳 PRÁCTICA DOCKER COMPOSE COMPLETA

## 📋 Objetivo
Comprender los mecanismos para correr aplicaciones Docker multi-container usando Docker Compose.

## 🛠️ Herramientas Utilizadas
- **Vagrant** - Máquinas virtuales
- **Docker Community Edition** - Contenedores
- **Docker Compose** - Orquestación multi-contenedor
- **Ubuntu 22.04** - Sistema operativo base

## 📁 Estructura del Proyecto
```
docker_compose/
├── README.md                 # Esta guía maestra
├── basico/
│   ├── docker-compose.yml    # Nginx + Redis básico
│   ├── vimrc_config.txt     # Configuración vim para YAML
│   └── README.md            # Guía paso a paso
├── flask_mysql/
│   ├── docker-compose.yml    # Aplicación Flask + MySQL
│   ├── app/
│   │   ├── Dockerfile       # Imagen Flask personalizada
│   │   ├── app.py          # Aplicación Python
│   │   └── requirements.txt # Dependencias Python
│   ├── db/
│   │   └── init.sql        # Script de inicialización BD
│   └── README.md           # Guía completa
└── ftp_server/
    ├── docker-compose.yml      # Servidor FTP principal
    ├── docker-compose-panubo.yml # Configuración alternativa
    └── README.md              # Guía FTP
```

## 🚀 GUÍA DE INICIO RÁPIDO

### PREREQUISITOS
```bash
# 1. Levantar máquinas virtuales
cd ../vagrant
vagrant up

# 2. Conectarse al servidor
vagrant ssh servidorUbuntu

# 3. Verificar Docker instalado
docker --version
docker compose version
```

### RUTAS DE APRENDIZAJE

#### 🟢 **NIVEL PRINCIPIANTE** - Ejercicio Básico (30 min)
```bash
# Ir al ejercicio básico
cd ~/docker_compose/basico

# Seguir README.md para:
# - Configurar vim para YAML
# - Crear docker-compose con nginx + redis  
# - Escalar servicios
# - Gestionar contenedores
```

#### 🟡 **NIVEL INTERMEDIO** - Flask + MySQL (60 min)
```bash
# Ir al ejercicio avanzado
cd ~/docker_compose/flask_mysql

# Seguir README.md para:
# - Crear aplicación Flask completa
# - Configurar base de datos MySQL
# - Implementar API REST
# - Conectar servicios
```

#### 🔴 **NIVEL AVANZADO** - Servidor FTP (45 min)
```bash
# Ir al ejercicio de servicios de red
cd ~/docker_compose/ftp_server

# Seguir README.md para:
# - Configurar servidor FTP
# - Gestionar volúmenes persistentes  
# - Configurar networking avanzado
# - Probar conectividad
```

## 📚 TEMARIO COMPLETO

### PARTE 1: Fundamentos Docker Compose
- [ ] ¿Qué es Docker Compose?
- [ ] Diferencias con Docker básico
- [ ] Archivo docker-compose.yml
- [ ] Servicios, redes y volúmenes

### PARTE 2: Ejercicio Básico - Nginx + Redis
- [ ] Configuración vim para YAML
- [ ] Creación de servicios básicos
- [ ] Gestión de puertos
- [ ] Escalado horizontal
- [ ] Comandos de gestión

### PARTE 3: Aplicación Completa - Flask + MySQL
- [ ] Dockerfile personalizado
- [ ] Enlaces entre servicios
- [ ] Volúmenes para persistencia
- [ ] Variables de entorno
- [ ] Inicialización de base de datos

### PARTE 4: Servicios de Red - Servidor FTP
- [ ] Configuración de servicios de red
- [ ] Gestión de puertos complejos
- [ ] Volúmenes compartidos
- [ ] Configuración con variables de entorno
- [ ] Troubleshooting de servicios

### PARTE 5: Conceptos Avanzados
- [ ] Networks personalizadas
- [ ] Profiles y entornos
- [ ] Docker Compose versiones
- [ ] Mejores prácticas
- [ ] Debugging y logging

## 🎯 EJERCICIOS PRÁCTICOS

### Ejercicio 1: Fundamentos ✅
**Tiempo estimado**: 30 minutos  
**Ubicación**: `basico/`  
**Objetivo**: Dominar comandos básicos de Docker Compose

- Crear servicios nginx + redis
- Configurar mapeo de puertos
- Escalar servicios
- Gestionar contenedores

### Ejercicio 2: Aplicación Web Completa ✅
**Tiempo estimado**: 60 minutos  
**Ubicación**: `flask_mysql/`  
**Objetivo**: Implementar aplicación full-stack

- Desarrollar API REST con Flask
- Configurar base de datos MySQL
- Conectar servicios via red
- Persistir datos con volúmenes

### Ejercicio 3: Servidor de Archivos ✅
**Tiempo estimado**: 45 minutos  
**Ubicación**: `ftp_server/`  
**Objetivo**: Configurar servicios de red

- Implementar servidor FTP
- Configurar networking avanzado
- Gestionar archivos compartidos
- Probar conectividad externa

## 📊 COMANDOS FUNDAMENTALES

### Gestión de Servicios
```bash
# Iniciar servicios
docker compose up -d

# Ver estado
docker compose ps

# Ver logs
docker compose logs

# Detener servicios
docker compose down

# Validar configuración
docker compose config
```

### Escalado y Gestión
```bash
# Escalar servicios
docker compose up -d --scale servicio=3

# Reconstruir servicios
docker compose up -d --build

# Reiniciar servicio específico
docker compose restart servicio

# Ver logs de servicio específico
docker compose logs -f servicio
```

### Debugging y Mantenimiento
```bash
# Ejecutar comandos en contenedor
docker compose exec servicio bash

# Ver configuración procesada
docker compose config --services

# Limpiar recursos
docker compose down --volumes --remove-orphans
```

## 🔄 VENTAJAS DE DOCKER COMPOSE

### vs Docker Básico
| Docker Básico | Docker Compose |
|---------------|----------------|
| Un contenedor a la vez | Múltiples contenedores |
| Configuración manual | Archivo declarativo |
| Red manual | Redes automáticas |
| Sin dependencias | Dependencias claras |
| Comandos largos | Comandos simples |

### Beneficios Clave
- ✅ **Simplicidad**: Un archivo, múltiples servicios
- ✅ **Reproducibilidad**: Mismo entorno siempre
- ✅ **Escalabilidad**: Fácil escalado horizontal
- ✅ **Networking**: Redes automáticas
- ✅ **Orquestación**: Orden de inicio
- ✅ **Desarrollo**: Entorno de desarrollo consistente

## ✅ CHECKLIST DE VERIFICACIÓN

### Configuración Inicial
- [ ] Vagrant funcionando correctamente
- [ ] Docker y Docker Compose instalados
- [ ] Acceso SSH a servidorUbuntu
- [ ] Vim configurado para YAML

### Ejercicio Básico
- [ ] nginx accesible en puerto 9090
- [ ] redis funcionando correctamente
- [ ] Escalado a múltiples instancias
- [ ] Servicios deteniéndose correctamente

### Ejercicio Flask + MySQL
- [ ] API Flask respondiendo en puerto 5000
- [ ] Base de datos MySQL inicializada
- [ ] JSON con datos correcto
- [ ] Conexión directa a MySQL funcional

### Ejercicio Servidor FTP
- [ ] Servidor FTP accesible en puerto 21
- [ ] Archivos compartidos via volúmenes
- [ ] Conexión FTP desde cliente exitosa
- [ ] Descarga/subida de archivos funcional

## 🆘 SOLUCIÓN DE PROBLEMAS GENERALES

### Error: "docker compose command not found"
```bash
# Verificar versión de Docker
docker --version

# Instalar Docker Compose si es necesario
sudo apt-get install docker-compose-plugin -y

# Verificar instalación
docker compose version
```

### Error: "Permission denied"
```bash
# Agregar usuario al grupo docker
sudo usermod -aG docker $USER

# Logout y login nuevamente
exit
vagrant ssh servidorUbuntu
```

### Error: "Port already in use"
```bash
# Ver qué usa el puerto
sudo netstat -tulpn | grep :PUERTO

# Detener servicio conflictivo
sudo systemctl stop servicio

# O cambiar puerto en docker-compose.yml
```

### Error: "Network conflicts"
```bash
# Limpiar redes Docker
docker network prune -f

# Limpiar todo el sistema
docker system prune -a -f
```

## 🎓 PREGUNTAS FRECUENTES

### ¿Cómo Docker Compose facilita el trabajo vs Docker básico?

**Docker Básico**:
```bash
# Múltiples comandos manuales
docker network create mi_red
docker run -d --name db --network mi_red mysql:5.7
docker run -d --name app --network mi_red -p 5000:5000 mi_app
```

**Docker Compose**:
```yaml
# Un solo archivo declarativo
services:
  db:
    image: mysql:5.7
  app:
    build: .
    ports:
      - "5000:5000"
```

```bash
# Un solo comando
docker compose up -d
```

### ¿Cuándo usar Docker Compose?
- **Desarrollo local**: Entornos consistentes
- **Testing**: Integración automática
- **Microservicios**: Orquestación simple
- **Aplicaciones multi-tier**: Frontend + Backend + DB

### ¿Limitaciones de Docker Compose?
- No es para producción a gran escala
- Una sola máquina host
- Para clusters usar Kubernetes o Docker Swarm

## 📖 RECURSOS ADICIONALES

- **Documentación oficial**: https://docs.docker.com/compose/
- **Especificación Compose File**: https://docs.docker.com/compose/compose-file/
- **Tutorial Flask+MySQL**: https://github.com/stavshamir/docker-tutorial
- **Servidor FTP Video**: https://www.youtube.com/watch?v=y9sPUF7vRC0&t=181s

## 🏆 CERTIFICACIÓN DE COMPETENCIAS

Al completar esta práctica habrás dominado:

### Técnicas
- ✅ Orquestación multi-contenedor
- ✅ Configuración declarativa con YAML
- ✅ Gestión de redes automáticas
- ✅ Volúmenes persistentes
- ✅ Variables de entorno
- ✅ Enlaces entre servicios

### Herramientas
- ✅ docker compose up/down
- ✅ docker compose ps/logs  
- ✅ docker compose config
- ✅ docker compose exec
- ✅ docker compose scale
- ✅ docker compose build

### Conceptos
- ✅ Services, Networks, Volumes
- ✅ Dependency management
- ✅ Environment variables
- ✅ Port mapping avanzado
- ✅ Health checks
- ✅ Restart policies

---

## 🎉 ¡FELICITACIONES!

Has completado la **Práctica Docker Compose Completa**. Ahora puedes:

1. **Orquestar aplicaciones multi-contenedor** con facilidad
2. **Configurar entornos de desarrollo** reproducibles  
3. **Escalar servicios** horizontalmente
4. **Gestionar dependencias** entre servicios
5. **Implementar aplicaciones completas** con persistencia

### 🚀 Próximos Pasos Sugeridos:
- Explorar **Docker Swarm** para clusters
- Aprender **Kubernetes** para producción
- Implementar **CI/CD** con Docker Compose
- Estudiar **monitoring y logging** avanzado

¡Excelente trabajo dominando Docker Compose! 🐳✨
