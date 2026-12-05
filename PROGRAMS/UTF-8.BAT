@ ECHO OFF

SET TITLE=UTF-8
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
ECHO ○ ○ ○
CALL TX.BAT /Q delay %DELAY%

: LOOP

CALL TX.BAT /Q green_led_on
CALL TX.BAT /Q yellow_led_off
CALL TX.BAT /Q red_led_off
CLS
ECHO ⬤ ○ ○
CALL TX.BAT /Q delay %DELAY%

CALL TX.BAT /Q green_led_off
CALL TX.BAT /Q yellow_led_on
CALL TX.BAT /Q red_led_off
CLS
ECHO ○ ⬤ ○
CALL TX.BAT /Q delay %DELAY%

CALL TX.BAT /Q green_led_off
CALL TX.BAT /Q yellow_led_off
CALL TX.BAT /Q red_led_on
CLS
ECHO ○ ○ ⬤
CALL TX.BAT /Q delay %DELAY%

CALL TX.BAT /Q green_led_off
CALL TX.BAT /Q yellow_led_on
CALL TX.BAT /Q red_led_off
CLS
ECHO ○ ⬤ ○
CALL TX.BAT /Q delay %DELAY%

GOTO LOOP