# ML Practice: Laboratorio de Machine Learning (HCIA-AI)

Cuaderno de Jupyter con los cinco experimentos de la guía *Machine Learning Lab Guide* de la certificación Huawei **HCIA-AI V4.0**, junto con los datos que usan y scripts `.bat` para instalar y manejar el entorno en Windows con doble clic.

## Contenido del repositorio

```
ML_Practice/
├── 01_Instalar_Entorno.bat                  Instala Miniforge, el entorno y las librerías
├── 02_Detener_Jupyter.bat                   Detiene Jupyter Notebook
├── 03_Iniciar_Jupyter.bat                   Abre Jupyter Notebook en esta carpeta
├── 04_Desinstalar_Entorno_y_Miniforge.bat   Borra el entorno y desinstala Miniforge
├── ML.ipynb                                 Cuaderno con los experimentos
└── ML/
    ├── 02/
    │   └── lr2_data.txt                     Datos del experimento 2
    └── tennis.txt                           Datos del experimento 4
```

## Experimentos

| # | Sección en `ML.ipynb` | Qué hace | Datos |
|---|---|---|---|
| 1 | Linear Regression | Regresión lineal con scikit-learn para predecir el precio de una casa según su área | Definidos en el código |
| 2 | Linear Regression Implementation (Expansion Experiment) | Regresión lineal desde cero con numpy y descenso de gradiente | `ML/02/lr2_data.txt` |
| 3 | Logistic Regression | Clasificación con regresión logística: decidir si se renta una habitación según su precio y área | Definidos en el código |
| 4 | Decision Tree | Árbol de decisión que predice si el clima es bueno para jugar tenis; guarda el árbol en `tennis.pdf` | `ML/tennis.txt` |
| 5 | K-means Algorithm Implementation | Agrupamiento con K-means en 3 y 4 grupos | Generados con `make_blobs` |

## Requisitos

- Windows 10 u 11 con **winget** (viene incluido en Windows 11; en Windows 10 se instala con "App Installer" desde Microsoft Store).
- Conexión a internet durante la instalación.

El cuaderno funciona en cualquier sistema con Python 3.10; los scripts `.bat` solo son para Windows. Para Linux o macOS, sigue la [instalación manual](#instalación-manual).

## Inicio rápido (Windows)

1. Descarga el repositorio con **Code > Download ZIP** y descomprímelo, o clónalo:

   ```
   git clone https://github.com/METANTROP-IA/ML_Practice.git
   ```

2. Haz doble clic en **`01_Instalar_Entorno.bat`**. Hace lo siguiente:
   - Instala Miniforge si no lo tienes.
   - Crea el entorno `entorno_hcia_ai` con Python 3.10.
   - Instala las librerías y Jupyter Notebook.
   - Al terminar, abre Jupyter Notebook en el navegador.

   Si ya tienes un entorno `entorno_hcia_ai` con otra versión de Python, te pregunta si quieres borrarlo y crearlo de nuevo.

3. En Jupyter, abre `ML.ipynb` y ejecuta todo con **Run > Run All Cells**.

Los `.bat` deben quedarse en la misma carpeta que `ML.ipynb` y la carpeta `ML`, porque el cuaderno busca los datos ahí.

### Uso diario

| Para... | Ejecuta |
|---|---|
| Abrir Jupyter Notebook | `03_Iniciar_Jupyter.bat` |
| Cerrar Jupyter Notebook | `02_Detener_Jupyter.bat` (guarda tus cuadernos antes) |

La ventana de `03_Iniciar_Jupyter.bat` debe quedarse abierta mientras usas Jupyter. También puedes cerrarlo con **Ctrl + C** en esa ventana; si Windows pregunta si quieres terminar el trabajo por lotes, contesta **N**.

### Desinstalar

`04_Desinstalar_Entorno_y_Miniforge.bat` detiene Jupyter, borra el entorno `entorno_hcia_ai` y desinstala Miniforge. Pide confirmación antes de cada paso.

> **Atención:** desinstalar Miniforge borra **todos** sus entornos, no solo el de este laboratorio. Si usas otros entornos, contesta **N** cuando pregunte si desinstalar Miniforge.

## Instalación manual

En Linux, macOS, o en Windows desde **Miniforge Prompt**, con [Miniforge](https://github.com/conda-forge/miniforge) ya instalado:

```bash
conda create -n entorno_hcia_ai python=3.10 -y
conda activate entorno_hcia_ai

pip install matplotlib scikit-learn numpy pandas pydotplus easydict
conda install python-graphviz -y
conda install jupyter notebook -y

jupyter notebook
```

Abre Jupyter desde la carpeta del repositorio para que el cuaderno encuentre la carpeta `ML`.

### Librerías

| Librería | Para qué se usa |
|---|---|
| numpy | Arreglos y operaciones con matrices |
| pandas | Leer `tennis.txt` y convertir categorías a números |
| matplotlib | Gráficas |
| scikit-learn | Regresión lineal y logística, árbol de decisión, K-means |
| pydotplus | Guardar el árbol de decisión como PDF |
| python-graphviz | Instala Graphviz, el programa que dibuja el PDF del árbol |
| easydict | Diccionarios con acceso por atributo (`ML.ipynb` no la usa) |
| Jupyter Notebook | Abrir y ejecutar el cuaderno |

## Notas sobre los resultados

El cuaderno se probó con Python 3.10. Algunos resultados no salen exactamente como en la guía, que se escribió para Python 3.7:

- **Experimento 2:** aparece el aviso `color is redundantly defined`. Es normal; la guía indica que se puede ignorar.
- **Experimento 3:** la probabilidad predicha difiere de la guía en el quinto decimal, por cambios internos en las versiones nuevas de scikit-learn.
- **Experimento 4:** la guía espera `['N']`, pero el cuaderno da `['Y']`. pandas asigna los códigos a cada categoría en orden alfabético, así que el vector de prueba `[0,0,1,1]` significa *nublado, frío, humedad normal, viento débil*, y para ese caso el árbol predice `Y`. El caso que describe el comentario (*soleado, frío, humedad alta, viento fuerte*) es `[2,0,0,0]`, y para ese el árbol sí predice `['N']`.

  | Columna | Código 0 | Código 1 | Código 2 |
  |---|---|---|---|
  | Clima | cloudy | rain | sunny |
  | Temperatura | cold | hot | moderate |
  | Humedad | high | normal | |
  | Viento | strong | weak | |

- **Experimento 5:** los centroides de K-means son los mismos que en la guía, pero el número asignado a cada grupo puede cambiar, así que los colores de las gráficas pueden salir intercambiados.

## Solución de problemas

| Problema | Solución |
|---|---|
| `FileNotFoundError: ./ML/02/lr2_data.txt` o `./ML/tennis.txt` | Abre Jupyter desde la carpeta del repositorio. `03_Iniciar_Jupyter.bat` lo hace automáticamente. |
| `GraphViz's executables not found` | Falta Graphviz. Vuelve a ejecutar `01_Instalar_Entorno.bat`, o instala con `conda install python-graphviz -y`. |
| El instalador dice que no encuentra Miniforge | Cierra la ventana y vuelve a ejecutar `01_Instalar_Entorno.bat`. |

## Créditos

Los experimentos y los datos provienen de la guía *HCIA-AI V4.0 Machine Learning Lab Guide* de Huawei Technologies Co., Ltd. Los derechos sobre ese material pertenecen a Huawei. El dataset original se puede descargar desde la [página de la certificación](https://certification-data.obs.cn-north-4.myhuaweicloud.com/ENG/HCIA-AI/V4.0/Dataset.zip).
