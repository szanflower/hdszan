@echo off
chcp 65001 >nul
title SDR ke HDR (HLG 10-bit)
if "%~1"=="" goto nofile
where ffmpeg >nul 2>&1
if errorlevel 1 goto noffmpeg
:loop
if "%~1"=="" goto done
echo.
echo Memproses: %~nx1
ffmpeg -hide_banner -y -i "%~1" -vf "zscale=tin=bt709:min=bt709:pin=bt709:rin=limited:t=linear:npl=100,format=gbrpf32le,zscale=p=bt2020,zscale=t=arib-std-b67:m=bt2020nc:r=limited,format=yuv420p10le" -c:v libx265 -crf 18 -preset medium -tag:v hvc1 -x265-params "colorprim=bt2020:transfer=arib-std-b67:colormatrix=bt2020nc:range=limited:log-level=error" -c:a copy "%~dpn1 HLG.mp4"
shift
goto loop
:done
echo.
echo Selesai. Hasil disimpan di folder yang sama dengan nama "... HLG.mp4".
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
