@echo off
echo =====================================
echo VALIDANDO ENTORNO DE DESARROLLO
echo =====================================

:: Validar .NET
dotnet --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: .NET SDK no encontrado. Instala desde https://dotnet.microsoft.com/download
    pause
    exit /b
) else (
    echo .NET SDK encontrado.
)

:: Validar Git
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git no encontrado. Instala desde https://git-scm.com/downloads
    pause
    exit /b
) else (
    echo Git encontrado.
)

echo =====================================
echo CREANDO ESTRUCTURA DE PROYECTO ELEMENTAL
echo =====================================

:: Carpeta raíz
set ROOT=FacturaApp
mkdir %ROOT%
cd %ROOT%

:: Backend mínimo
dotnet new webapi -n Facturas.API
dotnet new classlib -n Facturas.Application
dotnet new classlib -n Facturas.Domain

:: Frontend mínimo
mkdir Frontend
cd Frontend
dotnet new blazorserver -n BlazorAdmin
cd ..

:: Crear carpeta Controllers si no existe
mkdir Facturas.API\Controllers

:: Crear controlador básico
echo using Microsoft.AspNetCore.Mvc; > Facturas.API\Controllers\FacturaController.cs
echo. >> Facturas.API\Controllers\FacturaController.cs
echo namespace Facturas.API.Controllers >> Facturas.API\Controllers\FacturaController.cs
echo { >> Facturas.API\Controllers\FacturaController.cs
echo     [ApiController] >> Facturas.API\Controllers\FacturaController.cs
echo     [Route("[controller]")] >> Facturas.API\Controllers\FacturaController.cs
echo     public class FacturaController : ControllerBase >> Facturas.API\Controllers\FacturaController.cs
echo     { >> Facturas.API\Controllers\FacturaController.cs
echo         [HttpGet] >> Facturas.API\Controllers\FacturaController.cs
echo         public IActionResult Get() >> Facturas.API\Controllers\FacturaController.cs
echo         { >> Facturas.API\Controllers\FacturaController.cs
echo             return Ok(new { mensaje = "API elemental funcionando correctamente" }); >> Facturas.API\Controllers\FacturaController.cs
echo         } >> Facturas.API\Controllers\FacturaController.cs
echo     } >> Facturas.API\Controllers\FacturaController.cs
echo } >> Facturas.API\Controllers\FacturaController.cs

:: Crear README
echo # FacturaApp > README.md
echo Proyecto elemental inicial para aprender desarrollo backend y frontend > README.md

:: Crear .gitignore
echo bin/ > .gitignore
echo obj/ >> .gitignore
echo *.user >> .gitignore
echo *.vs >> .gitignore

:: Inicializar Git y primer commit
git init
git add .
git commit -m "Inicialización mínima del proyecto elemental con backend y frontend Blazor"

echo =====================================
echo PROYECTO ELEMENTAL CREADO CORRECTAMENTE
echo =====================================
pause