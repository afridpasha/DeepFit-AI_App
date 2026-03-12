@echo off
echo Installing flutter_launcher_icons...
flutter pub get

echo.
echo Generating app icons...
flutter pub run flutter_launcher_icons

echo.
echo Done! Icons generated successfully.
pause
