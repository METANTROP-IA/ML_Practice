# ML Practice: Laboratorio de Machine Learning (HCIA-AI)

Cuaderno de Jupyter con los cinco experimentos de la guía *Machine Learning Lab Guide* de Huawei **HCIA-AI V4.0**: regresión lineal, regresión lineal con descenso de gradiente, regresión logística, árbol de decisión y K-means. Incluye los datos y scripts `.bat` para instalar el entorno en Windows con doble clic.

## Instalación (Windows 10/11)

1. Instala Git, abre una terminal nueva y clona el repositorio:

   ```
   winget install -e --id Git.Git
   git clone https://github.com/METANTROP-IA/ML_Practice.git
   ```

   También puedes descargarlo con **Code > Download ZIP**.

2. Haz doble clic en `01_Instalar_Entorno.bat`. Instala Miniforge, crea el entorno `entorno_hcia_ai` con Python 3.10, instala las librerías y abre Jupyter Notebook.

3. Abre `ML.ipynb` y ejecuta **Run > Run All Cells**.

## Uso

| Archivo | Qué hace |
|---|---|
| `03_Iniciar_Jupyter.bat` | Abre Jupyter Notebook en la carpeta del repositorio |
| `02_Detener_Jupyter.bat` | Cierra Jupyter Notebook (guarda tus cuadernos antes) |
| `04_Desinstalar_Entorno_y_Miniforge.bat` | Borra el entorno y desinstala Miniforge, junto con **todos** sus entornos |

Mantén los `.bat`, `ML.ipynb` y la carpeta `ML` juntos: el cuaderno lee los datos de `ML/`.

## Instalación manual (Linux, macOS)

Con [Miniforge](https://github.com/conda-forge/miniforge) instalado, desde la carpeta del repositorio:

```bash
conda create -n entorno_hcia_ai python=3.10 -y
conda activate entorno_hcia_ai
pip install matplotlib scikit-learn numpy pandas pydotplus easydict
conda install python-graphviz jupyter notebook -y
jupyter notebook
```

## Créditos

Los experimentos y los datos provienen de la guía *HCIA-AI V4.0 Machine Learning Lab Guide* de Huawei Technologies Co., Ltd., a quien pertenecen los derechos de ese material.
