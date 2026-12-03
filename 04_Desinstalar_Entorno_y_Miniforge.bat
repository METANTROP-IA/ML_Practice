@echo off
setlocal

REM Guarda la página de códigos actual y cambia a UTF-8 para que se vean los acentos
for /f "tokens=2 delims=:." %%a in ('chcp') do set "CP_ORIGINAL=%%a"
chcp 65001 >nul

title Desinstalar entorno y Miniforge - HCIA-AI

REM ===================================================================
REM  DESINSTALAR ENTORNO Y MINIFORGE - HCIA-AI
REM  1. Detiene Jupyter Notebook si está en ejecución.
REM  2. Borra el entorno de laboratorio (pide confirmación).
REM  3. Desinstala Miniforge (pide confirmación). Esto borra TODOS
REM     los entornos de Miniforge, no solo el del laboratorio.
REM ===================================================================

REM Nombre del entorno
set "ENV_NAME=entorno_hcia_ai"

echo.
echo  Este programa borra el entorno %ENV_NAME% y desinstala Miniforge.
echo  Antes de cada paso te pedirá confirmación.

REM -------------------------------------------------------------------
REM  Activar conda en esta ventana
REM  Si Miniforge no está instalado, no hay nada que desinstalar.
REM -------------------------------------------------------------------
set "MF=%USERPROFILE%\miniforge3"
if not exist "%MF%\Scripts\activate.bat" set "MF=%ProgramData%\miniforge3"
if not exist "%MF%\Scripts\activate.bat" (
    echo.
    echo Miniforge no está instalado. No hay nada que desinstalar.
    goto :fin
)
call "%MF%\Scripts\activate.bat" "%MF%"

REM -------------------------------------------------------------------
REM  Paso 1. Detener Jupyter Notebook
REM  Si Jupyter sigue abierto, el entorno no se puede borrar.
REM -------------------------------------------------------------------
echo.
echo ===== Paso 1. Detener Jupyter Notebook =====
call conda env list | findstr /I /R /C:"^%ENV_NAME% " >nul
if errorlevel 1 (
    echo El entorno %ENV_NAME% no existe. Se omite este paso.
    goto :paso_miniforge
)
call conda activate %ENV_NAME%
python -c "from jupyter_server.serverapp import list_running_servers as l, shutdown_server as d; s = list(l()); r = [d(x) for x in s]; [print('  ', x['url'], 'detenido' if ok else 'no respondio') for x, ok in zip(s, r)]; raise SystemExit(3 if not s else (0 if all(r) else 4))"
if errorlevel 4 (
    echo Algún Jupyter no respondió. Ciérralo desde su ventana con Ctrl + C
    echo y vuelve a ejecutar este archivo.
    goto :error
)
if errorlevel 3 echo No había ningún Jupyter Notebook en ejecución.
call conda deactivate

REM -------------------------------------------------------------------
REM  Paso 2. Borrar el entorno del laboratorio
REM -------------------------------------------------------------------
echo.
echo ===== Paso 2. Borrar el entorno %ENV_NAME% =====
choice /C SN /M "¿Borrar el entorno %ENV_NAME%"
if errorlevel 2 goto :paso_miniforge
call conda env remove -n %ENV_NAME% -y
if errorlevel 1 goto :error
echo Entorno %ENV_NAME% borrado.

:paso_miniforge
REM -------------------------------------------------------------------
REM  Paso 3. Desinstalar Miniforge
REM  Muestra los entornos que quedan, porque también se borrarán.
REM -------------------------------------------------------------------
echo.
echo ===== Paso 3. Desinstalar Miniforge =====
echo Entornos que hay en Miniforge:
call conda env list
echo ATENCIÓN: desinstalar Miniforge borra TODOS los entornos de la lista.
choice /C SN /M "¿Desinstalar Miniforge"
if errorlevel 2 goto :fin
call conda deactivate

REM Desinstalar con winget; si winget no lo encuentra, se usa el desinstalador de Miniforge
winget uninstall -e --id CondaForge.Miniforge3 --silent --accept-source-agreements
if errorlevel 1 (
    echo winget no pudo desinstalarlo. Se usará el desinstalador de Miniforge.
    if exist "%MF%\Uninstall-Miniforge3.exe" start "" "%MF%\Uninstall-Miniforge3.exe" /S
)

REM El desinstalador sigue trabajando en segundo plano: se espera hasta 4 minutos
echo Esperando a que termine la desinstalación...
for /l %%i in (1,1,120) do (
    if not exist "%MF%\python.exe" goto :miniforge_borrado
    timeout /t 2 /nobreak >nul
)
echo No se pudo confirmar que Miniforge se haya desinstalado.
echo Revisa en Configuración, Aplicaciones, Aplicaciones instaladas.
goto :error

:miniforge_borrado
REM Borra los archivos que el desinstalador haya dejado en la carpeta
if exist "%MF%" rmdir /s /q "%MF%" 2>nul
echo Miniforge se desinstaló.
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

:fin
set "CODIGO=0"

:salir
echo.
echo Presiona cualquier tecla para cerrar . . .
pause >nul
REM Restaura la página de códigos original de la consola
chcp %CP_ORIGINAL% >nul
exit /b %CODIGO%
