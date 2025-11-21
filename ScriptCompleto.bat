@echo off
REM =====================================================
REM SCRIPT FINAL FACTURA APP - TODO AUTOMÁTICO PARA NOVATO
REM =====================================================

REM =========================
REM PUERTOS PREDEFINIDOS
REM =========================
set API_PORT=5143
set BLAZOR_PORT=5093

REM =========================
REM RUTA COMPLETA DEL PROYECTO
REM =========================
set BASE_DIR="C:\Users\USER\Documents\Proyectos\TECH Universidad\SecondSolution"
set SOLUTION="%BASE_DIR%\SecondSolution.sln"
set API_DIR="%BASE_DIR%\FacturaApp\Facturas.API"
set BLAZOR_DIR="%BASE_DIR%\FacturaApp\Frontend\BlazorAdmin"

REM =========================
REM DETENER SERVICIOS ANTIGUOS
REM =========================
echo Deteniendo procesos en puertos %API_PORT% y %BLAZOR_PORT%
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%API_PORT%') do taskkill /F /PID %%a >nul 2>&1
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%BLAZOR_PORT%') do taskkill /F /PID %%a >nul 2>&1

REM =========================
REM LIMPIAR Y COMPILAR SOLUCION
REM =========================
echo =====================================================
echo LIMPIANDO Y COMPILANDO SOLUCION
echo =====================================================
dotnet clean %SOLUTION%
dotnet restore %SOLUTION%
dotnet build %SOLUTION% --no-restore
if %errorlevel% neq 0 (
    echo ERROR EN LA COMPILACION. REVISAR.
    pause
    exit /b
)

REM =========================
REM LEVANTAR API
REM =========================
echo =====================================================
echo LEVANTANDO API EN PUERTO %API_PORT%
echo =====================================================
start "" cmd /k "cd /d %API_DIR% && dotnet run --urls=http://localhost:%API_PORT%"

REM =========================
REM LEVANTAR BLAZOR
REM =========================
echo =====================================================
echo LEVANTANDO BLAZOR EN PUERTO %BLAZOR_PORT%
echo =====================================================
start "" cmd /k "cd /d %BLAZOR_DIR% && dotnet run --urls=http://localhost:%BLAZOR_PORT%"

REM =========================
REM ABRIR NAVEGADORES
REM =========================
timeout /t 5 >nul
start http://localhost:%API_PORT%/swagger
start http://localhost:%BLAZOR_PORT%

REM =========================
REM RECORDATORIO GIT
REM =========================
echo =====================================================
echo RECUERDA HACER COMMIT EN GIT
echo 1️⃣ git status
echo 2️⃣ git add .
echo 3️⃣ git commit -m "Descripcion de lo que hiciste"
echo 4️⃣ git push (si corresponde)
echo =====================================================

echo =====================================================
echo TODOS LOS SERVICIOS LEVANTADOS:
echo API: http://localhost:%API_PORT%/swagger
echo Blazor: http://localhost:%BLAZOR_PORT%
echo =====================================================
pause






















@REM @echo off
@REM REM =====================================================
@REM REM SCRIPT FINAL FACTURA APP - TODO AUTOMÁTICO PARA NOVATO
@REM REM =====================================================

@REM REM =========================
@REM REM PUERTOS PREDEFINIDOS
@REM REM =========================
@REM set API_PORT=5143
@REM set BLAZOR_PORT=5093

@REM REM =========================
@REM REM DETENER SERVICIOS ANTIGUOS
@REM REM =========================
@REM echo Deteniendo procesos en puertos %API_PORT% y %BLAZOR_PORT%
@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%API_PORT%') do taskkill /F /PID %%a >nul 2>&1
@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%BLAZOR_PORT%') do taskkill /F /PID %%a >nul 2>&1

@REM REM =========================
@REM REM LIMPIAR Y COMPILAR SOLUCION
@REM REM =========================
@REM cd FacturaApp
@REM dotnet clean
@REM dotnet restore
@REM dotnet build --no-restore
@REM if %errorlevel% neq 0 (
@REM     echo ERROR EN LA COMPILACION. REVISAR.
@REM     pause
@REM     exit /b
@REM )

@REM REM =========================
@REM REM LEVANTAR API
@REM REM =========================
@REM start "" cmd /k "cd Facturas.API && dotnet run --urls=http://localhost:%API_PORT%"

@REM REM =========================
@REM REM LEVANTAR BLAZOR
@REM REM =========================
@REM start "" cmd /k "cd Frontend\BlazorAdmin && dotnet run --urls=http://localhost:%BLAZOR_PORT%"

