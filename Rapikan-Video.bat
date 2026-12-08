@echo off
chcp 65001 >nul
title Rapikan Video untuk TikTok dan WhatsApp
if "%~1"=="" goto nofile
where ffmpeg >nul 2>&1
if errorlevel 1 goto noffmpeg
echo.
echo Pilih mode:
echo   1 = Rapikan saja (tanpa encode ulang, kualitas tidak turun)
echo   2 = HD 1080x1920 60 fps (pakai hanya jika video asli 60 fps)
echo   3 = HD 1080x1920 30 fps
echo.
choice /c 123 /n /m "Ketik 1, 2, atau 3: "
if errorlevel 3 set MODE=3
if errorlevel 3 goto loop
if errorlevel 2 set MODE=2
if errorlevel 2 goto loop
set MODE=1
:loop
if "%~1"=="" goto done
echo.
echo Memproses: %~nx1
if "%MODE%"=="1" ffmpeg -hide_banner -y -i "%~1" -map 0:v:0 -map 0:a:0? -c copy -map_metadata -1 -movflags +faststart "%~dpn1 rapi.mp4"
if "%MODE%"=="2" ffmpeg -hide_banner -y -i "%~1" -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,setsar=1,fps=60,format=yuv420p" -fps_mode cfr -c:v libx264 -profile:v high -crf 16 -preset slow -maxrate 16M -bufsize 32M -colorspace bt709 -color_primaries bt709 -color_trc bt709 -c:a aac -b:a 192k -movflags +faststart "%~dpn1 HD60.mp4"
if "%MODE%"=="3" ffmpeg -hide_banner -y -i "%~1" -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,setsar=1,fps=30,format=yuv420p" -fps_mode cfr -c:v libx264 -profile:v high -crf 16 -preset slow -maxrate 10M -bufsize 20M -colorspace bt709 -color_primaries bt709 -color_trc bt709 -c:a aac -b:a 192k -movflags +faststart "%~dpn1 HD30.mp4"
shift
goto loop
:done
echo.
echo Selesai. Hasil ada di folder yang sama dengan video asli.
pause
exit /b
:nofile
echo Seret satu atau beberapa file video ke file .bat ini.
pause
exit /b
:noffmpeg
echo FFmpeg belum terpasang atau belum ada di PATH. Pasang FFmpeg dulu dari ffmpeg.org.
pause
exit /b
