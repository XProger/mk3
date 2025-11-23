@echo off

set ML_EXE="C:\MASM615\ML.EXE"
set OBJCOPY_EXE="C:\msys64\mingw64\bin\objcopy.exe"

cd chars

for /d /r %%a in (*) do (
    for %%i in (%%a\*.asm) do (
		cd %%~nxa
		call :char %%~nxa %%~ni
		cd ..
    )
)

cd ..

EXIT /B

:char
	SETLOCAL
	%ML_EXE% %DEFINE% /I..\..\ /I..\..\common\ /c /coff /nologo /Fo"%~2.obj" %~2.asm
	%OBJCOPY_EXE% -O binary %~2.obj ..\..\..\..\bin\%~1\%~2.BIN
	rm %~2.obj 2>NUL
	ENDLOCAL
EXIT /B 0