@REM REM =========================
@REM REM ABRIR NAVEGADORES
@REM REM =========================
@REM timeout /t 5 >nul
@REM start http://localhost:%API_PORT%/swagger
@REM start http://localhost:%BLAZOR_PORT%

@REM REM =========================
@REM REM RECORDATORIO GIT
@REM REM =========================
@REM echo RECUERDA HACER COMMIT EN GIT
@REM echo 1️⃣ git status
@REM echo 2️⃣ git add .
@REM echo 3️⃣ git commit -m "Descripcion de lo que hiciste"
@REM echo 4️⃣ git push (si corresponde)

@REM echo =====================================================
@REM echo TODOS LOS SERVICIOS LEVANTADOS:
@REM echo API: http://localhost:%API_PORT%/swagger
@REM echo Blazor: http://localhost:%BLAZOR_PORT%
@REM echo =====================================================
@REM pause























@REM @echo off
@REM REM =====================================================
@REM REM SCRIPT FINAL FACTURA APP - TODO AUTOMÁTICO PARA NOVATO
@REM REM =====================================================

@REM REM =========================
@REM REM PUERTOS PREDEFINIDOS
@REM REM =========================
@REM set API_PORT=5143
@REM set BLAZOR_PORT=5093

@REM REM =========================
@REM REM DETENER SERVICIOS ANTIGUOS
@REM REM =========================
@REM echo Deteniendo procesos en puertos %API_PORT% y %BLAZOR_PORT%
@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%API_PORT%') do taskkill /F /PID %%a >nul 2>&1
@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%BLAZOR_PORT%') do taskkill /F /PID %%a >nul 2>&1

@REM REM =========================
@REM REM LIMPIAR Y COMPILAR SOLUCION
@REM REM =========================
@REM cd FacturaApp
@REM dotnet clean
@REM dotnet restore
@REM dotnet build --no-restore
@REM if %errorlevel% neq 0 (
@REM     echo ERROR EN LA COMPILACION. REVISAR.
@REM     pause
@REM     exit /b
@REM )

@REM REM =========================
@REM REM LEVANTAR API
@REM REM =========================
@REM start "" cmd /k "cd Facturas.API && dotnet run --urls=http://localhost:%API_PORT%"

@REM REM =========================
@REM REM LEVANTAR BLAZOR
@REM REM =========================
@REM start "" cmd /k "cd Frontend\BlazorAdmin && dotnet run --urls=http://localhost:%BLAZOR_PORT%"

@REM REM =========================
@REM REM ABRIR NAVEGADORES
@REM REM =========================
@REM timeout /t 5 >nul
@REM start http://localhost:%API_PORT%/swagger
@REM start http://localhost:%BLAZOR_PORT%

@REM REM =========================
@REM REM RECORDATORIO GIT
@REM REM =========================
@REM echo RECUERDA HACER COMMIT EN GIT
@REM echo 1️⃣ git status
@REM echo 2️⃣ git add .
@REM echo 3️⃣ git commit -m "Descripcion de lo que hiciste"
@REM echo 4️⃣ git push (si corresponde)

@REM echo =====================================================
@REM echo TODOS LOS SERVICIOS LEVANTADOS:
@REM echo API: http://localhost:%API_PORT%/swagger
@REM echo Blazor: http://localhost:%BLAZOR_PORT%
@REM echo =====================================================
@REM pause






















@REM @echo off
@REM REM =====================================================
@REM REM SCRIPT DEFINITIVO FINAL FACTURA APP
@REM REM TODO AUTOMÁTICO PARA NOVATO
@REM REM =====================================================

@REM REM =========================
@REM REM 0️⃣ PUERTOS PREDEFINIDOS
@REM REM =========================
@REM set API_PORT=5143
@REM set BLAZOR_PORT=5093

@REM REM =========================
@REM REM 1️⃣ DETENER SERVICIOS ANTIGUOS EN PUERTOS
@REM REM =========================
@REM echo =====================================================
@REM echo DETECTANDO Y DETENIENDO SERVICIOS EN PUERTOS
@REM echo =====================================================

@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%API_PORT%') do (
@REM     echo Matando proceso en puerto %API_PORT% con PID %%a
@REM     taskkill /F /PID %%a >nul 2>&1
@REM )

@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%BLAZOR_PORT%') do (
@REM     echo Matando proceso en puerto %BLAZOR_PORT% con PID %%a
@REM     taskkill /F /PID %%a >nul 2>&1
@REM )

