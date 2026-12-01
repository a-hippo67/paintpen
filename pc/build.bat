@echo off
setlocal
set PATH=D:\developer\msys64\ucrt64\bin;%PATH%
cd /d "%~dp0"
g++ -std=c++17 -O2 -mwindows src\main.cpp src\app.cpp src\capture.cpp src\net.cpp src\input.cpp src\mdns.cpp -o paintpen_pc.exe -lgdiplus -lws2_32 -lshell32 -luser32 -lgdi32 -lcomctl32 -lole32 -luuid
if errorlevel 1 goto :fail
echo BUILD OK: paintpen_pc.exe
goto :end
:fail
echo BUILD FAILED
:end
