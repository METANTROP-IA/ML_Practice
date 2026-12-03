# ML Practice: Laboratorio de Machine Learning (HCIA-AI)

Cuaderno de Jupyter con los cinco experimentos de la guía *Machine Learning Lab Guide* de Huawei **HCIA-AI V4.0**: regresión lineal, regresión lineal con descenso de gradiente, regresión logística, árbol de decisión y K-means. Incluye los datos y scripts `.bat` para instalar el entorno en Windows con doble clic.

## Instalación (Windows 10/11)

1. Instala Git, abre una terminal nueva y clona el repositorio:

   ```
   winget install -e --id Git.Git
   git clone https://github.com/METANTROP-IA/ML_Practice.git
   ```

2. Haz doble clic en `01_Instalar_Entorno.bat`. Instala Miniforge, crea el entorno `entorno_hcia_ai` con Python 3.10, instala las librerías y abre Jupyter Notebook.

3. Abre `ML.ipynb`.

## Uso

| Archivo | Qué hace |
|---|---|
| `03_Iniciar_Jupyter.bat` | Abre Jupyter Notebook en la carpeta del repositorio |
| `02_Detener_Jupyter.bat` | Cierra Jupyter Notebook (guarda tus cuadernos antes) |
| `04_Desinstalar_Entorno_y_Miniforge.bat` | Borra el entorno y desinstala Miniforge, junto con **todos** sus entornos |

Mantén los `.bat`, `ML.ipynb` y la carpeta `ML` juntos: el cuaderno lee los datos de `ML/`.

## Instalación manual (Linux, macOS)

#### Instalar Git
winget install -e --id Git.Git

#### Clonar Repositorio
git clone https://github.com/METANTROP-IA/ML_Practice

#### Instalar Miniforge (luego abre "Miniforge Prompt" desde Inicio)
winget install CondaForge.Miniforge3

#### Crear un entorno con Python 3.10
conda create -n entorno_hcia_ai python=3.10

#### Ver todos los entornos
conda env list

#### Activar el entorno
conda activate entorno_hcia_ai

#### Verificar version de Python
python --version

#### Instalar paquetes de Python (con el entorno activado)
pip install matplotlib
pip install scikit-learn
pip install numpy
pip install pandas
pip install pydotplus
conda install python-GraphViz
pip install easydict
pip install pandas

#### Instalar y ejecutar Jupyter Notebook
conda install jupyter notebook
jupyter notebook

#### Desactivar el entorno
conda deactivate

```

## Créditos

Los experimentos y los datos provienen de la guía *HCIA-AI V4.0 Machine Learning Lab Guide* de Huawei Technologies Co., Ltd., a quien pertenecen los derechos de ese material.
