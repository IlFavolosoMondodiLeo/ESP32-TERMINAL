@ ECHO OFF
TITLE ESP32 TERMINAL
COLOR 02
CHCP 65001 > NUL
CLS

REM --------------------------------------------------
REM CUSTOMIZABLE VARIABLES
REM --------------------------------------------------

SET PORT=COM3
SET BAUD=115200
SET CUSTOM=NO
SET DELAY=5000
SET PAUSE=ON

REM --------------------------------------------------
REM VARIABLES
REM --------------------------------------------------

SET SEPARATOR=------------------------------------------------------------------------------------------------------------------------

REM --------------------------------------------------
REM OPERATING SYSTEM DETECTION
REM --------------------------------------------------

SET OS=UNKNOWN

VER | FIND "Microsoft Windows [Versione 10.0.19045.7846]" > NUL && SET "OS=Windows_10" > NUL
VER | FIND "Microsoft Windows [Versione 10.0.26200.9974]" > NUL && SET "OS=Windows_11" > NUL

REM --------------------------------------------------
REM INSTALLATION
REM --------------------------------------------------

SET INSTALLATION=UNKNOWN

IF NOT EXIST C:\Windows\System32\millisleep.exe SET INSTALLATION=INCOMPLETE
IF NOT EXIST C:\Windows\System32\TX.BAT SET INSTALLATION=INCOMPLETE
IF NOT EXIST UNKNOWN.TITLE SET INSTALLATION=INCOMPLETE
IF NOT EXIST Windows_10.TITLE SET INSTALLATION=INCOMPLETE
IF NOT EXIST Windows_11.TITLE SET INSTALLATION=INCOMPLETE

IF NOT EXIST "BAUD" SET INSTALLATION=INCOMPLETE
IF NOT EXIST "COMMANDS" SET INSTALLATION=INCOMPLETE
IF NOT EXIST "PARAMETERS" SET INSTALLATION=INCOMPLETE
IF NOT EXIST "PORTS" SET INSTALLATION=INCOMPLETE

IF NOT EXIST "PROGRAMS" SET INSTALLATION=INCOMPLETE
IF NOT EXIST "PROGRAMS\LOOP.BAT" SET INSTALLATION=INCOMPLETE

IF "%INSTALLATION%"=="INCOMPLETE" ( GOTO INSTALLATION ) ELSE ( GOTO CONFIGURATION )

: INSTALLATION

IF NOT EXIST PORTS MKDIR PORTS
IF NOT EXIST BAUD MKDIR BAUD
IF NOT EXIST COMMANDS MKDIR COMMANDS
IF NOT EXIST PARAMETERS MKDIR PARAMETERS
IF NOT EXIST PROGRAMS MKDIR PROGRAMS

REM --------------------------------------------------
REM INSTALLATION > SERIAL TRANSMITTER
REM --------------------------------------------------

IF NOT EXIST C:\Windows\System32\millisleep.exe COPY /Y millisleep.exe C:\Windows\System32\millisleep.exe
IF NOT EXIST C:\Windows\System32\TX.BAT COPY /Y TX.BAT C:\Windows\System32\TX.BAT

REM --------------------------------------------------
REM INSTALLATION > PROGRAM TITLE
REM --------------------------------------------------

IF NOT EXIST UNKNOWN.TITLE (

	fsutil file createNew UNKNOWN.TITLE 0 > NUL

	>> UNKNOWN.TITLE ECHO %SEPARATOR%
	>> UNKNOWN.TITLE ECHO.
	>> UNKNOWN.TITLE ECHO  ESP32 TERMINAL
	>> UNKNOWN.TITLE ECHO.
	>> UNKNOWN.TITLE ECHO  Il Favoloso Mondo di Leo
	>> UNKNOWN.TITLE ECHO  https://ilfavolosomondodileo.wordpress.com/
	>> UNKNOWN.TITLE ECHO.
	>> UNKNOWN.TITLE ECHO %SEPARATOR%

)

