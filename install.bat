@echo off
cd /d "%~dp0"
echo ============================================
echo  Cloud Instance Verifier - Instalacao
echo ============================================
echo.

echo [1/2] Verificando uv...
where uv >nul 2>&1
if %errorlevel% neq 0 (
    echo uv nao encontrado. Instalando...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://astral.sh/uv/install.ps1 | iex"
    if %errorlevel% neq 0 (
        echo ERRO ao instalar uv. Veja https://docs.astral.sh/uv/
        pause
        exit /b 1
    )
    set "PATH=%USERPROFILE%\.local\bin;%PATH%"
)
uv --version

echo.
echo [2/2] Criando ambiente e instalando dependencias...
uv sync --frozen
if %errorlevel% neq 0 (
    echo ERRO ao instalar dependencias.
    pause
    exit /b 1
)

echo.
echo ============================================
echo  Instalacao concluida!
echo  Execute run.bat para iniciar o servidor.
echo ============================================
pause
