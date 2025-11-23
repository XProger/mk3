@echo off

set ML_EXE="C:\MASM615\ML.EXE"
set OBJCOPY_EXE="C:\msys64\mingw64\bin\objcopy.exe"

pushd .
cd common

for %%i in (*.asm) do (
	call :common BKGDS %%~ni
)

popd

EXIT /B

:common
	SETLOCAL
	%ML_EXE% %DEFINE% /I..\ /c /coff /nologo /Fo"%~2.obj" %~2.asm
	%OBJCOPY_EXE% -O binary %~2.obj ..\..\..\bin\%~1\%~2.OVL
	rm %~2.obj 2>NUL
	ENDLOCAL
EXIT /B 0