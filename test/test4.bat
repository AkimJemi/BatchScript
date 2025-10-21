@echo off
setlocal enabledelayedexpansion

:newgame
set a1=1
set a2=2
set a3=3
set a4=4
set a5=5
set a6=6
set a7=7
set a8=8
set a9=9
set l=X
set /a zz=0
cls

:display1
echo %a7% %a8% %a9%
echo %a4% %a5% %a6%
echo %a1% %a2% %a3%

set /p myt=Where would you like to go? (choose a number and press enter)

:: Check for valid input and if the spot is still available
if "!a%myt%!" equ "%myt%" (
    set a%myt%=%l%
    goto check%l%
)

:: If input is invalid, loop back
echo Invalid move. Please choose an empty number (1-9).
goto display1


:checkx
set /a zz=zz+1
if %zz% geq 9 goto draw

:: Win conditions for X (Note: X+X+X compares the concatenated string to 'X+X+X')
if %a7%%a8%%a9% equ X+X+X goto winx
if %a4%%a5%%a6% equ X+X+X goto winx
if %a1%%a2%%a3% equ X+X+X goto winx
if %a7%%a5%%a3% equ X+X+X goto winx
if %a1%%a5%%a9% equ X+X+X goto winx
if %a7%%a4%%a1% equ X+X+X goto winx
if %a8%%a5%%a2% equ X+X+X goto winx
if %a9%%a6%%a3% equ X+X+X goto winx

:: Switch player to O
set l=O
goto display1


:checko
set /a zz=zz+1
if %zz% geq 9 goto draw

:: Win conditions for O
if %a7%%a8%%a9% equ O+O+O goto wino
if %a4%%a5%%a6% equ O+O+O goto wino
if %a1%%a2%%a3% equ O+O+O goto wino
if %a7%%a5%%a3% equ O+O+O goto wino
if %a1%%a5%%a9% equ O+O+O goto wino
if %a7%%a4%%a1% equ O+O+O goto wino
if %a8%%a5%%a2% equ O+O+O goto wino
if %a9%%a6%%a3% equ O+O+O goto wino

:: Switch player to X (MISSING LINE IN YOUR ORIGINAL SCRIPT)
set l=X
goto display1


:winx
cls
echo PLAYER X WINS!
**echo %a7% %a8% %a9%**
**echo %a4% %a5% %a6%**
**echo %a1% %a2% %a3%**
**pause**
**goto newgame**


:wino
cls
echo PLAYER O WINS!
**echo %a7% %a8% %a9%**
**echo %a4% %a5% %a6%**
**echo %a1% %a2% %a3%**
**pause**
**goto newgame**


:draw
cls
echo The game is a draw!
**echo %a7% %a8% %a9%**
**echo %a4% %a5% %a6%**
**echo %a1% %a2% %a3%**
**pause**
**goto newgame**