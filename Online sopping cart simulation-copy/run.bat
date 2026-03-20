@echo off
set "BIN_DIR=build\classes"
set "SRC_DIR=src"
set "LIB_DIR=lib"

echo [1/3] Compiling project...
if not exist "%BIN_DIR%" mkdir "%BIN_DIR%"
javac -d "%BIN_DIR%" -cp "%LIB_DIR%\*" %SRC_DIR%\user\*.java

if %ERRORLEVEL% equ 0 (
    echo [2/3] Copying resources...
    if exist "%SRC_DIR%\icons" (
        xcopy /s /y /i "%SRC_DIR%\icons" "%BIN_DIR%\icons" >nul
    )
    
    echo [3/3] Launching Ekart Simulation...
    java -cp "%BIN_DIR%;%LIB_DIR%\*" user.Login
) else (
    echo.
    echo [!] Compilation failed. Please ensure JDK is installed and in your PATH.
    pause
)
