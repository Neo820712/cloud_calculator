@echo off
if "%~1"==":open-browser" goto open_browser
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
start "" /b cmd /c ""%~f0" :open-browser"
uv run --frozen python src\app.py
pause
exit /b

:open_browser
rem Abre o navegador somente quando o servidor responder (ate ~90 s).
for /l %%i in (1,1,90) do (
    curl -s -o nul --max-time 2 http://localhost:5000 && (
        start "" http://localhost:5000
        exit /b 0
    )
    ping -n 2 127.0.0.1 >nul
)
exit /b 1
