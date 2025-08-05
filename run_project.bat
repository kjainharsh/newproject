@echo off
echo Rust Projects Runner
echo =================
echo 1. Run Hello World Project
echo 2. Run Guessing Game Project
echo 3. Exit
echo.

set /p choice=Enter your choice (1-3): 

if "%choice%"=="1" goto hello_world
if "%choice%"=="2" goto guessing_game
if "%choice%"=="3" goto end

echo Invalid choice. Please try again.
goto end

:check_rust
REM Check if Rust is installed
where rustc >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Rust is not installed or not in PATH.
    echo Please complete the Rust installation and try again.
    echo You can install Rust from https://rustup.rs/
    echo You may also need to install Visual Studio Build Tools.
    goto end
)
goto :eof

:hello_world
call :check_rust

REM Navigate to the Hello World project directory
cd %~dp0hello_world

REM Build and run the project
echo Building and running the Hello World project...
cargo build
if %ERRORLEVEL% NEQ 0 (
    echo Build failed. Please check your Rust installation.
    goto end
)

echo.
echo Running the Hello World application...
cargo run
goto end

:guessing_game
call :check_rust

REM Navigate to the Guessing Game project directory
cd %~dp0guessing_game

REM Build and run the project
echo Building and running the Guessing Game project...
cargo build
if %ERRORLEVEL% NEQ 0 (
    echo Build failed. Please check your Rust installation.
    goto end
)

echo.
echo Running the Guessing Game application...
cargo run
goto end

:end
echo.
echo Press any key to exit...
pause >nul
