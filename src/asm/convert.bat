@echo off

cls
echo Select platform:
echo  1. WIN
echo  2. 3DO
echo  3. COMMON.OVL
echo  4. BKGDGRAV.OVL
echo  5. LIA.BIN
echo  6. SONYA.BIN
echo.

set ML_EXE="C:\msys64\mingw64\bin\uasm.exe"
set OBJCOPY_EXE="C:\msys64\mingw64\bin\objcopy.exe"
set OBJDUMP_EXE="C:\msys64\mingw64\bin\objdump.exe"

:select
set /p INPUT="Enter number: "

set DEFINE=
set BIN_PATH=..\..\bin
if /I '%INPUT%'=='1' goto :convert

set DEFINE=-DBIG_ENDIAN
set BIN_PATH=..\..\src\platform\3do\CD
if /I '%INPUT%'=='2' goto :convert

set DEFINE=
set BIN_PATH=..\..\bin
if /I '%INPUT%'=='3' goto :test1

set DEFINE=
set BIN_PATH=..\..\bin
if /I '%INPUT%'=='4' goto :test2

set DEFINE=
set BIN_PATH=..\..\bin
if /I '%INPUT%'=='5' goto :test3

set DEFINE=
set BIN_PATH=..\..\bin
if /I '%INPUT%'=='6' goto :test4


goto :select

:test1
    call :ovl common . COMMON
    exit /b

:test2
    call :ovl2 bkgd BKGDS BKGDGRAV
    exit /b
    
:test3
    pushd .
    cd chars\LIA
    call :bin ..\..\%BIN_PATH%\LIA\LIA.BIN LIA "-Icel\ -I..\..\ -I..\..\common\"
    popd    
    exit /b

:test4
    pushd .
    cd chars\SONYA
    call :bin ..\..\%BIN_PATH%\SONYA\SONYA.BIN SONYA "-Icel\ -I..\..\ -I..\..\common\"
    popd    
    exit /b

:convert
mkdir %BIN_PATH% 2>nul
mkdir %BIN_PATH%\ATTRACT 2>nul
mkdir %BIN_PATH%\BIOS 2>nul
mkdir %BIN_PATH%\BKGDS 2>nul
mkdir %BIN_PATH%\ENDINGS 2>nul
mkdir %BIN_PATH%\FXDATA 2>nul
mkdir %BIN_PATH%\INDIAN 2>nul
mkdir %BIN_PATH%\JAX 2>nul
mkdir %BIN_PATH%\KANO 2>nul
mkdir %BIN_PATH%\LAO 2>nul
mkdir %BIN_PATH%\LIA 2>nul
mkdir %BIN_PATH%\LKANG 2>nul
mkdir %BIN_PATH%\MOTARO 2>nul
mkdir %BIN_PATH%\ROBO1 2>nul
mkdir %BIN_PATH%\ROBO2 2>nul
mkdir %BIN_PATH%\ROBO3 2>nul
mkdir %BIN_PATH%\SHANG 2>nul
mkdir %BIN_PATH%\SHAOKAHN 2>nul
mkdir %BIN_PATH%\SHEEVA 2>nul
mkdir %BIN_PATH%\SONYA 2>nul
mkdir %BIN_PATH%\SUBZERO 2>nul
mkdir %BIN_PATH%\SWAT 2>nul
mkdir %BIN_PATH%\TUSK 2>nul
mkdir %BIN_PATH%\VS 2>nul

call :ovl common . COMMON

call :fxdata
call :chars
call :vs
call :bios
call :ends
call :menus
call :story
call :bkgds

exit /b

:common
pushd .
cd common

for %%i in (*.asm) do (
    call :bin ..\%BIN_PATH%\BKGDS\%%~ni.OVL %%~ni "-Icel\ -I../"
)

popd
exit /b 0

:fxdata
pushd .
cd common\finish

for %%i in (*.asm) do (
    call :bin ..\..\%BIN_PATH%\FXDATA\%%~ni.BIN %%~ni "-Icel\ -I..\..\"
)

popd
exit /b 0

:chars
pushd .
cd chars

for /d /r %%a in (*) do (
    for %%i in (%%a\*.asm) do (
        pushd .
        cd %%~nxa
        call :bin ..\..\%BIN_PATH%\%%~nxa\%%~ni.BIN %%~ni "-Icel\ -I..\..\ -I..\..\common\"
        popd
    )
)

popd
exit /b 0

:vs
pushd .
cd attract/vs

for %%i in (vs*.asm) do (
    call :bin ..\..\%BIN_PATH%\VS\%%~ni.BIN %%~ni "-Icel\ -I..\..\ -I..\..\common\"
)

