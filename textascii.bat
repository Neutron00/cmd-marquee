@echo off
setlocal EnableDelayedExpansion

color 0A

set "INPUT="
set /p "INPUT=Enter your name: "
if "!INPUT!"=="" set "INPUT=HELLO"

REM ---- Safe uppercase (A-Z) & character count ----
set "UPPER="
set "ALPHA=ABCDEFGHIJKLMNOPQRSTUVWXYZ"
set "LOWER=abcdefghijklmnopqrstuvwxyz"
set "IDX=0"
set "LEN=0"

:upper_loop
set "CH=!INPUT:~%IDX%,1!"
if "!CH!"=="" goto :upper_done
for /L %%I in (0,1,25) do (
    if "!CH!"=="!LOWER:~%%I,1!" set "CH=!ALPHA:~%%I,1!"
)
set "UPPER=!UPPER!!CH!"
set /A IDX+=1
set /A LEN+=1
goto :upper_loop

:upper_done
set "INPUT=!UPPER!"

REM ---- Extra-Thick 7-line ASCII Font (short names: < 5 chars) ----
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

REM ---- Thick 5-line ASCII Font (5+ letter names) ----
set "sA1=  ######  " & set "sA2= ##    ## " & set "sA3= ######## " & set "sA4= ##    ## " & set "sA5= ##    ## "
set "sB1= #######  " & set "sB2= ##    ## " & set "sB3= #######  " & set "sB4= ##    ## " & set "sB5= #######  "
set "sC1=  ######  " & set "sC2= ##       " & set "sC3= ##       " & set "sC4= ##       " & set "sC5=  ######  "
set "sD1= #######  " & set "sD2= ##    ## " & set "sD3= ##    ## " & set "sD4= ##    ## " & set "sD5= #######  "
set "sE1= ######## " & set "sE2= ##       " & set "sE3= ######   " & set "sE4= ##       " & set "sE5= ######## "
set "sF1= ######## " & set "sF2= ##       " & set "sF3= ######   " & set "sF4= ##       " & set "sF5= ##       "
set "sG1=  ######  " & set "sG2= ##       " & set "sG3= ##  #### " & set "sG4= ##    ## " & set "sG5=  ######  "
set "sH1= ##    ## " & set "sH2= ##    ## " & set "sH3= ######## " & set "sH4= ##    ## " & set "sH5= ##    ## "
set "sI1=  ######  " & set "sI2=    ##    " & set "sI3=    ##    " & set "sI4=    ##    " & set "sI5=  ######  "
set "sJ1=     ###  " & set "sJ2=       ## " & set "sJ3=       ## " & set "sJ4= ##    ## " & set "sJ5=  ######  "
set "sK1= ##    ## " & set "sK2= ##   ##  " & set "sK3= ######   " & set "sK4= ##   ##  " & set "sK5= ##    ## "
set "sL1= ##       " & set "sL2= ##       " & set "sL3= ##       " & set "sL4= ##       " & set "sL5= ######## "
set "sM1= ##    ## " & set "sM2= ######## " & set "sM3= ######## " & set "sM4= ##    ## " & set "sM5= ##    ## "
set "sN1= ##    ## " & set "sN2= ###   ## " & set "sN3= ## ## ## " & set "sN4= ##   ### " & set "sN5= ##    ## "
set "sO1=  ######  " & set "sO2= ##    ## " & set "sO3= ##    ## " & set "sO4= ##    ## " & set "sO5=  ######  "
set "sP1= #######  " & set "sP2= ##    ## " & set "sP3= #######  " & set "sP4= ##       " & set "sP5= ##       "
set "sQ1=  ######  " & set "sQ2= ##    ## " & set "sQ3= ## ## ## " & set "sQ4= ##  ###  " & set "sQ5=  ##### # "
set "sR1= #######  " & set "sR2= ##    ## " & set "sR3= #######  " & set "sR4= ##   ##  " & set "sR5= ##    ## "
set "sS1=  ######  " & set "sS2= ##       " & set "sS3=  ######  " & set "sS4=       ## " & set "sS5=  ######  "
set "sT1= ######## " & set "sT2=    ##    " & set "sT3=    ##    " & set "sT4=    ##    " & set "sT5=    ##    "
set "sU1= ##    ## " & set "sU2= ##    ## " & set "sU3= ##    ## " & set "sU4= ##    ## " & set "sU5=  ######  "
set "sV1= ##    ## " & set "sV2= ##    ## " & set "sV3= ##    ## " & set "sV4=  ##  ##  " & set "sV5=    ##    "
set "sW1= ##    ## " & set "sW2= ##    ## " & set "sW3= ## ## ## " & set "sW4= ######## " & set "sW5= ##    ## "
set "sX1= ##    ## " & set "sX2=  ##  ##  " & set "sX3=    ##    " & set "sX4=  ##  ##  " & set "sX5= ##    ## "
set "sY1= ##    ## " & set "sY2=  ##  ##  " & set "sY3=    ##    " & set "sY4=    ##    " & set "sY5=    ##    "
set "sZ1= ######## " & set "sZ2=      ##  " & set "sZ3=    ##    " & set "sZ4=  ##      " & set "sZ5= ######## "