IF NOT EXIST Windows_10.TITLE (

	fsutil file createNew Windows_10.TITLE 0 > NUL

	>> Windows_10.TITLE ECHO %SEPARATOR%
	>> Windows_10.TITLE ECHO.
	>> Windows_10.TITLE ECHO ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ 
	>> Windows_10.TITLE ECHO ░░▒    ░░▒    ░░▒░░▓    ░░▓    ░░▓ 
	>> Windows_10.TITLE ECHO ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ 
	>> Windows_10.TITLE ECHO ░░▒       ░░▓ ░░▒       ░░▓ ░░▒    
	>> Windows_10.TITLE ECHO ░░░░░▓ ░░░░░▓ ░░▒    ░░░░░▓ ░░░░░▓ 
	>> Windows_10.TITLE ECHO.
	>> Windows_10.TITLE ECHO                     • • • TERMINAL ○ ○ ○
	>> Windows_10.TITLE ECHO.
	>> Windows_10.TITLE ECHO Il Favoloso Mondo di Leo
	>> Windows_10.TITLE ECHO https://ilfavolosomondodileo.wordpress.com/
	>> Windows_10.TITLE ECHO.
	>> Windows_10.TITLE ECHO %SEPARATOR%

)

IF NOT EXIST "Windows_11.TITLE" (

	fsutil file createNew Windows_11.TITLE 0 > NUL

	>> Windows_11.TITLE ECHO %SEPARATOR%
	>> Windows_11.TITLE ECHO.
	>> Windows_11.TITLE ECHO ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ 
	>> Windows_11.TITLE ECHO ░░▒    ░░▒    ░░▒░░▓    ░░▓    ░░▓ 
	>> Windows_11.TITLE ECHO ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ ░░░░░▓ 
	>> Windows_11.TITLE ECHO ░░▒       ░░▓ ░░▒       ░░▓ ░░▒    
	>> Windows_11.TITLE ECHO ░░░░░▓ ░░░░░▓ ░░▒    ░░░░░▓ ░░░░░▓ 
	>> Windows_11.TITLE ECHO.
	>> Windows_11.TITLE ECHO                     ◯ ◯ ◯ TERMINAL ⬤ ⬤ ⬤
	>> Windows_11.TITLE ECHO.
	>> Windows_11.TITLE ECHO Il Favoloso Mondo di Leo
	>> Windows_11.TITLE ECHO https://ilfavolosomondodileo.wordpress.com/
	>> Windows_11.TITLE ECHO.
	>> Windows_11.TITLE ECHO %SEPARATOR%

)

REM --------------------------------------------------
REM INSTALLATION > SERIAL PORTS
REM --------------------------------------------------

FOR /L %%A IN (1,1,256) DO (
	IF NOT EXIST PORTS\COM%%A fsutil file createNew PORTS\COM%%A 0 > NUL
)

REM --------------------------------------------------
REM INSTALLATION > SUPPORTED BAUD RATES
REM --------------------------------------------------

IF NOT EXIST BAUD\300 fsutil file createNew BAUD\300 0 > NUL
IF NOT EXIST BAUD\1200 fsutil file createNew BAUD\1200 0 > NUL
IF NOT EXIST BAUD\2400 fsutil file createNew BAUD\2400 0 > NUL
IF NOT EXIST BAUD\4800 fsutil file createNew BAUD\4800 0 > NUL
IF NOT EXIST BAUD\9600 fsutil file createNew BAUD\9600 0 > NUL
IF NOT EXIST BAUD\19200 fsutil file createNew BAUD\19200 0 > NUL
IF NOT EXIST BAUD\38400 fsutil file createNew BAUD\38400 0 > NUL
IF NOT EXIST BAUD\57600 fsutil file createNew BAUD\57600 0 > NUL
IF NOT EXIST BAUD\74880 fsutil file createNew BAUD\74880 0 > NUL
IF NOT EXIST BAUD\115200 fsutil file createNew BAUD\115200 0 > NUL
IF NOT EXIST BAUD\230400 fsutil file createNew BAUD\230400 0 > NUL
IF NOT EXIST BAUD\250000 fsutil file createNew BAUD\250000 0 > NUL
IF NOT EXIST BAUD\500000 fsutil file createNew BAUD\500000 0 > NUL
IF NOT EXIST BAUD\1000000 fsutil file createNew BAUD\1000000 0 > NUL
IF NOT EXIST BAUD\2000000 fsutil file createNew BAUD\2000000 0 > NUL

