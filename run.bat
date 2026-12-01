@echo off
cd /d "%~dp0"

where uv >nul 2>&1
if %errorlevel% neq 0 (
    echo ERRO: uv nao foi encontrado no PATH. Execute install.bat primeiro.
    pause
    exit /b 1
)

echo Preparando ambiente...
uv sync --frozen
if %errorlevel% neq 0 (
    echo ERRO ao preparar o ambiente.
    pause
    exit /b 1
)

echo ============================================
echo  Cloud Instance Verifier
echo  Acesse: http://localhost:5000
echo  Pressione Ctrl+C para parar
echo ============================================
echo.
start "" http://localhost:5000
uv run --frozen python src\app.py
pause
