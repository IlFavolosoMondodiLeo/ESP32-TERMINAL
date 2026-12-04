@ ECHO OFF
CHCP 65001 > NUL

REM --------------------------------------------------
REM ERRORLEVEL
REM --------------------------------------------------
REM 0	INSTRUCTION COMPLETED SUCCESSFULLY
REM 1	SERIAL PORT NOT FOUND
REM --------------------------------------------------

REM --------------------------------------------------
REM DEFAULT SERIAL PORT CONFIGURATION
REM --------------------------------------------------

SET PORT=COM1
SET BAUD=115200
SET PARITY=N
SET DATA=8
SET STOP=1
SET to=OFF
SET xon=OFF
SET odsr=OFF
SET octs=OFF
SET dtr=OFF
SET rts=OFF
SET idsr=OFF

REM --------------------------------------------------
REM VARIABLES
REM --------------------------------------------------

SET DAY=%DATE:~0,2%
SET MONTH=%DATE:~3,2%
SET YEAR=%DATE:~6,4%
SET HOURS=%TIME:~0,2%
SET MINUTES=%TIME:~3,2%
SET SECONDS=%TIME:~6,2%
SET HUNDREDTHS=%TIME:~9,2%
IF "%HOURS:~0,1%"==" " SET HOURS=0%HOURS:~1,1%

SET CODE=%YEAR%%MONTH%%DAY%
SET LOG=%CODE%.CSV

SET TEMPORARY=%TEMP%\TX

SET CONFIGURATION=%TEMPORARY%\CONFIGURATION.CMD
SET STATUS=%TEMPORARY%\STATUS.TXT
SET DETECTED=%TEMPORARY%\DETECTED.TXT

REM --------------------------------------------------
REM INSTALLATION
REM --------------------------------------------------

IF NOT EXIST %TEMPORARY% MKDIR %TEMPORARY%

IF EXIST %STATUS% DEL %STATUS%

REM --------------------------------------------------
REM SAVING SERIAL PORT CONFIGURATION
REM --------------------------------------------------

IF NOT EXIST %CONFIGURATION% (

	fsutil file createNew %TEMPORARY%\CONFIGURATION.CMD 0 > NUL

	>> %CONFIGURATION% ECHO SET PORT=%PORT%
	>> %CONFIGURATION% ECHO SET BAUD=%BAUD%
	>> %CONFIGURATION% ECHO SET PARITY=%PARITY%
	>> %CONFIGURATION% ECHO SET DATA=%DATA%
	>> %CONFIGURATION% ECHO SET STOP=%STOP%
	>> %CONFIGURATION% ECHO SET to=%to%
	>> %CONFIGURATION% ECHO SET xon=%xon%
	>> %CONFIGURATION% ECHO SET odsr=%odsr%
	>> %CONFIGURATION% ECHO SET octs=%octs%
	>> %CONFIGURATION% ECHO SET dtr=%dtr%
	>> %CONFIGURATION% ECHO SET rts=%rts%
	>> %CONFIGURATION% ECHO SET idsr=%idsr%

) ELSE (

	CALL %TEMPORARY%\CONFIGURATION.CMD

)

REM --------------------------------------------------
REM PARAMETERS
REM --------------------------------------------------

IF "%1"=="" GOTO HELP

IF "%1"=="/A" GOTO ABOUT
IF "%1"=="/I" GOTO INSTALL
IF "%1"=="/T" GOTO TEMPORARY
IF "%1"=="/U" GOTO UPDATE

IF "%1"=="/C" GOTO CONFIGURATION
IF "%1"=="/D" GOTO DETECT
IF "%1"=="/Q" GOTO QUIET
IF "%1"=="/H" GOTO HELP
IF "%1"=="/L" GOTO LOG
IF "%1"=="/S" GOTO STATUS
IF "%1"=="/V" GOTO VERBOSE

GOTO NORMAL

REM --------------------------------------------------
REM HIDDEN FUNCTIONS
REM --------------------------------------------------

: ABOUT

ECHO SERIAL TRANSMITTER 1.0
ECHO.
ECHO Il Favoloso Mondo di Leo
ECHO https://ilfavolosomondodileo.wordpress.com/
EXIT /B 0

: INSTALL
START C:\Windows\System32
EXIT /B 0

: TEMPORARY
START %TEMPORARY%
EXIT /B 0

: UPDATE
EXIT /B 0

REM --------------------------------------------------
REM COMMAND PROCESSING FUNCTIONS
REM --------------------------------------------------

: NORMAL

MODE %PORT% > %STATUS%
FIND "Nome di dispositivo non valido - %PORT%" %STATUS% > NUL
IF NOT "%ERRORLEVEL%"=="1" GOTO SEARCH

