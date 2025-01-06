@echo off

set ML_EXE="C:\MASM615\ML.EXE"
set OBJCOPY_EXE="C:\msys64\mingw64\bin\objcopy.exe"
set OBJ_DIR="_build"

rmdir /S /Q %PKG_DIR% 2>NUL
mkdir %PKG_DIR% 2>NUL

for /d /r %%a in (*) do (
    for %%i in (%%a\*.asm) do (
		cd %%~nxa
		call :char %%~nxa %%~ni
		cd ..
    )
)

EXIT /B

:char
	SETLOCAL
	%ML_EXE% /I..\..\ /I..\..\common\ /c /coff /nologo /Fo"../%OBJ_DIR%/%~2.obj" %~2.asm
	%OBJCOPY_EXE% -O binary ../%OBJ_DIR%/%~2.obj ..\..\..\..\bin\%~1\%~2.BIN
	ENDLOCAL
EXIT /B 0