popd
exit /b 0

:bios
pushd .
cd attract/bio

for %%i in (*.asm) do (
    call :bin ..\..\%BIN_PATH%\BIOS\%%~ni.BIN %%~ni "-Icel\ -I..\..\ -I..\..\common\"
)

popd
exit /b 0

:ends
pushd .
cd attract/end

for %%i in (*.asm) do (
    call :bin ..\..\%BIN_PATH%\ENDINGS\%%~ni.BIN %%~ni "-Icel\ -I..\..\ -I..\..\common\"
)

popd
exit /b 0

:menus
    call :ovl attract\title ATTRACT MKTITLE
    call :ovl attract\option ATTRACT MKOPTION
    call :ovl attract\psel ATTRACT MKPSEL
    call :ovl attract\selvic ATTRACT MKSELVIC
    call :ovl attract\buyin ATTRACT MKBUYDT
    call :ovl attract\vs VS MKVERSE
    call :ovl attract\hscore ATTRACT MKHSCORE
    call :ovl attract\coin ATTRACT MKCOIN
    call :ovl attract\gradient ATTRACT MKGRAD
    call :ovl attract\arcade BKGDS BKGDMARK
    call :ovl attract\chicteam ATTRACT MKDTEAM
exit /b 0

:story
    call :ovl attract\story ATTRACT MKKNSTRY
    call :ovl attract\story ATTRACT MKLKSTRY
    call :ovl attract\story ATTRACT MKSTRY2
    call :ovl attract\story ATTRACT MKSTRY3
    call :ovl attract\story ATTRACT MKSZSTRY
exit /b 0

:bkgds
    call :ovl bkgd BKGDS BKGDBELL
    call :ovl bkgd BKGDS BKGDTEMP
    call :ovl2 bkgd BKGDS BKGDGRAV
    call :ovl bkgd BKGDS BKGDPIT
    call :ovl bkgd BKGDS BKGDSBST
    call :ovl bkgd BKGDS BKGDCITY
    call :ovl bkgd BKGDS BKGDSOUL
    call :ovl bkgd BKGDS BKGDBRIG
    call :ovl bkgd BKGDS BKGDPORT
    call :ovl bkgd BKGDS BKGDMOCK
    call :ovl bkgd BKGDS BKGDSKEN
exit /b 0

:bin
    %ML_EXE% %DEFINE% %~3 -coff -nologo /Fo"%~2.obj" %~2.asm
    %OBJCOPY_EXE% -O binary %~2.obj %~1
    del %~2.obj 2>nul
exit /b 0

:ovl
    setlocal
    pushd .
    cd %~1
    %ML_EXE% %DEFINE% -Icel\ -I..\..\ -I..\ -coff -nologo %~3.asm
    popd
    %OBJCOPY_EXE% -O binary %~1\%~3.obj %BIN_PATH%\%~2\%~3.OVL
    %OBJDUMP_EXE% -t "%~1\%~3.obj" | findstr /c:"(nx 0)" > temp.txt

    del %~1\%~3.obj 2>nul
    del temp_split.txt 2>nul
	
	setlocal enabledelayedexpansion

    for /f "tokens=* eol=" %%a in (temp.txt) do (
        set "line=%%a"
        set "str=!line:*(nx 0)=!"
        echo !str! >> temp_split.txt
    )

    sort temp_split.txt > temp.txt

    for /f "tokens=1-2" %%a in (temp.txt) do (
        echo #define %%b        heap[%%a]
    )

    del temp_split.txt 2>nul
    del temp.txt 2>nul

    echo:

    endlocal
exit /b 0

:ovl2
    setlocal
    pushd .
    cd %~1
    %ML_EXE% %DEFINE% -Icel\ -I..\..\ -I..\ -coff -nologo %~3\%~3.asm
    popd
    %OBJCOPY_EXE% -O binary %~1\%~3.obj %BIN_PATH%\%~2\%~3.OVL
    %OBJDUMP_EXE% -t "%~1\%~3.obj" | findstr /c:"(nx 0)" > temp.txt

    del %~1\%~3.obj 2>nul
    del temp_split.txt 2>nul

    setlocal enabledelayedexpansion

    for /f "tokens=* eol=" %%a in (temp.txt) do (
        set "line=%%a"
        set "str=!line:*(nx 0)=!"
        echo !str! >> temp_split.txt
    )

    sort temp_split.txt > temp.txt

    for /f "tokens=1-2" %%a in (temp.txt) do (
        echo #define %%b        heap[%%a]
    )

    del temp_split.txt 2>nul
    del temp.txt 2>nul

    echo:

    endlocal
exit /b 0