@REM REM =========================
@REM REM 2️⃣ LIMPIAR Y COMPILAR SOLUCION
@REM REM =========================
@REM echo =====================================================
@REM echo LIMPIANDO Y COMPILANDO SOLUCION
@REM echo =====================================================
@REM cd FacturaApp
@REM dotnet clean
@REM dotnet restore
@REM dotnet build --no-restore
@REM if %errorlevel% neq 0 (
@REM     echo ERROR EN LA COMPILACION. REVISAR Y CORREGIR.
@REM     pause
@REM     exit /b
@REM )

@REM REM =========================
@REM REM 3️⃣ LEVANTAR API
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO API EN PUERTO %API_PORT%
@REM echo =====================================================
@REM start "" cmd /k "cd Facturas.API && dotnet run --urls=http://localhost:%API_PORT%"

@REM REM =========================
@REM REM 4️⃣ LEVANTAR BLAZOR
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO BLAZOR EN PUERTO %BLAZOR_PORT%
@REM echo =====================================================
@REM start "" cmd /k "cd Frontend\BlazorAdmin && dotnet run --urls=http://localhost:%BLAZOR_PORT%"

@REM REM =========================
@REM REM 5️⃣ ABRIR NAVEGADORES AUTOMÁTICAMENTE
@REM REM =========================
@REM timeout /t 5 >nul
@REM echo Abriendo navegadores...
@REM start http://localhost:%API_PORT%/swagger
@REM start http://localhost:%BLAZOR_PORT%

@REM REM =========================
@REM REM 6️⃣ RECORDATORIO GIT
@REM REM =========================
@REM echo =====================================================
@REM echo RECUERDA HACER COMMIT EN GIT
@REM echo 1️⃣ git status
@REM echo 2️⃣ git add .
@REM echo 3️⃣ git commit -m "Descripcion de lo que hiciste"
@REM echo 4️⃣ git push (si corresponde)
@REM echo =====================================================

@REM echo =====================================================
@REM echo TODOS LOS SERVICIOS LEVANTADOS:
@REM echo API: http://localhost:%API_PORT%/swagger
@REM echo Blazor: http://localhost:%BLAZOR_PORT%
@REM echo =====================================================
@REM pause






















@REM @echo off
@REM REM =====================================================
@REM REM SCRIPT DEFINITIVO FINAL FACTURA APP
@REM REM TODO AUTOMÁTICO PARA NOVATO
@REM REM =====================================================

@REM REM =========================
@REM REM 0️⃣ PUERTOS PREDEFINIDOS
@REM REM =========================
@REM set API_PORT=5143
@REM set BLAZOR_PORT=5093

@REM REM =========================
@REM REM 1️⃣ DETENER SERVICIOS ANTIGUOS EN PUERTOS
@REM REM =========================
@REM echo =====================================================
@REM echo DETECTANDO Y DETENIENDO SERVICIOS EN PUERTOS
@REM echo =====================================================

@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%API_PORT%') do (
@REM     echo Matando proceso en puerto %API_PORT% con PID %%a
@REM     taskkill /F /PID %%a >nul 2>&1
@REM )

@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%BLAZOR_PORT%') do (
@REM     echo Matando proceso en puerto %BLAZOR_PORT% con PID %%a
@REM     taskkill /F /PID %%a >nul 2>&1
@REM )

@REM REM =========================
@REM REM 2️⃣ LIMPIAR Y COMPILAR SOLUCION
@REM REM =========================
@REM echo =====================================================
@REM echo LIMPIANDO Y COMPILANDO SOLUCION
@REM echo =====================================================
@REM cd FacturaApp
@REM dotnet clean
@REM dotnet restore
@REM dotnet build
@REM if %errorlevel% neq 0 (
@REM     echo ERROR EN LA COMPILACION. REVISAR Y CORREGIR.
@REM     pause
@REM     exit /b
@REM )

@REM REM =========================
@REM REM 3️⃣ LEVANTAR API
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO API EN PUERTO %API_PORT%
@REM echo =====================================================
@REM start cmd /k "cd Facturas.API && dotnet run --urls=http://localhost:%API_PORT%"

@REM REM =========================
@REM REM 4️⃣ LEVANTAR BLAZOR
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO BLAZOR EN PUERTO %BLAZOR_PORT%
@REM echo =====================================================
@REM start cmd /k "cd Frontend\BlazorAdmin && dotnet run --urls=http://localhost:%BLAZOR_PORT%"

@REM REM =========================
@REM REM 5️⃣ ABRIR NAVEGADORES AUTOMÁTICAMENTE
@REM REM =========================
@REM timeout /t 5 >nul
@REM echo Abriendo navegadores...
@REM start http://localhost:%API_PORT%/swagger
@REM start http://localhost:%BLAZOR_PORT%

