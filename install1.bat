
@echo off
title Application Setup and Launcher
color 0A

echo ==================================================
echo          APPLICATION INSTALLATION
echo ==================================================
echo.

REM Check Python installation
python --version >nul 2>&1

if errorlevel 1 (
    echo Python is not installed.
    echo Downloading Python 3.12.7...

    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.12.7/python-3.12.7-amd64.exe' -OutFile 'python_installer.exe'"

    if not exist python_installer.exe (
        echo ERROR: Python download failed.
        pause
        exit /b 1
    )

    echo Installing Python...
    start /wait python_installer.exe /quiet InstallAllUsers=1 PrependPath=1 Include_test=0

    del python_installer.exe

    REM Use the standard installation location
    set "PATH=C:\Program Files\Python312;C:\Program Files\Python312\Scripts;%PATH%"
)

echo.
echo Checking Python installation...
python --version

if errorlevel 1 (
    echo ERROR: Python installation failed.
    pause
    exit /b 1
)

echo.
echo ==================================================
echo          INSTALLING REQUIREMENTS
echo ==================================================
echo.

python -m pip install --upgrade pip

if errorlevel 1 (
    echo ERROR: Unable to upgrade pip.
    pause
    exit /b 1
)

echo.
echo Installing required packages...
echo.

python -m pip install numpy pandas scikit-learn aif360 streamlit

if errorlevel 1 (
    echo ERROR: Package installation failed.
    pause
    exit /b 1
)

echo.
echo ==================================================
echo          STARTING APPLICATION
echo ==================================================
echo.

python -m streamlit run app5.py

echo.
echo Application stopped.
pause
