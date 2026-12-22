@echo off
setlocal EnableDelayedExpansion
title ASCII Brand Logo Generator

REM ---- Build ESC (0x1B) for ANSI colors & cursor control ----
set "ESC="
for /F %%E in ('echo prompt $E^| cmd 2^>nul') do set "ESC=%%E"
if defined ESC (
    set "HOME=!ESC![H"
    set "HIDE=!ESC![?25l"
    set "SHOW=!ESC![?25h"
    set "CLR_EOL=!ESC![K"
    set "RST=!ESC![0m"
    set "BLU=!ESC![94m"
    set "RED=!ESC![91m"
    set "YEL=!ESC![93m"
    set "GRN=!ESC![92m"
    set "CYN=!ESC![96m"
    set "MAG=!ESC![95m"
    set "WHT=!ESC![97m"
    set "GRY=!ESC![37m"
) else (
    set "HOME=" & set "HIDE=" & set "SHOW=" & set "CLR_EOL="
    set "RST=" & set "BLU=" & set "RED=" & set "YEL=" & set "GRN=" & set "CYN=" & set "MAG=" & set "WHT=" & set "GRY="
)

mode con: cols=84 lines=26 >nul 2>&1

:menu
if defined SHOW <nul set /p "=!SHOW!"
cls
echo !CYN!====================================================================================!RST!
echo !WHT!                          ASCII BRAND LOGO GENERATOR                               !RST!
echo !CYN!====================================================================================!RST!
echo.
echo   Available logos:
echo     !BLU!google!RST!   !WHT!x!RST!   !MAG!insta!RST!   !CYN!tiktok!RST!   !BLU!facebook!RST!
echo     !RED!tesla!RST!    !WHT!nike!RST!   !GRY!apple!RST!   !RED!youtube!RST!  !GRN!spotify!RST!
echo.
echo   Type !YEL!list!RST! to see menu, or !YEL!exit!RST! to quit.
echo.

:prompt
set "INPUT="
set /p "INPUT=Enter logo name: "
if not defined INPUT goto :prompt

