@echo off
setlocal enabledelayedexpansion

:: Set the input and output directories
set "INPUT_DIR=og"
set "OUTPUT_DIR=upscaled"

:: Prompt user for scaling factor
:input_scale
set /p "SCALE=Enter scaling factor (2, 3, or 4): "
if "%SCALE%" neq "2" if "%SCALE%" neq "3" if "%SCALE%" neq "4" (
    echo Invalid input. Please enter 2, 3, or 4.
    goto input_scale
)

echo You've selected %SCALE%x upscaling.

:: Ensure the output directory exists
if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"

:: Loop through all PNG, JPG, and GIF files in the input directory and its subdirectories
for /r "%INPUT_DIR%" %%I in (*.png *.jpg *.jpeg *.gif) do (
    :: Get the relative path of the file
    set "RELPATH=%%~dpI"
    set "RELPATH=!RELPATH:%CD%\%INPUT_DIR%\=!"

    :: Create the corresponding output directory
    set "DESTDIR=%OUTPUT_DIR%\!RELPATH!"
    if not exist "!DESTDIR!" mkdir "!DESTDIR!"

    :: Process the file using ScalerTest_Windows.exe with user-selected scaling
    ScalerTest_Windows.exe -%SCALE%xbrz "%%I" "!DESTDIR!%%~nI@%SCALE%x.png"

    echo Processed: %%~nxI
)

echo All files processed.
pause
endlocal
