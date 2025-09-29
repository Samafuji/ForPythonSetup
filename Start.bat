@echo off
cd /d %~dp0

REM Step 1: Check if venv exists
if exist venv (
    echo Virtual environment already exists.
) else (
    echo Creating a virtual environment...
    python -m venv venv
)

REM Step 2: Activate the virtual environment
call venv\Scripts\activate

REM Step 3: Install dependencies from requirements.txt if it exists
if exist requirements.txt (
    echo Installing dependencies from requirements.txt...
    pip install -r requirements.txt
) else (
    echo No requirements.txt found. Skipping dependency installation.
)

REM Step 4: If crazyflie-lib-python-master contains setup.py, install it in editable mode
if exist "crazyflie-lib-python-master\setup.py" (
    echo Installing crazyflie-lib-python in editable mode...
    pip install -e crazyflie-lib-python-master
) else (
    echo No setup.py found in 'crazyflie-lib-python-master'. Skipping editable install.
)

REM Step 5: Open VS Code in a shell with the venv activated
echo Opening Visual Studio Code...
start cmd /k "call venv\Scripts\activate && code ."

echo Setup complete. Virtual environment ready and VS Code launched.
pause
