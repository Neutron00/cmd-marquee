@echo off
setlocal EnableDelayedExpansion

color 0A

set /p "INPUT=Enter your name: "
if "%INPUT%"=="" set "INPUT=HELLO"

for %%C in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    set "INPUT=!INPUT:%%C=%%C!"
)

REM ---- Extra-Thick 7-line ASCII Font (A-Z, 0-9, Space) ----
set "A1=   ######    " & set "A2=  ########   " & set "A3= ###    ###  " & set "A4= ##########  " & set "A5= ###    ###  " & set "A6= ###    ###  " & set "A7= ###    ###  "
set "B1= #########   " & set "B2= ###    ###  " & set "B3= #########   " & set "B4= #########   " & set "B5= ###    ###  " & set "B6= ###    ###  " & set "B7= #########   "
set "C1=  ########   " & set "C2= ###    ###  " & set "C3= ###         " & set "C4= ###         " & set "C5= ###         " & set "C6= ###    ###  " & set "C7=  ########   "
set "D1= #########   " & set "D2= ###    ###  " & set "D3= ###    ###  " & set "D4= ###    ###  " & set "D5= ###    ###  " & set "D6= ###    ###  " & set "D7= #########   "
set "E1= ##########  " & set "E2= ###         " & set "E3= ########    " & set "E4= ########    " & set "E5= ###         " & set "E6= ###         " & set "E7= ##########  "
set "F1= ##########  " & set "F2= ###         " & set "F3= ########    " & set "F4= ########    " & set "F5= ###         " & set "F6= ###         " & set "F7= ###         "
set "G1=  ########   " & set "G2= ###    ###  " & set "G3= ###         " & set "G4= ###  #####  " & set "G5= ###    ###  " & set "G6= ###    ###  " & set "G7=  ########   "
set "H1= ###    ###  " & set "H2= ###    ###  " & set "H3= ##########  " & set "H4= ##########  " & set "H5= ###    ###  " & set "H6= ###    ###  " & set "H7= ###    ###  "
set "I1=  ########   " & set "I2=    ####     " & set "I3=    ####     " & set "I4=    ####     " & set "I5=    ####     " & set "I6=    ####     " & set "I7=  ########   "
set "J1=      #####  " & set "J2=        ###  " & set "J3=        ###  " & set "J4=        ###  " & set "J5= ###    ###  " & set "J6= ###    ###  " & set "J7=  ########   "
set "K1= ###    ###  " & set "K2= ###   ###   " & set "K3= #######     " & set "K4= ######      " & set "K5= ###  ###    " & set "K6= ###   ###   " & set "K7= ###    ###  "
set "L1= ###         " & set "L2= ###         " & set "L3= ###         " & set "L4= ###         " & set "L5= ###         " & set "L6= ###         " & set "L7= ##########  "
set "M1= ###    ###  " & set "M2= ####  ####  " & set "M3= ##########  " & set "M4= ### ## ###  " & set "M5= ###    ###  " & set "M6= ###    ###  " & set "M7= ###    ###  "
set "N1= ###    ###  " & set "N2= ####   ###  " & set "N3= #####  ###  " & set "N4= ### ## ###  " & set "N5= ###  #####  " & set "N6= ###   ####  " & set "N7= ###    ###  "
set "O1=  ########   " & set "O2= ###    ###  " & set "O3= ###    ###  " & set "O4= ###    ###  " & set "O5= ###    ###  " & set "O6= ###    ###  " & set "O7=  ########   "
set "P1= #########   " & set "P2= ###    ###  " & set "P3= #########   " & set "P4= #########   " & set "P5= ###         " & set "P6= ###         " & set "P7= ###         "
set "Q1=  ########   " & set "Q2= ###    ###  " & set "Q3= ###    ###  " & set "Q4= ### ## ###  " & set "Q5= ###  #####  " & set "Q6= ###   ####  " & set "Q7=  ###### ##  "
set "R1= #########   " & set "R2= ###    ###  " & set "R3= #########   " & set "R4= #######     " & set "R5= ###  ###    " & set "R6= ###   ###   " & set "R7= ###    ###  "
set "S1=  ########   " & set "S2= ###    ###  " & set "S3=  ######     " & set "S4=    ######   " & set "S5=        ###  " & set "S6= ###    ###  " & set "S7=  ########   "
set "T1= ##########  " & set "T2=    ####     " & set "T3=    ####     " & set "T4=    ####     " & set "T5=    ####     " & set "T6=    ####     " & set "T7=    ####     "
set "U1= ###    ###  " & set "U2= ###    ###  " & set "U3= ###    ###  " & set "U4= ###    ###  " & set "U5= ###    ###  " & set "U6= ###    ###  " & set "U7=  ########   "
set "V1= ###    ###  " & set "V2= ###    ###  " & set "V3= ###    ###  " & set "V4=  ###  ###   " & set "V5=   ######    " & set "V6=    ####     " & set "V7=     ##      "
set "W1= ###    ###  " & set "W2= ###    ###  " & set "W3= ### ## ###  " & set "W4= ##########  " & set "W5= ####  ####  " & set "W6= ###    ###  " & set "W7= ###    ###  "
set "X1= ###    ###  " & set "X2=  ###  ###   " & set "X3=   ######    " & set "X4=    ####     " & set "X5=   ######    " & set "X6=  ###  ###   " & set "X7= ###    ###  "
set "Y1= ###    ###  " & set "Y2=  ###  ###   " & set "Y3=   ######    " & set "Y4=    ####     " & set "Y5=    ####     " & set "Y6=    ####     " & set "Y7=    ####     "
set "Z1= ##########  " & set "Z2=       ###   " & set "Z3=      ###    " & set "Z4=     ###     " & set "Z5=    ###      " & set "Z6=   ###       " & set "Z7= ##########  "

