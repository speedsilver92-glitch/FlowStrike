@echo off
setlocal
set "base=D:\chatg gpt APPS\Fowl Strike"
if not exist "D:\" (
  echo D: is unavailable. You can play from the extracted folder with FowlStrike.exe.
  pause
  exit /b 1
)
if not exist "%~dp0FowlStrike.exe" goto incomplete
if not exist "%~dp0VERSION.txt" goto incomplete
set /p version=<"%~dp0VERSION.txt"
set "target=%base%\%version%"
if exist "%target%\FowlStrike.exe" goto launch
if not exist "%target%\Licenses\" mkdir "%target%\Licenses"
if not exist "%target%\Licenses\" goto failed
copy /y "%~dp0Licenses\*.txt" "%target%\Licenses\" >nul || goto failed
copy /y "%~dp0README.txt" "%target%\" >nul || goto failed
copy /y "%~dp0VERSION.txt" "%target%\" >nul || goto failed
copy /y "%~dp0FowlStrike.exe" "%target%\" >nul || goto failed
:launch
echo Starting Fowl Strike from "%target%"
start "" /d "%target%" "%target%\FowlStrike.exe"
exit /b 0
:incomplete
echo Extract the complete ZIP first and run Install and play again.
pause
exit /b 1
:failed
echo Could not copy the game to "%target%". Check disk space and folder access.
pause
exit /b 1
