@echo off

set ML_EXE="C:\MASM615\ML.EXE"
set OBJCOPY_EXE="C:\msys64\mingw64\bin\objcopy.exe"
set DUMPBIN_EXE="C:\Program Files (x86)\Microsoft Visual Studio\VC98\Bin\DUMPBIN.EXE"

:: input_dir output_dir filename

call :conv attract\title ATTRACT MKTITLE
call :conv attract\option ATTRACT MKOPTION
call :conv attract\psel ATTRACT MKPSEL
call :conv attract\selvic ATTRACT MKSELVIC
call :conv attract\buyin ATTRACT MKBUYDT
call :conv attract\vs VS MKVERSE
call :conv attract\hscore ATTRACT MKHSCORE
call :conv attract\coin ATTRACT MKCOIN
call :conv attract\gradient ATTRACT MKGRAD
call :conv attract\arcade BKGDS BKGDMARK
call :conv attract\chicteam ATTRACT MKDTEAM

call :conv attract\story ATTRACT MKKNSTRY
call :conv attract\story ATTRACT MKLKSTRY
call :conv attract\story ATTRACT MKSTRY2
call :conv attract\story ATTRACT MKSTRY3
call :conv attract\story ATTRACT MKSZSTRY

call :conv bkgd BKGDS BKGDBELL
call :conv bkgd BKGDS BKGDTEMP
call :conv bkgd BKGDS BKGDGRAV
call :conv bkgd BKGDS BKGDPIT
call :conv bkgd BKGDS BKGDSBST
call :conv bkgd BKGDS BKGDCITY
call :conv bkgd BKGDS BKGDSOUL
call :conv bkgd BKGDS BKGDBRIG
call :conv bkgd BKGDS BKGDPORT
call :conv bkgd BKGDS BKGDMOCK
call :conv bkgd BKGDS BKGDSKEN

rm temp_split.txt 2>NUL
rm temp.txt 2>NUL

EXIT /B

:conv
	SETLOCAL
	pushd .
	cd %~1
	%ML_EXE% %DEFINE% /I..\..\ /I..\ /c /coff /nologo %~3.asm
	popd
	%OBJCOPY_EXE% -O binary %~1\%~3.obj ..\..\bin\%~2\%~3.OVL
	%DUMPBIN_EXE% /SYMBOLS /NOLOGO "%~1\%~3.obj" | findstr "External" > temp.txt

	rm %~1\%~3.obj 2>NUL
	rm temp_split.txt 2>NUL

	for /f "tokens=1-6 delims=| " %%a in (temp.txt) do (
		echo %%b %%f >> temp_split.txt
	)	
	
	sort temp_split.txt > temp.txt
	
	for /f "tokens=1-2 delims=| " %%a in (temp.txt) do (
		echo #define %%b		player_heap[0x%%a]
	)

	rm temp_split.txt 2>NUL
	rm temp.txt 2>NUL

	echo:
	
	ENDLOCAL
EXIT /B 0