set "01=  ########   " & set "02= ###   ####  " & set "03= ###  #####  " & set "04= ### ### ##  " & set "05= #####  ###  " & set "06= ####   ###  " & set "07=  ########   "
set "11=    ####     " & set "12=  ######     " & set "13=    ####     " & set "14=    ####     " & set "15=    ####     " & set "16=    ####     " & set "17=  ########   "
set "21=  ########   " & set "22= ###    ###  " & set "23=       ###   " & set "24=     ###     " & set "25=   ###       " & set "26= ###         " & set "27= ##########  "
set "31=  ########   " & set "32= ###    ###  " & set "33=     #####   " & set "34=     #####   " & set "35=        ###  " & set "36= ###    ###  " & set "37=  ########   "
set "41= ###    ###  " & set "42= ###    ###  " & set "43= ##########  " & set "44= ##########  " & set "45=        ###  " & set "46=        ###  " & set "47=        ###  "
set "51= ##########  " & set "52= ###         " & set "53= #########   " & set "54= #########   " & set "55=        ###  " & set "56= ###    ###  " & set "57=  ########   "
set "61=  ########   " & set "62= ###         " & set "63= #########   " & set "64= ###    ###  " & set "65= ###    ###  " & set "66= ###    ###  " & set "67=  ########   "
set "71= ##########  " & set "72=        ###  " & set "73=       ###   " & set "74=      ###    " & set "75=     ###     " & set "76=    ###      " & set "77=    ###      "
set "81=  ########   " & set "82= ###    ###  " & set "83=  ########   " & set "84=  ########   " & set "85= ###    ###  " & set "86= ###    ###  " & set "87=  ########   "
set "91=  ########   " & set "92= ###    ###  " & set "93=  #########  " & set "94=        ###  " & set "95=        ###  " & set "96= ###    ###  " & set "97=  ########   "

set "_1=       " & set "_2=       " & set "_3=       " & set "_4=       " & set "_5=       " & set "_6=       " & set "_7=       "

set "ROW1=" & set "ROW2=" & set "ROW3=" & set "ROW4=" & set "ROW5=" & set "ROW6=" & set "ROW7="
set "IDX=0"

:build
set "CH=!INPUT:~%IDX%,1!"
if "!CH!"=="" goto :ready
if "!CH!"==" " set "CH=_"

for /L %%R in (1,1,7) do (
    if defined !CH!%%R (
        set "ROW%%R=!ROW%%R!!%CH%%%R!"
    ) else (
        set "ROW%%R=!ROW%%R!%_%%R%!"
    )
)
set /A IDX+=1
goto :build

:ready
mode con: cols=84 lines=16

REM ---- Build ESC (0x1B) and hide cursor (?25l) ----
for /F %%E in ('powershell -NoProfile -Command "[char]27"') do set "ESC=%%E"
set "HOME=%ESC%[H"
set "HIDE=%ESC%[?25l"
set "SHOW=%ESC%[?25h"

cls
<nul set /p "=%HIDE%"

set "PAD=0"
set "MAXPAD=18"
set "BLANK=                                                                                "

:loop
set "SP="
for /L %%S in (1,1,%PAD%) do set "SP=!SP! "

<nul set /p "=%HOME%"
echo.
echo ====================================================================================
echo !SP!!ROW1!%BLANK:~0,24%
echo !SP!!ROW2!%BLANK:~0,24%
echo !SP!!ROW3!%BLANK:~0,24%
echo !SP!!ROW4!%BLANK:~0,24%
echo !SP!!ROW5!%BLANK:~0,24%
echo !SP!!ROW6!%BLANK:~0,24%
echo !SP!!ROW7!%BLANK:~0,24%
echo ====================================================================================
echo.
echo                            Press Ctrl+C to stop

ping -n 1 -w 60 127.0.0.1 >nul

set /A PAD+=1
if %PAD% GTR %MAXPAD% set "PAD=0"
goto :loop