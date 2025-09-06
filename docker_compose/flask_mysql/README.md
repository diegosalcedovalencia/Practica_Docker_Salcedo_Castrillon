# 🐍 Docker Compose - Flask + MySQL

## 📋 Objetivo
Implementar una aplicación web completa con Flask y base de datos MySQL usando Docker Compose.

## 🏗️ Arquitectura
```
┌─────────────────┐      ┌─────────────────┐
│   Flask App     │─────▶│   MySQL DB      │
│   Port: 5000    │      │   Port: 3306    │
│   (Python 3.6)  │      │   (mysql:5.7)   │
└─────────────────┘      └─────────────────┘
```

## 📁 Estructura del Proyecto
```
flask_mysql/
├── docker-compose.yml    # Orquestación de servicios
├── app/
│   ├── Dockerfile        # Imagen personalizada Flask
│   ├── app.py           # Aplicación Flask
│   └── requirements.txt  # Dependencias Python
├── db/
│   └── init.sql         # Inicialización de BD
└── README.md           # Esta guía
```

## 🚀 GUÍA PASO A PASO

### PASO 1: Copiar archivos al servidor
```bash
# Conectarse al servidor Ubuntu
vagrant ssh servidorUbuntu

# Crear directorio de trabajo
mkdir ~/flask_mysql_tutorial
cd ~/flask_mysql_tutorial
```

### PASO 2: Crear estructura de directorios
```bash
mkdir app
mkdir db
```

### PASO 3: Crear Dockerfile para Flask
```bash
vim app/Dockerfile
```

Contenido del Dockerfile:
```dockerfile
# Use an official Python runtime as an image
FROM python:3.6

# The EXPOSE instruction indicates the ports on which a container 
# will listen for connections
# Since Flask apps listen to port 5000  by default, we expose it
EXPOSE 5000

# Sets the working directory for following COPY and CMD instructions
# Notice we haven't created a directory by this name - this instruction 
# creates a directory with this name if it doesn't exist
WORKDIR /app

# Install any needed packages specified in requirements.txt
COPY requirements.txt /app
RUN pip install -r requirements.txt

# Run app.py when the container launches
COPY app.py /app
CMD python app.py
```

### PASO 4: Crear requirements.txt
```bash
vim app/requirements.txt
```

Contenido:
```
Flask
mysql-connector
```

### PASO 5: Crear aplicación Flask
```bash
vim app/app.py
```

Contenido:
```python
from typing import List, Dict
from flask import Flask
import mysql.connector
import json

app = Flask(__name__)


def favorite_colors() -> List[Dict]:
    config = {
        'user': 'root',
        'password': 'root',
        'host': 'db',
        'port': '3306',
        'database': 'knights'
    }
    connection = mysql.connector.connect(**config)
    cursor = connection.cursor()
    cursor.execute('SELECT * FROM favorite_colors')
    results = [{name: color} for (name, color) in cursor]
    cursor.close()
    connection.close()

    return results


@app.route('/')
def index() -> str:
    return json.dumps({'favorite_colors': favorite_colors()})


if __name__ == '__main__':
    app.run(host='0.0.0.0')
```

### PASO 6: Crear script de inicialización de DB
```bash
vim db/init.sql
```

Contenido:
```sql
CREATE DATABASE knights;
use knights;

CREATE TABLE favorite_colors (
  name VARCHAR(20),
  color VARCHAR(10)
);

INSERT INTO favorite_colors
  (name, color)
VALUES
  ('Lancelot', 'blue'),
  ('Galahad', 'yellow');
```

### PASO 7: Crear docker-compose.yml
```bash
vim docker-compose.yml
```

Contenido:
```yaml
version: "2"
services:
  app:
    build: ./app
    links:
      - db
    ports:
      - "5000:5000"

  db:
    image: mysql:5.7
    ports:
      - "32000:3306"
    environment:
      MYSQL_ROOT_PASSWORD: root
    volumes:
      - ./db:/docker-entrypoint-initdb.d/:ro
```

