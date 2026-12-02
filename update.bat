@echo off
title Sensory Rating update
cd /d "%~dp0"
echo.
echo  ===== Sensory Rating: copying your changes into the Android app =====
echo.
call npm install || goto fail
call npm run icons
call npx cap sync android || goto fail
powershell -NoProfile -Command "$f='android\app\src\main\AndroidManifest.xml'; $s=Get-Content $f -Raw; if($s -notmatch 'android:host=\"auth\"'){ $i='            </intent-filter>' + [Environment]::NewLine + '            <intent-filter>' + [Environment]::NewLine + '                <action android:name=\"android.intent.action.VIEW\" />' + [Environment]::NewLine + '                <category android:name=\"android.intent.category.DEFAULT\" />' + [Environment]::NewLine + '                <category android:name=\"android.intent.category.BROWSABLE\" />' + [Environment]::NewLine + '                <data android:scheme=\"com.rachel.sensoryrating\" android:host=\"auth\" />' + [Environment]::NewLine + '            </intent-filter>'; $s=$s -replace '(?s)            </intent-filter>(\s*</activity>)', ($i + '$1'); Set-Content $f $s -NoNewline; echo ' Added Google sign-in return link.' }"
echo.
echo  ===== DONE. In Android Studio press the green Run button to try it. =====
pause
exit /b 0
:fail
echo.
echo  ***** SOMETHING WENT WRONG - see the message above. *****
pause
exit /b 1
