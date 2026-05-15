@echo off
chcp 65001 >nul
cd /d "D:\桌面替换代偿平台"

echo ============================================
echo   FileManager - Android APK Builder
echo ============================================
echo.

:: Check Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed.
    echo Please install from: https://nodejs.org/
    pause
    exit /b 1
)

:: Step 1: Copy web files
echo [1/3] Copying web files to www/...
call copy-to-www.bat
echo.

:: Step 2: Sync with Capacitor
echo [2/3] Syncing with Capacitor...
call npx cap sync android 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] cap sync failed.
    pause
    exit /b 1
)
echo [OK] Sync complete
echo.

:: Step 3: Build APK
echo [3/3] Building APK...
echo.

if exist "android\gradlew.bat" (
    echo Building debug APK with Gradle...
    cd android
    call gradlew assembleDebug 2>&1
    cd ..

    if exist "android\app\build\outputs\apk\debug\app-debug.apk" (
        echo.
        echo ============================================
        echo   BUILD SUCCESSFUL!
        echo.
        echo   APK location:
        echo   android\app\build\outputs\apk\debug\app-debug.apk
        echo.
        echo   Transfer this file to your Android phone
        echo   and open it to install.
        echo ============================================
        echo.
        pause
        exit /b 0
    ) else (
        echo.
        echo [NOTE] Gradle build did not produce APK.
        echo This is normal if Android SDK is not fully configured.
    )
)

echo.
echo ============================================
echo   ALTERNATIVE: Build with Android Studio
echo ============================================
echo.
echo 1. Open Android Studio
echo 2. File ^> Open ^> select:
echo    D:\桌面替换代偿平台\android
echo 3. Wait for Gradle sync to complete
echo 4. Build ^> Build Bundle(s) / APK(s) ^> Build APK(s)
echo 5. APK will be in:
echo    android\app\build\outputs\apk\debug\app-debug.apk
echo.
echo Transfer the APK to your phone and install!
echo ============================================
echo.
pause