set "s01=  ######  " & set "s02= ##  #### " & set "s03= ## ## ## " & set "s04= ####  ## " & set "s05=  ######  "
set "s11=   ####   " & set "s12=     ##   " & set "s13=     ##   " & set "s14=     ##   " & set "s15=  ######  "
set "s21= #######  " & set "s22=       ## " & set "s23=  ######  " & set "s24= ##       " & set "s25= ######## "
set "s31= #######  " & set "s32=       ## " & set "s33=  ######  " & set "s34=       ## " & set "s35= #######  "
set "s41= ##    ## " & set "s42= ##    ## " & set "s43= ######## " & set "s44=       ## " & set "s45=       ## "
set "s51= ######## " & set "s52= ##       " & set "s53= #######  " & set "s54=       ## " & set "s55= #######  "
set "s61=  ######  " & set "s62= ##       " & set "s63= #######  " & set "s64= ##    ## " & set "s65=  ######  "
set "s71= ######## " & set "s72=       ## " & set "s73=     ##   " & set "s74=    ##    " & set "s75=    ##    "
set "s81=  ######  " & set "s82= ##    ## " & set "s83=  ######  " & set "s84= ##    ## " & set "s85=  ######  "
set "s91=  ######  " & set "s92= ##    ## " & set "s93=  ####### " & set "s94=       ## " & set "s95=  ######  "

set "s_1=        " & set "s_2=        " & set "s_3=        " & set "s_4=        " & set "s_5=        "

set "SHRINK=0"
set "ROWS=7"
set "TOP_PAD=0"
set "MAXPAD=18"
if !LEN! GEQ 5 (
    set "SHRINK=1"
    set "ROWS=5"
    set "TOP_PAD=2"
    set "MAXPAD=10"
)

set "ROW1=" & set "ROW2=" & set "ROW3=" & set "ROW4=" & set "ROW5=" & set "ROW6=" & set "ROW7="
set "IDX=0"

:build
set "CH=!INPUT:~%IDX%,1!"
if "!CH!"=="" goto :ready
if "!CH!"==" " set "CH=_"

if !SHRINK!==1 (
    for /L %%R in (1,1,5) do (
        set "GLYPH=!s_%%R!"
        for %%K in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z 0 1 2 3 4 5 6 7 8 9 _) do (
            if "!CH!"=="%%K" set "GLYPH=!s%%K%%R!"
        )
        set "ROW%%R=!ROW%%R!!GLYPH!"
    )
) else (
    for /L %%R in (1,1,7) do (
        set "GLYPH=!_%%R!"
        for %%K in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z 0 1 2 3 4 5 6 7 8 9 _) do (
            if "!CH!"=="%%K" set "GLYPH=!%%K%%R!"
        )
        set "ROW%%R=!ROW%%R!!GLYPH!"
    )
)
set /A IDX+=1
goto :build

:ready
mode con: cols=84 lines=16 >nul 2>&1