IF "%1"=="delay" (
	IF "%2"=="" (
		GOTO HELP
	) ELSE (
		millisleep.exe %2
		ECHO %1 %2
	)
) ELSE (
	ECHO %1 > %PORT% && ECHO %1
)

GOTO EXIT

: QUIET

MODE %PORT% > %STATUS%
FIND "Nome di dispositivo non valido - %PORT%" %STATUS% > NUL
IF NOT "%ERRORLEVEL%"=="1" GOTO SEARCH

IF "%2"=="" GOTO HELP

IF "%2"=="delay" (
	IF "%3"=="" GOTO HELP
	millisleep.exe %3
) ELSE (
	ECHO %2 > %PORT%
)

GOTO EXIT

: VERBOSE

MODE %PORT% > %STATUS%
FIND "Nome di dispositivo non valido - %PORT%" %STATUS% > NUL
IF NOT "%ERRORLEVEL%"=="1" GOTO SEARCH

IF "%2"=="" GOTO HELP

IF "%2"=="delay" (
	IF "%3"=="" GOTO HELP
	millisleep.exe %3
	ECHO %DAY%/%MONTH%/%YEAR% %HOURS%:%MINUTES%:%SECONDS%,%HUNDREDTHS% %2 %3
) ELSE (
	ECHO %2 > %PORT% && ECHO %DAY%/%MONTH%/%YEAR% %HOURS%:%MINUTES%:%SECONDS%,%HUNDREDTHS% %2
)

GOTO EXIT

: LOG

MODE %PORT% > %STATUS%
FIND "Nome di dispositivo non valido - %PORT%" %STATUS% > NUL
IF NOT "%ERRORLEVEL%"=="1" GOTO SEARCH

IF "%2"=="" GOTO HELP

IF NOT EXIST LOG MKDIR LOG
IF NOT EXIST LOG\%LOG% (
	fsutil file createNew LOG\%LOG% 0 > NUL
	IF EXIST LOG\%LOG% >> LOG\%LOG% ECHO DATE;TIME;COMMAND;PARAMETER;
)

IF "%2"=="delay" (
	IF "%3"=="" GOTO HELP
	millisleep.exe %3 && ECHO %DAY%/%MONTH%/%YEAR% %HOURS%:%MINUTES%:%SECONDS%,%HUNDREDTHS% %2 %3 && IF EXIST LOG\%LOG% >> LOG\%LOG% ECHO %DAY%/%MONTH%/%YEAR%;%HOURS%:%MINUTES%:%SECONDS%,%HUNDREDTHS%;%2;%3;
) ELSE (
	ECHO %2 > %PORT% && ECHO %DAY%/%MONTH%/%YEAR% %HOURS%:%MINUTES%:%SECONDS%,%HUNDREDTHS% %2 && IF EXIST LOG\%LOG% >> LOG\%LOG% ECHO %DAY%/%MONTH%/%YEAR%;%HOURS%:%MINUTES%:%SECONDS%,%HUNDREDTHS%;%2;;
)

GOTO EXIT

REM --------------------------------------------------
REM SERIAL PORT CONFIGURATION FUNCTIONS
REM --------------------------------------------------

: SEARCH
ECHO Device %PORT% is not currently available.
GOTO DETECT

: CONFIGURATION

IF "%2"=="" GOTO HELP
IF "%3"=="" GOTO HELP

SET PORT=%2
SET BAUD=%3

MODE %PORT% > %STATUS%
FIND "Nome di dispositivo non valido - %PORT%" %STATUS% > NUL
IF "%ERRORLEVEL%"=="1" (

	MODE %2: BAUD=%3 PARITY=N DATA=8 STOP=1 > NUL

	IF EXIST %CONFIGURATION% DEL %CONFIGURATION%

	fsutil file createNew %TEMPORARY%\CONFIGURATION.CMD 0 > NUL

	>> %CONFIGURATION% ECHO SET PORT=%PORT%
	>> %CONFIGURATION% ECHO SET BAUD=%BAUD%
	>> %CONFIGURATION% ECHO SET PARITY=%PARITY%
	>> %CONFIGURATION% ECHO SET DATA=%DATA%
	>> %CONFIGURATION% ECHO SET STOP=%STOP%
	>> %CONFIGURATION% ECHO SET to=%to%
	>> %CONFIGURATION% ECHO SET xon=%xon%
	>> %CONFIGURATION% ECHO SET odsr=%odsr%
	>> %CONFIGURATION% ECHO SET octs=%octs%
	>> %CONFIGURATION% ECHO SET dtr=%dtr%
	>> %CONFIGURATION% ECHO SET rts=%rts%
	>> %CONFIGURATION% ECHO SET idsr=%idsr%

	IF EXIST %STATUS% DEL %STATUS%

	GOTO STATUS

) ELSE (

	ECHO Device %PORT% is not currently available.

	IF EXIST %STATUS% DEL %STATUS%

	EXIT /B 1

)

