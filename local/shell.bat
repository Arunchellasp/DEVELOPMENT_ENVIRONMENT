@echo off

cd /D %~dp0

::
:: --- Set common varibles for bat files
::

set _apps_=%~d0\apps
set _config_=%cd%\config

pushd ..
set _home_=%cd%
set _build_=%cd%\build
set _utils_=%cd%\utils
set _project_name_=main
popd

title %_project_name_%_cmd

::
:: --- Set paths
::

set path="%cd%";%path%
set path="%_home_%";%path%
set path="%_build_%";%path%
set path="%_utils_%";%path%
set path="%_config_%";%path%

set path="%_apps_%\4coder";%path%
set path="%_apps_%\remedybg";%path%
set path="%_apps_%\raddbg";%path%
set path="%_apps_%\Git\bin";%path%
set path="%_apps_%\Meld";%path%
set path="%_apps_%\ctime";%path%
set path="%_apps_%\cloc";%path%
set path="%_apps_%\lazygit";%path%
set path="%_apps_%\7-Zip";%path%
call "%_apps_%\msvc\VC\Auxiliary\Build\vcvarsall.bat" x64

::
:: --- Call cmd.exe
::

%windir%\system32\cmd.exe
