@echo off

set ML_EXE="C:\MASM615\ML.EXE"
set OBJCOPY_EXE="C:\msys64\mingw64\bin\objcopy.exe"

pushd .
cd common\finish

for %%i in (*.asm) do (
	call :fxdata %%~ni
)

popd

EXIT /B

:fxdata
	SETLOCAL
	%ML_EXE% %DEFINE% /I..\..\ /c /coff /nologo %~1.asm
	%OBJCOPY_EXE% -O binary %~1.obj ..\..\..\..\bin\FXDATA\%~1.BIN
	rm %~1.obj 2>NUL
	ENDLOCAL
EXIT /B 0