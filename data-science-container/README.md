# Contenedor Docker para Data Science e IA

Este contenedor Docker proporciona un entorno completo para Data Science e Inteligencia Artificial basado en Jupyter Lab con todas las librerías necesarias preinstaladas.

## 🚀 Características

### Librerías Incluidas

**Análisis de Datos:**
- NumPy 1.24.3
- Pandas 2.0.3 
- SciPy 1.11.1
- Statsmodels 0.14.0

**Visualización:**
- Matplotlib 3.7.2
- Seaborn 0.12.2
- Plotly 5.15.0
- Bokeh 3.2.1

**Machine Learning:**
- Scikit-learn 1.3.0
- XGBoost 1.7.6
- LightGBM 4.0.0

**Deep Learning:**
- TensorFlow 2.13.0
- Keras 2.13.1
- PyTorch 2.0.1
- Torchvision 0.15.2

**Preprocessing y Utilidades:**
- Imbalanced-learn 0.11.0
- Feature-engine 1.6.2

**Procesamiento de Texto:**
- NLTK 3.8.1
- spaCy 3.6.1 (con modelo en_core_web_sm)
- TextBlob 0.17.1

**Procesamiento de Imágenes:**
- OpenCV 4.8.0
- Pillow 10.0.0
- Imageio 2.31.1

**Manejo de Datos:**
- OpenPyXL 3.1.2
- h5py 3.9.0
- Tables 3.8.0

## 📦 Estructura del Proyecto

```
data-science-container/
├── Dockerfile              # Configuración del contenedor
├── requirements.txt        # Lista de dependencias Python
├── notebooks/              # Notebooks de ejemplo
│   ├── 01_Introduction_DataScience.ipynb
│   └── 02_TensorFlow_Example.ipynb
└── README.md               # Este archivo
```

## 🛠️ Construcción y Ejecución

### Prerequisitos
- Docker Desktop instalado y ejecutándose

### 1. Construir la imagen

```bash
docker build -t data-science-container:1.0 .
```

### 2. Ejecutar el contenedor

**Opción básica:**
```bash
docker run -p 8888:8888 --name jupyter-ds data-science-container:1.0
```

**Con volúmenes (recomendado):**
```bash
docker run -p 8888:8888 \
  -v "$(pwd)/notebooks:/home/jovyan/work/notebooks" \
  -v "$(pwd)/data:/home/jovyan/work/data" \
  --name jupyter-ds data-science-container:1.0
```

### 3. Acceder a Jupyter Lab

Abre tu navegador y ve a: http://localhost:8888

*Nota: No se requiere token, la configuración está ajustada para desarrollo.*

### 4. Detener y limpiar

```bash
# Detener contenedor
docker stop jupyter-ds

# Eliminar contenedor
docker rm jupyter-ds

# Eliminar imagen (opcional)
docker rmi data-science-container:1.0
```

## 📚 Notebooks de Ejemplo

### 1. Introduction_DataScience.ipynb
- Verificación de librerías instaladas
- Ejemplo de análisis exploratorio de datos
- Visualizaciones con Matplotlib y Seaborn
- Estadísticas descriptivas
- Información del contenedor Docker

### 2. TensorFlow_Example.ipynb
- Creación y entrenamiento de redes neuronales
- Uso de TensorFlow y Keras
- Evaluación y visualización de modelos
- Guardado de modelos entrenados

## 🐳 Uso con Volúmenes Docker

### Crear directorios locales
```bash
mkdir -p ./notebooks ./data ./models
```

### Ejecutar con volúmenes completos
```bash
docker run -p 8888:8888 \
  -v "./notebooks:/home/jovyan/work/notebooks" \
  -v "./data:/home/jovyan/work/data" \
  -v "./models:/home/jovyan/work/models" \
  --name jupyter-ds data-science-container:1.0
```

Esto permite:
- **Persistencia**: Los notebooks y datos se guardan en tu sistema local
- **Compartir**: Fácil intercambio de archivos entre host y contenedor
- **Backup**: Los datos persisten aunque elimines el contenedor

## 🔧 Personalización

### Instalar librerías adicionales

**Dentro del contenedor:**
```bash
docker exec -it jupyter-ds bash
pip install nueva-libreria
```

**Modificar Dockerfile:**
Agrega nuevas librerías al Dockerfile y reconstruye la imagen.

### Variables de entorno útiles
- `JUPYTER_ENABLE_LAB=yes`: Habilita Jupyter Lab
- `PYTHONPATH=/home/jovyan/work`: Path de Python

## 📋 Comandos Útiles

```bash
# Ver contenedores ejecutándose
docker ps

# Ver logs del contenedor
docker logs jupyter-ds

# Acceder al shell del contenedor
docker exec -it jupyter-ds bash

# Copiar archivos al contenedor
docker cp archivo.csv jupyter-ds:/home/jovyan/work/data/

# Copiar archivos del contenedor
docker cp jupyter-ds:/home/jovyan/work/models/model.pkl ./
```

## 💡 Consejos de Uso

1. **Usa volúmenes** para persistir tu trabajo
2. **Guarda regularmente** tus notebooks con Ctrl+S
3. **Organiza tu trabajo** en carpetas (notebooks, data, models, scripts)
4. **Aprovecha Git** para control de versiones de tus notebooks
5. **Usa %time y %%time** para medir tiempos de ejecución
6. **Documenta tu código** con markdown en las celdas

## 🔍 Resolución de Problemas

**El puerto 8888 está ocupado:**
```bash
docker run -p 8889:8888 --name jupyter-ds data-science-container:1.0
```

**No puedo acceder a Jupyter:**
- Verifica que Docker esté ejecutándose
- Confirma que el puerto no esté bloqueado por firewall
- Revisa los logs: `docker logs jupyter-ds`

**Falta espacio en el contenedor:**
- Usa volúmenes para datos grandes
- Limpia archivos temporales regularmente

## 📄 Información Adicional

- **Usuario del contenedor**: jovyan (usuario estándar de Jupyter)
- **Directorio de trabajo**: /home/jovyan/work
- **Puerto por defecto**: 8888
- **Sin contraseña**: Configurado para desarrollo local

## 🎯 Casos de Uso

- Análisis exploratorio de datos
- Prototipado rápido de modelos ML
- Experimentación con Deep Learning
- Procesamiento de imágenes y texto
- Visualización de datos interactiva
- Educación en Data Science

¡Disfruta explorando el mundo de Data Science con Docker! 🐳📊