REM --------------------------------------------------
REM INSTALLATION > SUPPORTED SERIAL COMMANDS
REM --------------------------------------------------

IF "%CUSTOM%"=="NO" (

	IF NOT EXIST COMMANDS\green_led_on fsutil file createNew COMMANDS\green_led_on 0 > NUL
	IF NOT EXIST COMMANDS\green_led_off fsutil file createNew COMMANDS\green_led_off 0 > NUL
	IF NOT EXIST COMMANDS\green_led_toggle fsutil file createNew COMMANDS\green_led_toggle 0 > NUL
	IF NOT EXIST COMMANDS\green_led_blink fsutil file createNew COMMANDS\green_led_blink 0 > NUL
	IF NOT EXIST COMMANDS\yellow_led_on fsutil file createNew COMMANDS\yellow_led_on 0 > NUL
	IF NOT EXIST COMMANDS\yellow_led_off fsutil file createNew COMMANDS\yellow_led_off 0 > NUL
	IF NOT EXIST COMMANDS\yellow_led_toggle fsutil file createNew COMMANDS\yellow_led_toggle 0 > NUL
	IF NOT EXIST COMMANDS\yellow_led_blink fsutil file createNew COMMANDS\yellow_led_blink 0 > NUL
	IF NOT EXIST COMMANDS\red_led_on fsutil file createNew COMMANDS\red_led_on 0 > NUL
	IF NOT EXIST COMMANDS\red_led_off fsutil file createNew COMMANDS\red_led_off 0 > NUL
	IF NOT EXIST COMMANDS\red_led_toggle fsutil file createNew COMMANDS\red_led_toggle 0 > NUL
	IF NOT EXIST COMMANDS\red_led_blink fsutil file createNew COMMANDS\red_led_blink 0 > NUL
	IF NOT EXIST COMMANDS\all_led_on fsutil file createNew COMMANDS\all_led_on 0 > NUL
	IF NOT EXIST COMMANDS\all_led_off fsutil file createNew COMMANDS\all_led_off 0 > NUL
	IF NOT EXIST COMMANDS\all_led_toggle fsutil file createNew COMMANDS\all_led_toggle 0 > NUL
	IF NOT EXIST COMMANDS\all_led_blink fsutil file createNew COMMANDS\all_led_blink 0 > NUL
	IF NOT EXIST COMMANDS\000 fsutil file createNew COMMANDS\000 0 > NUL
	IF NOT EXIST COMMANDS\001 fsutil file createNew COMMANDS\001 0 > NUL
	IF NOT EXIST COMMANDS\010 fsutil file createNew COMMANDS\010 0 > NUL
	IF NOT EXIST COMMANDS\011 fsutil file createNew COMMANDS\011 0 > NUL
	IF NOT EXIST COMMANDS\100 fsutil file createNew COMMANDS\100 0 > NUL
	IF NOT EXIST COMMANDS\101 fsutil file createNew COMMANDS\101 0 > NUL
	IF NOT EXIST COMMANDS\110 fsutil file createNew COMMANDS\110 0 > NUL
	IF NOT EXIST COMMANDS\111 fsutil file createNew COMMANDS\111 0 > NUL
	IF NOT EXIST COMMANDS\delay fsutil file createNew COMMANDS\delay 0 > NUL

)

REM --------------------------------------------------
REM INSTALLATION > EXAMPLE SCRIPTS
REM --------------------------------------------------

