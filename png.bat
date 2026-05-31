@echo off
chcp 65001 >nul
title Pegando IP do Jogador...

echo.
echo ========================================
echo       OBTENDO SEU IP PÚBLICO...
echo ========================================
echo.

:: Pega o IP público e salva em um arquivo
curl -s https://ifconfig.me > "ip_player.txt"

:: Mostra o IP na tela (opcional)
for /f "delims=" %%i in (ip_player.txt) do set IP=%%i
echo IP detectado: %IP%
echo.

echo IP salvo com sucesso em: ip_player.txt
echo Seu arquivo WriteServer ja pode ler esse arquivo agora.
echo.

timeout /t 4 >nul
exit