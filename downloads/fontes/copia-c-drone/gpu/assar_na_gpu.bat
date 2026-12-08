@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Simulador de Drone - assando os drones na placa de video
set BLENDER="C:\Program Files\Blender Foundation\Blender 5.2\blender.exe"
if not exist %BLENDER% (
  for /d %%D in ("C:\Program Files\Blender Foundation\Blender*") do set BLENDER="%%D\blender.exe"
)
if not exist saida mkdir saida
echo Usando: %BLENDER%
echo.
for %%I in (quad450 whoop65 fpv5 hexa_agro) do (
  echo ===== %%I =====
  %BLENDER% -b -P "%~dp0blender_assar_drone.py" -- "%~dp0%%I_src.glb" "%~dp0saida\%%I.glb" "%~dp0saida\%%I_ao.png" 4096 256 2 > "%~dp0saida\log_%%I.txt" 2>&1
  findstr /C:"placa de video" /C:"exportado" /C:"Error" "%~dp0saida\log_%%I.txt"
)
echo PRONTO > "%~dp0saida\PRONTO.txt"
echo.
echo Terminou! Pode fechar esta janela e avisar o Claude.
pause