IF NOT EXIST PROGRAMS\LOOP.BAT (

	fsutil file createNew PROGRAMS\LOOP.BAT 0 > NUL

	>> PROGRAMS\LOOP.BAT ECHO ^@ ECHO OFF
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CLS
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO SET SEPARATOR=------------------------------------------------------------------------------------------------------------------------
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO SET TITLE=ESP32 TERMINAL - TEST SCRIPT
	>> PROGRAMS\LOOP.BAT ECHO SET COLOR=0E
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO SET PAUSE=500
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO TITLE %%TITLE%%
	>> PROGRAMS\LOOP.BAT ECHO COLOR %%COLOR%%
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO ECHO %%SEPARATOR%%
	>> PROGRAMS\LOOP.BAT ECHO ECHO %%TITLE%%
	>> PROGRAMS\LOOP.BAT ECHO ECHO Il Favoloso Mondo di Leo
	>> PROGRAMS\LOOP.BAT ECHO ECHO https://ilfavolosomondodileo.wordpress.com/
	>> PROGRAMS\LOOP.BAT ECHO ECHO %%SEPARATOR%%
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT green_led_on
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT yellow_led_off
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT red_led_off
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT delay %%PAUSE%%
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT green_led_off
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT yellow_led_on
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT red_led_off
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT delay %%PAUSE%%
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT green_led_off
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT yellow_led_off
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT red_led_on
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT delay %%PAUSE%%
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT green_led_off
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT yellow_led_on
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT red_led_off
	>> PROGRAMS\LOOP.BAT ECHO.
	>> PROGRAMS\LOOP.BAT ECHO CALL TX.BAT delay %%PAUSE%%

)

REM --------------------------------------------------
REM SERIAL PORT CONFIGURATION
REM --------------------------------------------------

: CONFIGURATION

CLS

IF EXIST %OS%.TITLE TYPE %OS%.TITLE

SETLOCAL ENABLEDELAYEDEXPANSION

IF NOT EXIST CONFIGURATION.BAT (

	CD PORTS
	SET /P PORT=PORT		

	CD ..\BAUD
	SET /P BAUD=BAUD		

	CD ..

	fsutil file createNew CONFIGURATION.BAT 0 > NUL

	>> CONFIGURATION.BAT ECHO SET PORT=!PORT!
	>> CONFIGURATION.BAT ECHO SET BAUD=!BAUD!

) ELSE (

	CALL CONFIGURATION.BAT

)

SETLOCAL DISABLEDELAYEDEXPANSION

CLS

IF EXIST %OS%.TITLE TYPE %OS%.TITLE

CALL TX /C %PORT% %BAUD%

IF "%ERRORLEVEL%"=="1" (

	IF EXIST CONFIGURATION.BAT DEL CONFIGURATION.BAT

	SET PORT=COM3
	SET BAUD=115200

	ECHO.
	ECHO Press any key to continue . . . & PAUSE > NUL

	GOTO CONFIGURATION

)

ECHO.
ECHO Press any key to continue . . . & PAUSE > NUL

REM --------------------------------------------------
REM COMMAND TRANSMISSION
REM --------------------------------------------------

: TRANSMISSION

COLOR 02

SET COMMAND=
SET PARAMETER=
SET PROGRAM=

CLS

IF EXIST %OS%.TITLE TYPE %OS%.TITLE

CD COMMANDS
SET /P COMMAND=COMMAND		

CD ..\PARAMETERS
IF "%COMMAND%"=="delay" SET /P PARAMETER=PARAMETER	

CD ..\PROGRAMS
IF "%COMMAND%"=="ONCE" SET /P PROGRAM=PROGRAM		
IF "%COMMAND%"=="LOOP" SET /P PROGRAM=PROGRAM		
SET PROGRAM=%PROGRAM:"=%
CD ..

ECHO %SEPARATOR%

IF "%COMMAND%"=="" (
	ECHO UNKNOWN COMMAND
) ELSE IF "%COMMAND%"==" " (
	ECHO UNKNOWN COMMAND
) ELSE IF "%COMMAND%"=="HELP" (
	GOTO HELP
) ELSE IF "%COMMAND%"=="DETECT" (
	GOTO DETECT
) ELSE IF "%COMMAND%"=="ONCE" (
	GOTO ONCE
) ELSE IF "%COMMAND%"=="LOOP" (
	GOTO LOOP
) ELSE IF "%COMMAND%"=="EXIT" (
	GOTO EXIT
) ELSE IF "%COMMAND:~0,5%"=="delay" (
	GOTO delay
) ELSE IF EXIST COMMANDS\%COMMAND% (
	CALL TX /V %COMMAND%
) ELSE (
	ECHO UNKNOWN COMMAND
)