### PASO 8: Ejecutar la aplicación
```bash
# Construir y ejecutar
sudo docker compose up -d

# Verificar estado
sudo docker compose ps
```

### PASO 9: Probar la aplicación
- Navegador: `http://192.168.100.3:5000`
- Deberías ver: `{"favorite_colors": [{"Lancelot": "blue"}, {"Galahad": "yellow"}]}`

### PASO 10: Acceso directo a MySQL
```bash
# Instalar cliente MySQL
sudo apt-get install mysql-client -y

# Conectarse a la base de datos
mysql --host=127.0.0.1 --port=32000 -u root -p
# Password: root

# Consultas SQL
USE knights;
SELECT * FROM favorite_colors;
SHOW TABLES;
EXIT;
```

## 📊 Comandos Útiles

### Gestión de la aplicación
```bash
# Ver logs de todos los servicios
sudo docker compose logs

# Ver logs solo del servicio app
sudo docker compose logs app

# Ver logs solo del servicio db
sudo docker compose logs db

# Reconstruir solo la aplicación
sudo docker compose up -d --build app

# Detener todo
sudo docker compose down
```

### Debugging
```bash
# Ejecutar comando dentro del contenedor Flask
sudo docker compose exec app python -c "print('Hello from container')"

# Acceder al shell del contenedor
sudo docker compose exec app /bin/bash

# Ver variables de entorno
sudo docker compose exec app env
```

## 🔍 Explicación de Componentes

### Docker Compose File
- **build**: Construye imagen desde Dockerfile local
- **links**: Conecta servicios (deprecated, usar networks en versión 3+)
- **ports**: Mapeo puerto host:contenedor
- **environment**: Variables de entorno para MySQL
- **volumes**: Monta directorio init scripts en MySQL

### Aplicación Flask
- **host='0.0.0.0'**: Permite conexiones externas
- **host='db'**: Usa nombre del servicio como hostname
- **port='3306'**: Puerto interno del contenedor MySQL

### Base de Datos
- **mysql:5.7**: Imagen oficial de MySQL
- **init.sql**: Se ejecuta automáticamente al crear contenedor
- **puerto 32000**: Evita conflicto con MySQL local

## ✅ Verificación de Funcionamiento

Marca tu progreso:
- [ ] Estructura de directorios creada
- [ ] Dockerfile de Flask creado correctamente
- [ ] requirements.txt configurado
- [ ] app.py funcional
- [ ] init.sql con datos de prueba
- [ ] docker-compose.yml válido
- [ ] Aplicación accesible en puerto 5000
- [ ] Base de datos respondiendo en puerto 32000
- [ ] JSON con datos correcto en navegador
- [ ] Acceso directo a MySQL funcional

## 🆘 Solución de Problemas

### Error: "Can't connect to MySQL server"
```bash
# Verificar que MySQL esté corriendo
sudo docker compose ps

# Ver logs de MySQL
sudo docker compose logs db

# Esperar a que MySQL termine de inicializar (puede tomar varios minutos)
```

### Error: "Port already in use"
```bash
# Cambiar puertos en docker-compose.yml
ports:
  - "5001:5000"  # Para Flask
  - "32001:3306"  # Para MySQL
```

### Error: "Build failed"
```bash
# Limpiar caché de Docker
sudo docker system prune -a

# Reconstruir forzando
sudo docker compose build --no-cache
```

## 🎯 Conceptos Avanzados

### Enlaces entre contenedores
- Docker Compose crea una red automáticamente
- Los servicios se pueden comunicar por nombre
- No es necesario usar IPs específicas

### Volúmenes de inicialización
- MySQL ejecuta automáticamente archivos .sql en `/docker-entrypoint-initdb.d/`
- Solo se ejecutan en la primera creación del contenedor
- Útil para poblar datos iniciales

### Orden de dependencias
- `links` establece orden de inicio
- En versiones nuevas usar `depends_on`

¡Felicitaciones! Has implementado una aplicación completa con Docker Compose. 🎉