GOTO EXIT

: DETECT

SETLOCAL ENABLEDELAYEDEXPANSION

IF EXIST %STATUS% DEL %STATUS%
IF EXIST %DETECTED% DEL %DETECTED%

FOR /L %%A IN (1,1,256) DO (
	MODE COM%%A > %STATUS%
	FIND "Nome di dispositivo non valido - COM%%A" %STATUS% > NUL
	IF "!ERRORLEVEL!"=="1" >> %DETECTED% ECHO 	• COM%%A
)

IF EXIST %DETECTED% (

	ECHO.
	ECHO DETECTED SERIAL PORTS:
	ECHO.
	TYPE %DETECTED%

) ELSE (

	ECHO.
	ECHO NO SERIAL PORTS DETECTED

)

IF EXIST %STATUS% DEL %STATUS%
IF EXIST %DETECTED% DEL %DETECTED%

SETLOCAL DISABLEDELAYEDEXPANSION

EXIT /B 0

: STATUS

ECHO.
ECHO Status for device %PORT%:
ECHO -----------------------
ECHO     Baud:		%BAUD%
ECHO     Parity:		%PARITY%
ECHO     Data Bits:		%DATA%
ECHO     Stop Bits:		%STOP%
ECHO     Timeout:		%to%
ECHO     XON/XOFF:		%xon%
ECHO     CTS handshaking:	%octs%
ECHO     DSR handshaking:	%odsr%
ECHO     DSR sensitivity:	%idsr%
ECHO     DTR circuit:	%dtr%
ECHO     RTS circuit:	%rts%

EXIT /B 0

REM --------------------------------------------------
REM HELP
REM --------------------------------------------------

: HELP

ECHO.
ECHO SERIAL TRANSMITTER 1.0
ECHO.
ECHO TX [PARAMETER] [COMMAND]
ECHO.
ECHO 	[/PARAMETER]	ONE OF THE PARAMETERS SHOWN BELOW
ECHO 	[COMMAND]	COMMAND TO SEND TO THE SERIAL PORT
ECHO.
ECHO PARAMETERS:
ECHO.
ECHO 	/C	CONFIGURE SERIAL PORT
ECHO 	/D	DETECTS INSTALLED SERIAL PORTS
ECHO 	/H	DISPLAY THIS HELP MESSAGE
ECHO 	/L	SAVE EXECUTION DETAILS TO A LOG FILE
ECHO 	/Q	QUIET MODE
ECHO 	/S	SHOW CURRENT SERIAL PORT CONFIGURATION
ECHO 	/V	VERBOSE MODE
ECHO.
ECHO SYNTAX:
ECHO 	TX /C ^<PORT^> ^<BAUD^>
ECHO 	TX /D
ECHO 	TX /H
ECHO 	TX /L ^<COMMAND^>
ECHO 	TX /Q ^<COMMAND^>
ECHO 	TX /S
ECHO 	TX /V ^<COMMAND^>
ECHO.
ECHO USAGE EXAMPLES:
ECHO.
ECHO 	TX /C COM3 115200
ECHO 	TX /D
ECHO 	TX /H
ECHO 	TX /L green_led_toggle
ECHO 	TX /Q yellow_led_toggle
ECHO 	TX /S
ECHO 	TX /V red_led_toggle
ECHO.
ECHO BATCH FILE EXAMPLE:
ECHO.
ECHO 	CALL TX /C COM3 115200
ECHO.
ECHO 	: LOOP
ECHO.
ECHO 	CALL TX green_led_on
ECHO 	CALL TX yellow_led_on
ECHO 	CALL TX red_led_on
ECHO 	CALL TX delay 500
ECHO 	CALL TX green_led_off
ECHO 	CALL TX yellow_led_off
ECHO 	CALL TX red_led_off
ECHO 	CALL TX delay 500
ECHO.
ECHO 	GOTO LOOP
ECHO.
ECHO NOTE:
ECHO.
ECHO 	SERIAL PORT CONFIGURATION REMAINS SAVED FOR FUTURE SESSIONS
ECHO.
ECHO ABOUT:
ECHO.
ECHO 	Il Favoloso Mondo di Leo
ECHO 	https://ilfavolosomondodileo.wordpress.com/

EXIT /B 0

: EXIT
