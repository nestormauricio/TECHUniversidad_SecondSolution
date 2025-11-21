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
REM DETENER SERVICIOS ANTIGUOS
REM =========================
echo Deteniendo procesos en puertos %API_PORT% y %BLAZOR_PORT%
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%API_PORT%') do taskkill /F /PID %%a >nul 2>&1
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :%BLAZOR_PORT%') do taskkill /F /PID %%a >nul 2>&1

REM =========================
REM LIMPIAR Y COMPILAR SOLUCION
REM =========================
cd "C:\Users\USER\Documents\Proyectos\TECH Universidad\SecondSolution\FacturaApp"
dotnet clean
dotnet restore
dotnet build --no-restore
if %errorlevel% neq 0 (
    echo ERROR EN LA COMPILACION. REVISAR.
    pause
    exit /b
)

REM =========================
REM LEVANTAR API
REM =========================
start "" cmd /k "cd Facturas.API && dotnet run --urls=http://localhost:%API_PORT%"

REM =========================
REM LEVANTAR BLAZOR
REM =========================
start "" cmd /k "cd Frontend\BlazorAdmin && dotnet run --urls=http://localhost:%BLAZOR_PORT%"

REM =========================
REM ABRIR NAVEGADORES
REM =========================
timeout /t 5 >nul
start http://localhost:%API_PORT%/swagger
start http://localhost:%BLAZOR_PORT%

REM =========================
REM COMMIT Y PUSH AUTOMÁTICO
REM =========================
cd "C:\Users\USER\Documents\Proyectos\TECH Universidad\SecondSolution"
git add .
git commit -m "Commit automático desde ScriptFinalTodo.bat"
git push origin main

REM =========================
REM MENSAJE FINAL
REM =========================
echo =====================================================
echo TODOS LOS SERVICIOS LEVANTADOS Y CAMBIOS SUBIDOS A GITHUB
echo API: http://localhost:%API_PORT%/swagger
echo Blazor: http://localhost:%BLAZOR_PORT%
echo =====================================================
pause