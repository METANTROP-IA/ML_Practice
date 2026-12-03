@echo off
setlocal

REM Guarda la página de códigos actual y cambia a UTF-8 para que se vean los acentos
for /f "tokens=2 delims=:." %%a in ('chcp') do set "CP_ORIGINAL=%%a"
chcp 65001 >nul

title Instalación del entorno de laboratorio - HCIA-AI

REM ===================================================================
REM  INSTALACIÓN DEL ENTORNO DE LABORATORIO - HCIA-AI
REM  Ejecuta en orden los comandos de instalación del entorno.
REM
REM  Uso: coloca este archivo, junto con los demás .bat, en la carpeta
REM  del cuaderno de la guía y haz doble clic. Al final se abre
REM  Jupyter Notebook en esa carpeta.
REM
REM  Después, para trabajar usa Iniciar_Jupyter.bat y Detener_Jupyter.bat.
REM ===================================================================

REM Nombre del entorno y versión de Python
set "ENV_NAME=entorno_hcia_ai"
set "PY_VERSION=3.10"

REM -------------------------------------------------------------------
REM  Instalar Miniforge
REM  Si ya está instalado, winget solo lo avisa y el script continúa.
REM -------------------------------------------------------------------
echo.
echo ===== Instalar Miniforge =====
winget install -e --id CondaForge.Miniforge3 --scope user --accept-package-agreements --accept-source-agreements

REM -------------------------------------------------------------------
REM  Activar conda en esta ventana
REM  Equivale a abrir "Miniforge Prompt" desde Inicio.
REM -------------------------------------------------------------------
echo.
echo ===== Activar conda en esta ventana =====
set "MF=%USERPROFILE%\miniforge3"
if not exist "%MF%\Scripts\activate.bat" set "MF=%ProgramData%\miniforge3"
if not exist "%MF%\Scripts\activate.bat" (
    echo ERROR: no se encontró Miniforge.
    echo Cierra esta ventana y vuelve a ejecutar este archivo.
    goto :error
)
call "%MF%\Scripts\activate.bat" "%MF%"

REM -------------------------------------------------------------------
REM  Crear un entorno con Python 3.10
REM  Si el entorno ya existe con Python 3.10, se usa el que está.
REM  Si existe con otra versión, por ejemplo 3.7, pregunta si se borra
REM  para crearlo de nuevo.
REM -------------------------------------------------------------------
echo.
echo ===== Crear el entorno %ENV_NAME% con Python %PY_VERSION% =====
call conda env list | findstr /I /R /C:"^%ENV_NAME% " >nul
if errorlevel 1 goto :crear_entorno

call conda run -n %ENV_NAME% python --version | findstr /L /C:"Python %PY_VERSION%." >nul
if not errorlevel 1 (
    echo El entorno %ENV_NAME% ya existe con Python %PY_VERSION%. Se usará el que está.
    goto :entorno_listo
)

echo El entorno %ENV_NAME% ya existe, pero tiene otra versión de Python.
choice /C SN /M "¿Borrarlo y crearlo de nuevo con Python %PY_VERSION%"
if errorlevel 2 goto :cancelado
call conda env remove -n %ENV_NAME% -y
if errorlevel 1 goto :error

:crear_entorno
call conda create -n %ENV_NAME% python=%PY_VERSION% -y
if errorlevel 1 goto :error

:entorno_listo

REM -------------------------------------------------------------------
REM  Ver todos los entornos
REM -------------------------------------------------------------------
echo.
echo ===== Entornos disponibles =====
call conda env list

REM -------------------------------------------------------------------
REM  Activar el entorno
REM -------------------------------------------------------------------
echo.
echo ===== Activar el entorno %ENV_NAME% =====
call conda activate %ENV_NAME%
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Verificar la versión de Python
REM -------------------------------------------------------------------
echo.
echo ===== Versión de Python =====
python --version

REM -------------------------------------------------------------------
REM  Instalar paquetes de Python (con el entorno activado)
REM -------------------------------------------------------------------
echo.
echo ===== Instalar paquetes de Python =====
pip install matplotlib
if errorlevel 1 goto :error
pip install scikit-learn
if errorlevel 1 goto :error
pip install numpy
if errorlevel 1 goto :error
pip install pandas
if errorlevel 1 goto :error
pip install pydotplus
if errorlevel 1 goto :error
REM python-graphviz también instala el programa Graphviz, que pydotplus necesita
call conda install python-graphviz -y
if errorlevel 1 goto :error
pip install easydict
if errorlevel 1 goto :error

REM -------------------------------------------------------------------
REM  Instalar y ejecutar Jupyter Notebook
REM -------------------------------------------------------------------
echo.
echo ===== Instalar Jupyter Notebook =====
call conda install jupyter notebook -y
if errorlevel 1 goto :error

echo.
echo ===== Ejecutar Jupyter Notebook =====
echo Se abrirá en el navegador. No cierres esta ventana mientras uses Jupyter.
echo Para detenerlo, ejecuta Detener_Jupyter.bat o presiona Ctrl + C aquí.
echo Si Windows pregunta si quieres terminar el trabajo por lotes, contesta N.
cd /d "%~dp0"
jupyter notebook
goto :fin

REM -------------------------------------------------------------------
REM  Mensajes de salida
REM -------------------------------------------------------------------
:error
echo.
echo *******************************************************
echo  Ocurrió un error. Revisa los mensajes de arriba.
echo *******************************************************
set "CODIGO=1"
goto :salir

:cancelado
echo.
echo Instalación cancelada. El entorno no se modificó.
set "CODIGO=1"
goto :salir

:fin
REM Desactivar el entorno
call conda deactivate
echo.
echo Listo.
set "CODIGO=0"

:salir
echo.
echo Presiona cualquier tecla para cerrar . . .
pause >nul
REM Restaura la página de códigos original de la consola
chcp %CP_ORIGINAL% >nul
exit /b %CODIGO%
