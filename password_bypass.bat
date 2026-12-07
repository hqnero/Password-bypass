@echo off
chcp 65001 >nul
color 17
title password bypass

set "account_file=%~dp0account.dat"

if exist "%account_file%" goto login_screen
goto main_menu

:login_screen
cls
(
    set /p saved_user=
    set /p saved_pass=
) < "%account_file%"

echo 		-----------------
echo 		PASSWORD BYPASS 
echo 		-----------------
echo.
echo  Welcome, %saved_user%!
echo.
set /p "input_pass=Enter your password: "

if "%input_pass%"=="%saved_pass%" (
    goto main_menu
) else (
    echo.
    echo  [!] Incorrect password! Please try again.
    timeout /t 2 >nul
    goto login_screen
)

:main_menu
cls
echo 		-----------------
echo 		PASSWORD BYPASS 
echo 		-----------------
echo 					Made by hanero
echo 					Uploaded on GitHub
echo.
if defined saved_user echo  Logged in as: %saved_user% & echo.
echo  1] Create account [Optional]
echo  2] Generate password
echo  3] Exit
echo.
set /p "choice=Select an option (1-3): "

if "%choice%"=="1" goto create_account
if "%choice%"=="2" goto generate_password
if "%choice%"=="3" exit

echo.
echo  [!] Invalid input. Choose 1, 2, or 3.
timeout /t 2 >nul
goto main_menu

:create_account
cls
if exist "%account_file%" (
    echo  [!] An account already exists. Creating a new one will overwrite it.
    echo.
)

set /p "new_user=Enter a username: "
if "%new_user%"=="" (
    echo  [!] Username cannot be empty!
    timeout /t 2 >nul
    goto create_account
)

set /p "new_pass=Enter a password: "
if "%new_pass%"=="" (
    echo  [!] Password cannot be empty!
    timeout /t 2 >nul
    goto create_account
)

(
    echo %new_user%
    echo %new_pass%
) > "%account_file%"

set "saved_user=%new_user%"
echo.
echo  [+] Account created successfully! Password will be required on next launch.
timeout /t 3 >nul
goto main_menu

:generate_password
cls
set /p "pass_len=Enter password length (e.g., 12): "

set /a "check_len=pass_len" 2>nul
if %check_len% LEQ 0 (
    echo  [!] Enter a valid number greater than 0.
    timeout /t 2 >nul
    goto generate_password
)

set /p "use_letters=Include letters? (y/n): "
set /p "use_symbols=Include special characters? (y/n): "

set "pool=0123456789"
if /i "%use_letters%"=="y" set "pool=%pool%ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
if /i "%use_letters%"=="yes" set "pool=%pool%ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
if /i "%use_symbols%"=="y" set "pool=%pool%!@#$%%^&*"
if /i "%use_symbols%"=="yes" set "pool=%pool%!@#$%%^&*"

setlocal enabledelayedexpansion
set "pool_str=!pool!"
set "pool_len=0"

:calc_len
if defined pool_str (
    set "pool_str=!pool_str:~1!"
    set /a "pool_len+=1"
    goto calc_len
)

echo.
for /l %%k in (1,1,50) do (
    set "gen_pass="
    for /l %%i in (1,1,%check_len%) do (
        set /a "rand=!random! %% !pool_len!"
        for %%j in (!rand!) do set "gen_pass=!gen_pass!!pool:~%%j,1!"
    )
    echo  [%%k] !gen_pass!
    powershell -NoProfile -Command "Start-Sleep -Milliseconds 100" >nul
)

echo.
endlocal
pause
goto main_menu
