@echo off
chcp 65001 >nul
cd /d "D:\桌面替换代偿平台"

echo Syncing web files to www/ for Capacitor...

if not exist "www" mkdir www
if not exist "www\css" mkdir www\css
if not exist "www\js" mkdir www\js

copy /Y "select.html" "www\select.html" >nul
copy /Y "index.html" "www\index.html" >nul
copy /Y "personal-login.html" "www\personal-login.html" >nul
copy /Y "mobile-login.html" "www\mobile-login.html" >nul
copy /Y "mobile.html" "www\mobile.html" >nul
copy /Y "main.html" "www\main.html" >nul
copy /Y "manifest.json" "www\manifest.json" >nul
copy /Y "sw.js" "www\sw.js" >nul
copy /Y "icon-192.svg" "www\icon-192.svg" >nul
copy /Y "icon-512.svg" "www\icon-512.svg" >nul
copy /Y "css\style.css" "www\css\style.css" >nul
copy /Y "css\mobile.css" "www\css\mobile.css" >nul
copy /Y "js\auth.js" "www\js\auth.js" >nul
copy /Y "js\store.js" "www\js\store.js" >nul
copy /Y "js\app.js" "www\js\app.js" >nul
copy /Y "js\mobile-app.js" "www\js\mobile-app.js" >nul

echo Done. www/ is ready for Capacitor sync.
