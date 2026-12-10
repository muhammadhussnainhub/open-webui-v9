@echo off
cd /d "%~dp0"
where py >nul 2>&1
if %errorlevel%==0 (
  py -3.12 -c "import sys" >nul 2>&1
  if %errorlevel%==0 (
    py -3.12 "%~dp0webui-backend.py"
    goto :done
  )
  py -3.11 -c "import sys" >nul 2>&1
  if %errorlevel%==0 (
    py -3.11 "%~dp0webui-backend.py"
    goto :done
  )
)
where python >nul 2>&1
if %errorlevel%==0 (
  python "%~dp0webui-backend.py"
  goto :done
)
echo Python 3.11 or 3.12 was not found.
echo Install Python 3.12 from https://www.python.org/downloads/
echo On the first installer screen, check "Add python.exe to PATH".
echo Do not install Python 3.13 or newer.
echo Then run this file again, or run:  py -3.12 webui-backend.py
:done
if errorlevel 1 pause
