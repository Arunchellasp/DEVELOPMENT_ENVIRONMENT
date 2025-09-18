@echo off

::
:: --- Usage notes
:: 
:: Call this script from command line after MSVC build tools are added
:: to path. By default if no options are passed, the msvc debugger is used.
:: 
:: Below is the list of possible ways to call this script:
:: debug
:: debug msvc
:: debug rdbg
:: debug raddbg
::

::
:: --- Unpack arguments
::

for %%a in (%*) do set "%%a=1"
if not "%msvc%"=="1" if not "%rdbg%"=="1" if not "%raddbg%"=="1" set msvc=1
if "%msvc%"=="1" echo [msvc debug]
if "%rdbg%"=="1" echo [remedybg debug]
if "%raddbg%"=="1" echo [raddbg debug]

::
:: --- Set debugger flags
::

set exe=%_build_%\%_project_name_%.exe
:: set exe=%_utils_%\license.exe

set msvc_sln_file=%_config_%\%_project_name_%.sln
if exist "%msvc_sln_file%" (
	set msvc_flags="%msvc_sln_file%"
) else (
	set msvc_flags=/DebugExe "%exe%"
)

set rdbg_flags=--settings "%_config_%"
set rdbg_session_file=%_config_%\project.rdbg
if exist "%rdbg_session_file%" (
	set rdbg_flags=%rdbg_flags% -q "%rdbg_session_file%"
) else (
	set rdbg_flags=%rdbg_flags% -q "%exe%"
)

set raddbg_flags=--project:%_config_%\project.raddbg %exe%

::
:: --- Choose debugger
::

if "%msvc%"=="1" set debugger=start devenv
if "%msvc%"=="1" set debugger_flags=%msvc_flags%
if "%msvc%"=="1" echo After debugging, save sln to "%msvc_sln_file%".

if "%rdbg%"=="1" set debugger=start remedybg
if "%rdbg%"=="1" set debugger_flags=%rdbg_flags%
if "%rdbg%"=="1" echo After debugging, save session to "%rdbg_session_file%".

if "%raddbg%"=="1" set debugger=start raddbg
if "%raddbg%"=="1" set debugger_flags=%raddbg_flags%

::
:: --- Run debugger
::

pushd %_build_%
%debugger% %debugger_flags%
popd

::
:: --- Unset local variables
::

set exe=
set rdbg=
set rdbg_flags=
set rdbg_session_file=
set raddbg=
set raddbg_flags=
set msvc=
set msvc_flags=
set msvc_sln_file=
set debugger=
set debugger_flags=
