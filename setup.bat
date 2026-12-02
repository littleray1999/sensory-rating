@echo off
title Sensory Rating setup
cd /d "%~dp0"
echo.
echo  ===== Sensory Rating: building the Android project =====
echo  This takes a few minutes. You can leave it running.
echo.
call node -v || goto fail
echo.
echo  [1/4] Installing build tools (npm install)...
call npm install || goto fail
echo.
echo  [2/4] Creating the Android project...
if not exist android (
  call npx cap add android || goto fail
)
echo.
echo  [3/4] Making app icons and splash screens...
call npm run icons
call npx cap sync android || goto fail
echo.
echo  [4/4] Setting Android 16 (API 36), required by Google Play...
powershell -NoProfile -Command "$f='android\variables.gradle'; (Get-Content $f) -replace 'compileSdkVersion\s*=\s*\d+','compileSdkVersion = 36' -replace 'targetSdkVersion\s*=\s*\d+','targetSdkVersion = 36' | Set-Content $f; Select-String -Path $f -Pattern 'SdkVersion'"
echo.
echo  ===== DONE. Opening Android Studio... =====
call npx cap open android
echo.
echo  You can close this window.
pause
exit /b 0
:fail
echo.
echo  ***** SOMETHING WENT WRONG - see the message above. *****
pause
exit /b 1
