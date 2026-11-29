@echo off
REM Builds AI Task Manager into a standalone Windows app.
call venv\Scripts\activate

pyinstaller --noconfirm --clean --windowed ^
    --name AITaskManager ^
    --collect-data customtkinter ^
    app.py

powershell -Command "Compress-Archive -Path dist\AITaskManager -DestinationPath dist\AITaskManager-windows.zip -Force"

echo.
echo Build complete: dist\AITaskManager-windows.zip