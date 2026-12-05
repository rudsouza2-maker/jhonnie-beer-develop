@echo off
setlocal
cd /d "%~dp0"
echo ========================================
echo   JHONNIE BEER 3.2.7 - BUILD WINDOWS
echo ========================================
where node >nul 2>nul || (echo Node.js 22 nao encontrado.& pause & exit /b 1)
where npm >nul 2>nul || (echo npm nao encontrado.& pause & exit /b 1)
where python >nul 2>nul || (echo Python nao encontrado.& pause & exit /b 1)
echo [1/5] Instalando dependencias...
npm ci || goto :error
echo [2/5] Gerando icone a partir da logo oficial...
python -m pip install --user pillow || goto :error
python tools\generate-icon.py || goto :error
echo [3/5] Executando testes de integracao...
npm run test:integration || goto :error
echo [4/5] Compilando interface...
npm run build || goto :error
echo [5/5] Gerando instalador Windows...
npx electron-builder --win nsis --x64 --publish never || goto :error
echo.
echo Build concluido. Confira a pasta release\.
pause
exit /b 0
:error
echo.
echo O build falhou. Confira a mensagem acima.
pause
exit /b 1
