
@echo off
setlocal EnableDelayedExpansion
title Application Setup and Launcher
color 0A

cls
echo.
echo ==================================================
echo             APPLICATION SETUP
echo ==================================================
echo.
echo Please wait while the application is being prepared.
echo Do not close this window.
echo.

REM ==========================================
REM STEP 1: CHECK PYTHON
REM ==========================================

echo [ 10%% ] Checking Python installation...

python --version >nul 2>&1

if errorlevel 1 (
    echo [ 10%% ] Python not found. Downloading Python 3.12.7...

    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.12.7/python-3.12.7-amd64.exe' -OutFile 'python_installer.exe'"

    if not exist python_installer.exe (
        echo ERROR: Python download failed.
        pause
        exit /b 1
    )

    echo [ 15%% ] Installing Python. Please wait...

    start /wait python_installer.exe /quiet InstallAllUsers=1 PrependPath=1 Include_test=0
    del python_installer.exe

    set "PATH=C:\Program Files\Python312;C:\Program Files\Python312\Scripts;%PATH%"
)

python --version >nul 2>&1

if errorlevel 1 (
    echo ERROR: Python installation failed.
    pause
    exit /b 1
)

echo [ 20%% ] Python is ready.
echo.

REM ==========================================
REM STEP 2: CHECK REQUIRED PACKAGES
REM ==========================================

set /a count=0
set /a total=5

echo [ 25%% ] Checking application requirements...
echo.

for %%p in (numpy pandas scikit-learn aif360 streamlit) do (

    set /a count+=1
    set /a progress=25+(count*10)

    python -m pip show %%p >nul 2>&1

    if errorlevel 1 (
        echo [!progress!%%] Installing %%p...
        python -m pip install %%p --quiet --disable-pip-version-check

        if errorlevel 1 (
            echo ERROR: Failed to install %%p.
            pause
            exit /b 1
        )
    ) else (
        echo [!progress!%%] %%p is already available.
    )
)

echo.
echo [ 80%% ] All application requirements are ready.
echo.

REM ==========================================
REM STEP 3: START APPLICATION
REM ==========================================

echo [ 90%% ] Initializing application...
echo.
echo ==================================================
echo       PLEASE WAIT - STARTING APPLICATION
echo ==================================================
echo.

python -m streamlit run app5.py --server.headless false

echo.
echo ==================================================
echo              APPLICATION CLOSED
echo ==================================================
pause
