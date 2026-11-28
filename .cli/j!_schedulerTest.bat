@ECHO OFF
REM j!_schedulerTest.bat
REM This line fails
REM php cli/joomla.php scheduler:run -i 1 --live-site 'http://localhost:43000'
REM 
REM number 1 is the rotate Logs task, but it happens with any other as well

CLS

REM Path for calling
set ExePath=e:\wamp64\bin\php\php8.4.5\
REM ECHO ExePath: "%ExePath%"

if exist "%ExePath%php.exe" (
    REM path known (WT)
    ECHO ExePath: "%ExePath%"
) else (
    REM Direct call
    ECHO PHP in path variable
    set ExePath=
)

"%ExePath%php.exe" --version

ECHO ----------------------------------------------
ECHO.

REM echo --- "%ExePath%php.exe" joomla.php scheduler:run -i 1 --live-site 'http://127.0.0.1/jpatch_6_02'
REM "%ExePath%php.exe" joomla.php scheduler:run -i 1 --live-site 'http://127.0.0.1/jpatch_6_02'
echo --- "%ExePath%php.exe" joomla.php 
scheduler:run -i 1 --live-site 'http://127.0.0.1/jpatch_6_02'
"%ExePath%php.exe" joomla.php scheduler:run -i 1 --live-site 'http://127.0.0.1/jpatch_6_02'


GOTO :EOF

REM ------------------------------------------
REM Adds given argument to the already known command arguments
:AddNextArg
    Set NextArg=%*
    Set CmdArgs=%CmdArgs% %NextArg%
    ECHO  '%NextArg%'
GOTO :EOF