@REM REM =========================
@REM REM 6️⃣ RECORDATORIO GIT
@REM REM =========================
@REM echo =====================================================
@REM echo RECUERDA HACER COMMIT EN GIT
@REM echo 1️⃣ git status
@REM echo 2️⃣ git add .
@REM echo 3️⃣ git commit -m "Descripcion de lo que hiciste"
@REM echo 4️⃣ git push (si corresponde)
@REM echo =====================================================

@REM echo =====================================================
@REM echo TODOS LOS SERVICIOS LEVANTADOS:
@REM echo API: http://localhost:%API_PORT%/swagger
@REM echo Blazor: http://localhost:%BLAZOR_PORT%
@REM echo =====================================================
@REM pause























@REM @echo off
@REM REM =====================================================
@REM REM SCRIPT DEFINITIVO FACTURA APP
@REM REM NOVATO-FRIENDLY, TODO AUTOMÁTICO
@REM REM - Detiene servicios antiguos
@REM REM - Detecta y libera puertos ocupados
@REM REM - Limpia y compila solución
@REM REM - Levanta API y Blazor
@REM REM - Recordatorio commits GIT
@REM REM =====================================================

@REM REM =========================
@REM REM 0️⃣ PUERTOS PREDEFINIDOS
@REM REM =========================
@REM set API_PORT=5143
@REM set BLAZOR_PORT=5093

@REM REM =========================
@REM REM 1️⃣ DETENER SERVICIOS ANTIGUOS EN PUERTOS
@REM REM =========================
@REM echo =====================================================
@REM echo DETECTANDO Y DETENIENDO SERVICIOS EN PUERTOS
@REM echo =====================================================

@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%API_PORT%') do (
@REM     echo Matando proceso en puerto %API_PORT% con PID %%a
@REM     taskkill /F /PID %%a >nul 2>&1
@REM )

@REM for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%BLAZOR_PORT%') do (
@REM     echo Matando proceso en puerto %BLAZOR_PORT% con PID %%a
@REM     taskkill /F /PID %%a >nul 2>&1
@REM )

@REM REM =========================
@REM REM 2️⃣ LIMPIAR Y COMPILAR SOLUCION
@REM REM =========================
@REM echo =====================================================
@REM echo LIMPIANDO Y COMPILANDO SOLUCION
@REM echo =====================================================
@REM cd FacturaApp
@REM dotnet clean
@REM dotnet restore
@REM dotnet build
@REM if %errorlevel% neq 0 (
@REM     echo ERROR EN LA COMPILACION. REVISAR Y CORREGIR.
@REM     pause
@REM     exit /b
@REM )

@REM REM =========================
@REM REM 3️⃣ LEVANTAR API
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO API EN PUERTO %API_PORT%
@REM echo =====================================================
@REM start cmd /k "cd Facturas.API && dotnet run --urls=http://localhost:%API_PORT%"

@REM REM =========================
@REM REM 4️⃣ LEVANTAR BLAZOR
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO BLAZOR EN PUERTO %BLAZOR_PORT%
@REM echo =====================================================
@REM start cmd /k "cd Frontend\BlazorAdmin && dotnet run --urls=http://localhost:%BLAZOR_PORT%"

@REM REM =========================
@REM REM 5️⃣ RECORDATORIO GIT
@REM REM =========================
@REM echo =====================================================
@REM echo RECUERDA HACER COMMIT EN GIT
@REM echo 1️⃣ git status
@REM echo 2️⃣ git add .
@REM echo 3️⃣ git commit -m "Descripcion de lo que hiciste"
@REM echo 4️⃣ git push (si corresponde)
@REM echo =====================================================

@REM REM =========================
@REM REM 6️⃣ MENSAJE FINAL
@REM REM =========================
@REM echo =====================================================
@REM echo TODOS LOS SERVICIOS LEVANTADOS:
@REM echo API: http://localhost:%API_PORT%
@REM echo Blazor: http://localhost:%BLAZOR_PORT%
@REM echo =====================================================
@REM pause























@REM @echo off
@REM REM =====================================================
@REM REM SCRIPT COMPLETO PARA FACTURA APP
@REM REM NOVATO-FRIENDLY
@REM REM - Detiene servicios antiguos
@REM REM - Compila toda la solución
@REM REM - Levanta API y Blazor en terminales separadas
@REM REM - Recordatorio de commits
@REM REM =====================================================