REM ---- Build ESC (0x1B) and ANSI codes ----
set "ESC="
for /F %%E in ('echo prompt $E^| cmd 2^>nul') do set "ESC=%%E"
if defined ESC (
    set "HOME=!ESC![H"
    set "HIDE=!ESC![?25l"
    set "C_HI=!ESC![92m"
    set "C_LO=!ESC![32m"
    set "C_YEL=!ESC![93m"
    set "PAL0=!ESC![92m"
    set "PAL1=!ESC![96m"
    set "PAL2=!ESC![93m"
    set "PAL3=!ESC![95m"
    set "PAL4=!ESC![97m"
    set "STR0=!ESC![93m"
    set "STR1=!ESC![94m"
    set "STR2=!ESC![97m"
    set "STR3=!ESC![91m"
    set "STR4=!ESC![92m"
) else (
    set "HOME="
    set "HIDE="
    set "C_HI="
    set "C_LO="
    set "C_YEL="
    set "PAL0=" & set "PAL1=" & set "PAL2=" & set "PAL3=" & set "PAL4="
    set "STR0=" & set "STR1=" & set "STR2=" & set "STR3=" & set "STR4="
)

REM ---- Pick 1 of 6 effects at random (0..5) ----
set /A EFFECT=%RANDOM% %% 6
set "ENAME=SCROLL"
if !EFFECT!==1 set "ENAME=BOUNCE"
if !EFFECT!==2 set "ENAME=PULSE"
if !EFFECT!==3 set "ENAME=SCANLINE"
if !EFFECT!==4 set "ENAME=STROBE"
if !EFFECT!==5 set "ENAME=CHROMA"

set "PAD=0"
if !EFFECT!==4 set /A PAD=!MAXPAD!/2
set "DIR=1"
set "TICK=0"
set "BLANK=                                                                                "

cls
if defined HIDE <nul set /p "=!HIDE!"

:loop
set /A TICK+=1

REM ---- Update motion/color per chosen effect ----
set "CLR=!C_HI!"
if !EFFECT!==0 (
    set /A PAD+=1
    if !PAD! GTR !MAXPAD! set "PAD=0"
)
if !EFFECT!==1 (
    set /A PAD+=DIR
    if !PAD! GEQ !MAXPAD! set "DIR=-1"
    if !PAD! LEQ 0 set "DIR=1"
)
if !EFFECT!==2 (
    set /A PAD+=1
    if !PAD! GTR !MAXPAD! set "PAD=0"
    set /A MOD=TICK %% 8
    if !MOD! GEQ 4 set "CLR=!C_LO!"
)
if !EFFECT!==3 (
    set /A SCAN=TICK %% !ROWS!
)
if !EFFECT!==4 (
    set /A STR_CLR=TICK %% 5
    for %%I in (0 1 2 3 4) do (
        if !STR_CLR!==%%I set "CLR=!STR%%I!"
    )
)
if !EFFECT!==5 (
    set /A PAD+=1
    if !PAD! GTR !MAXPAD! set "PAD=0"
    set /A FRAME_CLR=TICK %% 5
    for %%I in (0 1 2 3 4) do (
        if !FRAME_CLR!==%%I set "CLR=!PAL%%I!"
    )
)

set "SP="
for /L %%S in (1,1,!PAD!) do set "SP=!SP! "

if defined HOME (
    <nul set /p "=!HOME!"
) else (
    cls
)

for /L %%T in (1,1,!TOP_PAD!) do echo.
echo !C_HI!====================================================================================
for /L %%R in (1,1,!ROWS!) do (
    set "RC=!CLR!"
    if !EFFECT!==3 (
        set /A RI=%%R-1
        if !RI!==!SCAN! (
            set "RC=!C_YEL!"
        ) else (
            set "RC=!C_HI!"
        )
    )
    echo !RC!!SP!!ROW%%R!!BLANK:~0,24!
)
echo !C_HI!====================================================================================
echo.
echo !C_HI!                  Effect: !ENAME!    ^|    Press Ctrl+C to stop

ping -n 1 -w 60 127.0.0.1 >nul
goto :loop