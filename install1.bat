
@echo off
title Application Launcher
color 0A

echo ==========================================
echo          APPLICATION SETUP
echo ==========================================
echo.

REM Check Python installation
python --version >nul 2>&1

if errorlevel 1 (
    echo Python not found. Installing Python 3.12.7...

    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.12.7/python-3.12.7-amd64.exe' -OutFile 'python_installer.exe'"

    if not exist python_installer.exe (
        echo ERROR: Python download failed.
        pause
        exit /b 1
    )

    start /wait python_installer.exe /quiet InstallAllUsers=1 PrependPath=1 Include_test=0
    del python_installer.exe

    set "PATH=C:\Program Files\Python312;C:\Program Files\Python312\Scripts;%PATH%"
)

echo Python:
python --version

if errorlevel 1 (
    echo ERROR: Python installation failed.
    pause
    exit /b 1
)

echo.
echo Checking required packages...

REM Install only missing packages
for %%p in (numpy pandas scikit-learn aif360 streamlit) do (
    python -m pip show %%p >nul 2>&1
    if errorlevel 1 (
        echo Installing missing package: %%p
        python -m pip install %%p --quiet --disable-pip-version-check
        if errorlevel 1 (
            echo ERROR: Failed to install %%p
            pause
            exit /b 1
        )
    )
)

echo.
echo All requirements are ready.
echo.
echo Starting application...
echo.

python -m streamlit run app5.py --server.headless false

echo.
echo Application closed.
pause