@REM REM =========================
@REM REM 0️⃣ DETENER SERVICIOS ANTIGUOS
@REM REM =========================
@REM echo =====================================================
@REM echo DETENIENDO TODOS LOS SERVICIOS
@REM echo =====================================================
@REM echo Si no hay servicios corriendo, presiona ENTER para continuar
@REM echo Presiona Ctrl+C si algún servicio se queda activo
@REM pause

@REM REM =========================
@REM REM 1️⃣ LIMPIAR Y COMPILAR
@REM REM =========================
@REM echo =====================================================
@REM echo LIMPIANDO Y COMPILANDO LA SOLUCION
@REM echo =====================================================
@REM cd FacturaApp
@REM dotnet clean
@REM dotnet restore
@REM dotnet build
@REM if %errorlevel% neq 0 (
@REM     echo ERROR EN LA COMPILACION. REVISAR Y CORREGIR.
@REM     pause
@REM     exit /b
@REM )

@REM REM =========================
@REM REM 2️⃣ LEVANTAR API
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO LA API
@REM echo =====================================================
@REM REM Abrimos una nueva terminal para la API
@REM start cmd /k "cd Facturas.API && dotnet run"

@REM REM =========================
@REM REM 3️⃣ LEVANTAR BLazor
@REM REM =========================
@REM echo =====================================================
@REM echo LEVANTANDO BLazor
@REM echo =====================================================
@REM REM Abrimos otra terminal para Blazor
@REM start cmd /k "cd Frontend\BlazorAdmin && dotnet run"

@REM REM =========================
@REM REM 4️⃣ RECORDATORIO DE GIT
@REM REM =========================
@REM echo =====================================================
@REM echo RECUERDA HACER COMMIT EN GIT
@REM echo 1️⃣ git status
@REM echo 2️⃣ git add .
@REM echo 3️⃣ git commit -m "Descripcion de lo que hiciste"
@REM echo 4️⃣ git push (si corresponde)
@REM echo =====================================================
@REM pause

@REM echo =====================================================
@REM echo TODOS LOS SERVICIOS LEVANTADOS. ABRE TU NAVEGADOR:
@REM echo API: http://localhost:5143
@REM echo Blazor: http://localhost:5093
@REM echo =====================================================
@REM pause




















@REM @echo off
@REM REM =====================================================
@REM REM SCRIPT DE ARRANQUE SEGURO PARA FACTURA APP
@REM REM - Detiene servicios antiguos
@REM REM - Compila todo
@REM REM - Levanta API
@REM REM - Levanta Blazor
@REM REM - Recordatorio de commits
@REM REM =====================================================

@REM echo ===============================
@REM echo DETENIENDO TODOS LOS SERVICIOS
@REM echo ===============================
@REM echo (Si no hay servicios corriendo, no pasa nada)
@REM echo Presiona Ctrl+C si se queda colgado para detener cualquier servicio activo
@REM pause

@REM REM =========================
@REM REM 1️⃣ COMPILAR LA SOLUCIÓN
@REM REM =========================
@REM echo ===============================
@REM echo COMPILANDO LA SOLUCION COMPLETA
@REM echo ===============================
@REM cd ..
@REM dotnet restore
@REM dotnet build
@REM if %errorlevel% neq 0 (
@REM     echo ERROR EN LA COMPILACION. REVISAR Y CORREGIR.
@REM     pause
@REM     exit /b
@REM )

@REM REM =========================
@REM REM 2️⃣ LEVANTAR API
@REM REM =========================
@REM echo ===============================
@REM echo LEVANTANDO LA API
@REM echo ===============================
@REM cd FacturaApp\Facturas.API
@REM echo Ejecuta la API en este terminal.
@REM echo Abre otra terminal para levantar Blazor.
@REM dotnet run
@REM echo La API se levanto correctamente. Abre http://localhost:5143/ en tu navegador.
@REM pause

@REM REM =========================
@REM REM 3️⃣ LEVANTAR BLazor
@REM REM =========================
@REM echo ===============================
@REM echo LEVANTANDO BLazor
@REM echo ===============================
@REM cd ..\Frontend\BlazorAdmin
@REM dotnet run
@REM echo Blazor levantado. Abre http://localhost:5093/ en tu navegador.
@REM pause

@REM REM =========================
@REM REM 4️⃣ RECORDATORIO DE GIT
@REM REM =========================
@REM echo ===============================
@REM echo RECUERDA HACER COMMIT EN GIT
@REM echo git add .
@REM echo git commit -m "Descripcion de lo que hiciste"
@REM echo ===============================
@REM pause

@REM echo TERMINADO. TODO LEVANTADO CORRECTAMENTE.
@REM pause