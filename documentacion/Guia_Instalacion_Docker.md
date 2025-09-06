# Guía Paso a Paso: Instalación de Docker en Ubuntu 22.04

## PARTE 2: Instalación de Docker en Ubuntu 22.04

### Paso 1: Desinstalar versiones anteriores de Docker

```bash
for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc; do sudo apt-get remove $pkg; done
```

### Paso 2: Configurar el repositorio

#### 2.1 Agregar la clave GPG oficial de Docker
```bash
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

#### 2.2 Agregar el repositorio a Apt sources
```bash
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
```

### Paso 3: Instalar Docker
```bash
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

### Paso 4: Configurar usuario (opcional)
```bash
sudo usermod -aG docker $USER
```

### Paso 5: Verificar instalación
```bash
sudo docker run hello-world
```

### Paso 6: Verificar servicio
```bash
sudo systemctl status docker
```

### Paso 7: Ver información
```bash
sudo docker info | more
```