REM ---- Strip quotes/special chars ----
for %%X in (^" ^! ^^ ^& ^| ^< ^>) do set "INPUT=!INPUT:%%~X=!"
if "!INPUT!"=="" goto :prompt

REM ---- Case-insensitive lowercase conversion ----
set "NAME="
set "UPPER=ABCDEFGHIJKLMNOPQRSTUVWXYZ"
set "LOWER=abcdefghijklmnopqrstuvwxyz"
set "IDX=0"
:lower_loop
set "CH=!INPUT:~%IDX%,1!"
if "!CH!"=="" goto :lower_done
for /L %%I in (0,1,25) do (
    if "!CH!"=="!UPPER:~%%I,1!" set "CH=!LOWER:~%%I,1!"
)
set "NAME=!NAME!!CH!"
set /A IDX+=1
goto :lower_loop

:lower_done
if "!NAME!"=="exit" exit /b 0
if "!NAME!"=="quit" exit /b 0
if "!NAME!"=="list" goto :menu

if "!NAME!"=="google" goto :logo_google
if "!NAME!"=="x" goto :logo_x
if "!NAME!"=="insta" goto :logo_insta
if "!NAME!"=="instagram" goto :logo_insta
if "!NAME!"=="tiktok" goto :logo_tiktok
if "!NAME!"=="facebook" goto :logo_facebook
if "!NAME!"=="fb" goto :logo_facebook
if "!NAME!"=="tesla" goto :logo_tesla
if "!NAME!"=="nike" goto :logo_nike
if "!NAME!"=="apple" goto :logo_apple
if "!NAME!"=="youtube" goto :logo_youtube
if "!NAME!"=="yt" goto :logo_youtube
if "!NAME!"=="spotify" goto :logo_spotify

echo !RED!  [x] Logo "!NAME!" not found.!RST!
echo !GRY!  Try: google, x, insta, tiktok, facebook, tesla, nike, apple, youtube, spotify!RST!
echo.
goto :prompt

:logo_google
set "L_COUNT=11"
set "L_1=!RED!            @@##**@@##@!RST!"
set "L_2=!RED!         @@##**@@##**@@##@!RST!"
set "L_3=!RED!       @@##**         @@##**!RST!"
set "L_4=!YEL!      @@##*!RST!"
set "L_5=!YEL!     @@##*!RST!         !BLU!@@##**@@##**!RST!"
set "L_6=!YEL!     @@##*!RST!         !BLU!@@##**@@##**!RST!"
set "L_7=!YEL!     @@##*!RST!                 !BLU!@@##!RST!"
set "L_8=!GRN!      @@##*!RST!              !BLU!@@##*!RST!"
set "L_9=!GRN!       @@##**         @@##**@!RST!"
set "L_10=!GRN!         @@##**@@##**@@##@!RST!"
set "L_11=!GRN!            @@##**@@##@!RST!"
set "L_CAPTION=         !BLU!G!RED!o!YEL!o!BLU!g!GRN!l!RED!e!RST!"
goto :render_frame

:logo_x
set "L_COUNT=8"
set "L_1=!WHT!      @@##**          **##@@!RST!"
set "L_2=!WHT!        @@##**      **##@@!RST!"
set "L_3=!WHT!          @@##**  **##@@!RST!"
set "L_4=!WHT!            @@##**##@@!RST!"
set "L_5=!WHT!            @@##**##@@!RST!"
set "L_6=!WHT!          @@##**  **##@@!RST!"
set "L_7=!WHT!        @@##**      **##@@!RST!"
set "L_8=!WHT!      @@##**          **##@@!RST!"
set "L_CAPTION=                 !WHT!X!RST!"
goto :render_frame

:logo_insta
set "L_COUNT=8"
set "L_1=!MAG!      @@##**@@##**@@##**@@##!RST!"
set "L_2=!MAG!    @@@                    @@@!RST!"
set "L_3=!MAG!   @@@       !WHT!********!MAG!       @@@!RST!"
set "L_4=!RED!   @@@       !WHT!##      ##!RED!  @    @@@!RST!"
set "L_5=!RED!   @@@       !WHT!##      ##!RED!       @@@!RST!"
set "L_6=!YEL!   @@@       !WHT!********!YEL!       @@@!RST!"
set "L_7=!YEL!    @@@                    @@@!RST!"
set "L_8=!YEL!      @@##**@@##**@@##**@@##!RST!"
set "L_CAPTION=           !MAG!I!RED!n!YEL!s!RED!t!MAG!a!WHT!gram!RST!"
goto :render_frame

:logo_tiktok
set "L_COUNT=9"
set "L_1=!CYN!                 @@#!WHT!##!RST!"
set "L_2=!CYN!                 @@#!WHT!##**!RED!##!RST!"
set "L_3=!CYN!                 @@#!WHT!##!RED!  ###!RST!"
set "L_4=!CYN!                 @@#!WHT!##!RST!"
set "L_5=!CYN!          @@##*  @@#!WHT!##!RST!"
set "L_6=!CYN!        @@#!WHT!   @@##**#!RED!#!RST!"
set "L_7=!CYN!       @@#!WHT!     @@##*!RED!##!RST!"
set "L_8=!CYN!        @@#!WHT!   @@##*!RED!#!RST!"
set "L_9=!CYN!          @@##**@@!RED!#!RST!"
set "L_CAPTION=              !CYN!Tik!WHT!Tok!RED!.!RST!"
goto :render_frame

:logo_facebook
set "L_COUNT=9"
set "L_1=!BLU!      @@##**@@##**@@##**@@##!RST!"
set "L_2=!BLU!    @@##**@@##**@@##**@@##**@@!RST!"
set "L_3=!BLU!   @@##**@@##*!WHT!@@@@@@@@@!BLU!@@##**@@!RST!"
set "L_4=!BLU!   @@##**@@##!WHT!@@@@!BLU!@@##**@@##**@@!RST!"
set "L_5=!BLU!   @@##**@@!WHT!@@@@@@@@@!BLU!@@##**@@##*!RST!"
set "L_6=!BLU!   @@##**@@##!WHT!@@@@!BLU!@@##**@@##**@@!RST!"
set "L_7=!BLU!   @@##**@@##!WHT!@@@@!BLU!@@##**@@##**@@!RST!"
set "L_8=!BLU!    @@##**@@#!WHT!@@@@!BLU!@@##**@@##**@!RST!"
set "L_9=!BLU!      @@##**@!WHT!@@@@!BLU!@@##**@@##*!RST!"
set "L_CAPTION=              !BLU!facebook!RST!"
goto :render_frame

:logo_tesla
set "L_COUNT=8"
set "L_1=!RED!     @@##**@@##**@@##**@@##**!RST!"
set "L_2=!RED!   @@@                      @@@!RST!"
set "L_3=!RED!      @@##**@@#    #@@**##@@!RST!"
set "L_4=!RED!            @@##**##@@!RST!"
set "L_5=!RED!             @@##**@@!RST!"
set "L_6=!RED!              @@##@@!RST!"
set "L_7=!RED!               @##@!RST!"
set "L_8=!RED!                @@!RST!"
set "L_CAPTION=               !RED!TESLA!RST!"
goto :render_frame

:logo_nike
set "L_COUNT=7"
set "L_1=!WHT!                         @@##!RST!"
set "L_2=!WHT!                       @@##!RST!"
set "L_3=!WHT!    @@               @@##!RST!"
set "L_4=!WHT!   @@@             @@##!RST!"
set "L_5=!WHT!   @@@@         @@##*!RST!"
set "L_6=!WHT!    @@##**@@##**@@#!RST!"
set "L_7=!WHT!      @@##**@@##!RST!"
set "L_CAPTION=               !WHT!NIKE!RST!"
goto :render_frame

:logo_apple
set "L_COUNT=9"
set "L_1=!GRY!                 @@#!RST!"
set "L_2=!GRY!               @@#!RST!"
set "L_3=!WHT!        @@##**!GRY!   **##@@!RST!"
set "L_4=!WHT!      @@##**@@##**@@##@!RST!"
set "L_5=!WHT!     @@##**@@##**@@##!RST!"
set "L_6=!WHT!     @@##**@@##**@@##!RST!"
set "L_7=!WHT!     @@##**@@##**@@##@!RST!"
set "L_8=!WHT!      @@##**@@##**@@##@!RST!"
set "L_9=!WHT!        @@##*   *##@@!RST!"
set "L_CAPTION=               !WHT!Apple!RST!"
goto :render_frame

:logo_youtube
set "L_COUNT=9"
set "L_1=!RED!     @@##**@@##**@@##**@@##**!RST!"
set "L_2=!RED!   @@##**@@##**@@##**@@##**@@##!RST!"
set "L_3=!RED!   @@##**@@##!WHT!@@!RED!@@##**@@##**@@##!RST!"
set "L_4=!RED!   @@##**@@##!WHT!@@@@!RED!@@##**@@##**@@!RST!"
set "L_5=!RED!   @@##**@@##!WHT!@@@@@@!RED!@@##**@@##**!RST!"
set "L_6=!RED!   @@##**@@##!WHT!@@@@!RED!@@##**@@##**@@!RST!"
set "L_7=!RED!   @@##**@@##!WHT!@@!RED!@@##**@@##**@@##!RST!"
set "L_8=!RED!   @@##**@@##**@@##**@@##**@@##!RST!"
set "L_9=!RED!     @@##**@@##**@@##**@@##**!RST!"
set "L_CAPTION=              !WHT!You!RED!Tube!RST!"
goto :render_frame

:logo_spotify
set "L_COUNT=8"
set "L_1=!GRN!      @@##**@@##**@@##**@@##!RST!"
set "L_2=!GRN!    @@##**@@##**@@##**@@##**@@!RST!"
set "L_3=!GRN!   @@@@!WHT!##################!GRN!@@@@@@!RST!"
set "L_4=!GRN!   @@##**@@##**@@##**@@##**@@##!RST!"
set "L_5=!GRN!   @@@@@!WHT!################!GRN!@@@@@@@!RST!"
set "L_6=!GRN!   @@##**@@##**@@##**@@##**@@##!RST!"
set "L_7=!GRN!    @@@@@@!WHT!############!GRN!@@@@@@@@!RST!"
set "L_8=!GRN!      @@##**@@##**@@##**@@##!RST!"
set "L_CAPTION=              !GRN!Spotify!RST!"
goto :render_frame

:render_frame
cls
if defined HIDE <nul set /p "=!HIDE!"

for /L %%F in (1,1,!L_COUNT!) do (
    if defined HOME (
        <nul set /p "=!HOME!"
    ) else (
        cls
    )
    echo !CYN!====================================================================================!CLR_EOL!!RST!
    echo !WHT!   LOGO: !NAME!   [Frame %%F/!L_COUNT!]!CLR_EOL!!RST!
    echo !CYN!====================================================================================!CLR_EOL!!RST!
    echo !CLR_EOL!
    for /L %%R in (1,1,!L_COUNT!) do (
        if %%R LEQ %%F (
            echo !L_%%R!!CLR_EOL!
        ) else (
            echo !CLR_EOL!
        )
    )
    echo !CLR_EOL!
    if %%F EQU !L_COUNT! (
        echo !L_CAPTION!!CLR_EOL!
    ) else (
        echo !CLR_EOL!
    )
    echo !CLR_EOL!
    echo !CYN!====================================================================================!CLR_EOL!!RST!
    ping -n 1 -w 70 127.0.0.1 >nul
)

if defined SHOW <nul set /p "=!SHOW!"
pause
goto :menu