@ ECHO OFF

CLS

SET SEPARATOR=------------------------------------------------------------------------------------------------------------------------

SET TITLE=ESP32 TERMINAL - TEST SCRIPT
SET COLOR=0E

SET PAUSE=500

TITLE %TITLE%
COLOR %COLOR%

ECHO %SEPARATOR%
ECHO %TITLE%
ECHO Il Favoloso Mondo di Leo
ECHO https://ilfavolosomondodileo.wordpress.com/
ECHO %SEPARATOR%

CALL TX.BAT green_led_on
CALL TX.BAT yellow_led_off
CALL TX.BAT red_led_off

CALL TX.BAT delay %PAUSE%

CALL TX.BAT green_led_off
CALL TX.BAT yellow_led_on
CALL TX.BAT red_led_off

CALL TX.BAT delay %PAUSE%

CALL TX.BAT green_led_off
CALL TX.BAT yellow_led_off
CALL TX.BAT red_led_on

CALL TX.BAT delay %PAUSE%

CALL TX.BAT green_led_off
CALL TX.BAT yellow_led_on
CALL TX.BAT red_led_off

CALL TX.BAT delay %PAUSE%
