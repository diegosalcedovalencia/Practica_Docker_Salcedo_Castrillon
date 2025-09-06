# Usar la imagen base de Jupyter con Python
FROM jupyter/minimal-notebook:latest

# Metadatos
LABEL maintainer="Diego - Práctica Docker Data Science"
LABEL description="Contenedor Docker para Data Science e IA con Jupyter, TensorFlow y librerías de preprocessing"
LABEL version="1.0"

# Cambiar a usuario root temporalmente para instalaciones
USER root

# Instalar dependencias del sistema
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    gfortran \
    libatlas-base-dev \
    liblapack-dev \
    libopenblas-dev \
    libblas-dev \
    libhdf5-dev \
    pkg-config \
    git \
    curl \
    wget \
    vim \
    htop \
    && rm -rf /var/lib/apt/lists/*

# Volver al usuario jovyan (usuario por defecto de Jupyter)
USER $NB_UID

# Crear directorio de trabajo
WORKDIR /home/jovyan/work

# Instalar librerías de Python para Data Science e IA
RUN pip install --no-cache-dir \
    # Librerías principales de Data Science
    numpy==1.24.3 \
    pandas==2.0.3 \
    matplotlib==3.7.2 \
    seaborn==0.12.2 \
    plotly==5.15.0 \
    bokeh==3.2.1 \
    \
    # Machine Learning
    scikit-learn==1.3.0 \
    xgboost==1.7.6 \
    lightgbm==4.0.0 \
    \
    # Deep Learning
    tensorflow==2.13.0 \
    keras==2.13.1 \
    torch==2.0.1 \
    torchvision==0.15.2 \
    \
    # Preprocessing y utilidades
    scipy==1.11.1 \
    statsmodels==0.14.0 \
    imbalanced-learn==0.11.0 \
    feature-engine==1.6.2 \
    \
    # Procesamiento de texto
    nltk==3.8.1 \
    spacy==3.6.1 \
    textblob==0.17.1 \
    \
    # Procesamiento de imágenes
    opencv-python==4.8.0.76 \
    Pillow==10.0.0 \
    imageio==2.31.1 \
    \
    # Manejo de datos
    openpyxl==3.1.2 \
    xlrd==2.0.1 \
    h5py==3.9.0 \
    tables==3.8.0 \
    \
    # Utilidades adicionales
    tqdm==4.65.0 \
    joblib==1.3.2 \
    requests==2.31.0 \
    beautifulsoup4==4.12.2 \
    \
    # Jupyter extensions
    jupyterlab-git==0.41.0 \
    nbconvert==7.7.3

# Instalar modelos de spaCy
RUN python -m spacy download en_core_web_sm

# Crear directorios para notebooks y datos
RUN mkdir -p /home/jovyan/work/notebooks \
    && mkdir -p /home/jovyan/work/data \
    && mkdir -p /home/jovyan/work/models \
    && mkdir -p /home/jovyan/work/scripts

# Copiar notebooks de ejemplo
COPY notebooks/ /home/jovyan/work/notebooks/
COPY requirements.txt /home/jovyan/work/

# Configurar Jupyter
RUN jupyter lab --generate-config

# Configuraciones adicionales de Jupyter
RUN echo "c.ServerApp.token = ''" >> /home/jovyan/.jupyter/jupyter_lab_config.py \
    && echo "c.ServerApp.password = ''" >> /home/jovyan/.jupyter/jupyter_lab_config.py \
    && echo "c.ServerApp.open_browser = False" >> /home/jovyan/.jupyter/jupyter_lab_config.py \
    && echo "c.ServerApp.ip = '0.0.0.0'" >> /home/jovyan/.jupyter/jupyter_lab_config.py \
    && echo "c.ServerApp.port = 8888" >> /home/jovyan/.jupyter/jupyter_lab_config.py

# Exponer el puerto de Jupyter
EXPOSE 8888

# Variables de entorno
ENV JUPYTER_ENABLE_LAB=yes
ENV PYTHONPATH=/home/jovyan/work

# Punto de entrada
CMD ["start-notebook.sh", "--NotebookApp.token=''", "--NotebookApp.password=''"]
