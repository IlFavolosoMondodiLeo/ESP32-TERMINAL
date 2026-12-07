@ ECHO OFF

SET OS=UNKNOWN
VER | FIND "Microsoft Windows [Versione 10.0.19045.7846]" > NUL && SET "OS=Windows_10" > NUL
VER | FIND "Microsoft Windows [Versione 10.0.26200.9974]" > NUL && SET "OS=Windows_11" > NUL

SET TITLE=UTF-8 (OPERATING SYSTEM DETECT)
SET COLOR=0B
SET DELAY=1000

TITLE ESP32 TERMINAL - %TITLE%
COLOR %COLOR%
CHCP 65001 > NUL
CLS

REM CTRL +	ZOOM IN
REM CTRL -	ZOOM OUT
REM CTRL 0	DEFAULT ZOOM

CALL TX.BAT /Q green_led_off
CALL TX.BAT /Q yellow_led_off
CALL TX.BAT /Q red_led_off
CLS
IF "%OS%"=="UNKNOWN" ECHO ○ ○ ○
IF "%OS%"=="Windows_10" ECHO ○ ○ ○
IF "%OS%"=="Windows_11" ECHO ○ ○ ○
CALL TX.BAT /Q delay %DELAY%

: LOOP

CALL TX.BAT /Q green_led_on
CALL TX.BAT /Q yellow_led_off
CALL TX.BAT /Q red_led_off
CLS
IF "%OS%"=="UNKNOWN" ECHO * ○ ○
IF "%OS%"=="Windows_10" ECHO • ○ ○
IF "%OS%"=="Windows_11" ECHO ⬤ ○ ○
CALL TX.BAT /Q delay %DELAY%

CALL TX.BAT /Q green_led_off
CALL TX.BAT /Q yellow_led_on
CALL TX.BAT /Q red_led_off
CLS
IF "%OS%"=="UNKNOWN" ECHO ○ * ○
IF "%OS%"=="Windows_10" ECHO ○ • ○
IF "%OS%"=="Windows_11" ECHO ○ ⬤ ○
CALL TX.BAT /Q delay %DELAY%

CALL TX.BAT /Q green_led_off
CALL TX.BAT /Q yellow_led_off
CALL TX.BAT /Q red_led_on
CLS
IF "%OS%"=="UNKNOWN" ECHO ○ ○ *
IF "%OS%"=="Windows_10" ECHO ○ ○ •
IF "%OS%"=="Windows_11" ECHO ○ ○ ⬤
CALL TX.BAT /Q delay %DELAY%

CALL TX.BAT /Q green_led_off
CALL TX.BAT /Q yellow_led_on
CALL TX.BAT /Q red_led_off
CLS
IF "%OS%"=="UNKNOWN" ECHO ○ * ○
IF "%OS%"=="Windows_10" ECHO ○ • ○
IF "%OS%"=="Windows_11" ECHO ○ ⬤ ○
CALL TX.BAT /Q delay %DELAY%

GOTO LOOP