IF "%PAUSE%"=="ON" (
	ECHO.
	ECHO Press any key to continue . . . & PAUSE > NUL
)

GOTO TRANSMISSION

REM --------------------------------------------------
REM COMMAND PROCESSING
REM --------------------------------------------------

: delay

SET NUMBER=UNKNOWN

IF "%COMMAND:~6,1%"=="0" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="1" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="2" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="3" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="4" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="5" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="6" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="7" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="8" SET NUMBER=YES
IF "%COMMAND:~6,1%"=="9" SET NUMBER=YES

IF "%COMMAND:~0,6%"=="delay " (

	IF "%NUMBER%"=="YES" CALL TX %COMMAND%
	IF "%NUMBER%"=="UNKNOWN" CALL TX %COMMAND% %DELAY%

) ELSE (

	IF "%PARAMETER%"=="" (
		CALL TX %COMMAND% %DELAY%
	) ELSE (
		CALL TX %COMMAND% %PARAMETER%
	)

)

SET NUMBER=UNKNOWN

IF "%PAUSE%"=="ON" (
	ECHO.
	ECHO Press any key to continue . . . & PAUSE > NUL
)

GOTO TRANSMISSION

: HELP

CLS

IF EXIST %OS%.TITLE TYPE %OS%.TITLE

IF EXIST HELP.TXT ( TYPE HELP.TXT ) ELSE ( ECHO HELP.TXT NOT FOUND )

ECHO.
ECHO Press any key to continue . . . & PAUSE > NUL

GOTO TRANSMISSION

: DETECT

CLS

IF EXIST %OS%.TITLE TYPE %OS%.TITLE

CALL TX /D

ECHO.
ECHO Press any key to continue . . . & PAUSE > NUL

GOTO TRANSMISSION

: ONCE

IF "%PROGRAM%"=="" ( SET "ERROR=000" & GOTO ERROR )
IF "%PROGRAM%"==" " ( SET "ERROR=001" & GOTO ERROR )

IF EXIST "PROGRAMS\%PROGRAM%" (
	CALL "PROGRAMS\%PROGRAM%"
) ELSE (
	SET "ERROR=002" & GOTO ERROR
)

CLS

IF EXIST %OS%.TITLE TYPE %OS%.TITLE

ECHO COMMAND		%COMMAND%
ECHO PROGRAM		%PROGRAM%
ECHO %SEPARATOR%
ECHO.
ECHO SCRIPT EXECUTED SUCCESSFULLY
ECHO.
ECHO Press any key to continue . . . & PAUSE > NUL

GOTO TRANSMISSION

: LOOP

IF "%PROGRAM%"=="" ( SET "ERROR=003" & GOTO ERROR )
IF "%PROGRAM%"==" " ( SET "ERROR=004" & GOTO ERROR )

IF EXIST "PROGRAMS\%PROGRAM%" (
	: AGAIN
	CALL "PROGRAMS\%PROGRAM%"
	GOTO AGAIN
) ELSE (
	SET "ERROR=005" & GOTO ERROR
)

GOTO TRANSMISSION

REM --------------------------------------------------
REM ERROR HANDLING
REM --------------------------------------------------

: ERROR

ECHO ERROR
ECHO.
ECHO ERROR CODE	[%ERROR%]
ECHO.
IF "%ERROR%"=="000" ECHO PROGRAM NOT FOUND
IF "%ERROR%"=="001" ECHO PROGRAM NOT FOUND
IF "%ERROR%"=="002" ECHO PROGRAM NOT FOUND
IF "%ERROR%"=="003" ECHO PROGRAM NOT FOUND
IF "%ERROR%"=="004" ECHO PROGRAM NOT FOUND
IF "%ERROR%"=="005" ECHO PROGRAM NOT FOUND

ECHO.
ECHO Press any key to continue . . . & PAUSE > NUL

GOTO TRANSMISSION

REM --------------------------------------------------
REM PROGRAM EXIT
REM --------------------------------------------------

: EXIT

EXIT



