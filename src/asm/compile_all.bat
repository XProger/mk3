@echo off

rem set DEFINE=-DBIG_ENDIAN
set DEFINE=
set BIN_PATH=..\..\bin

mkdir %BIN_PATH% 2>NUL
mkdir %BIN_PATH%\ATTRACT 2>NUL
mkdir %BIN_PATH%\BIOS 2>NUL
mkdir %BIN_PATH%\BKGDS 2>NUL
mkdir %BIN_PATH%\ENDINGS 2>NUL
mkdir %BIN_PATH%\FXDATA 2>NUL
mkdir %BIN_PATH%\INDIAN 2>NUL
mkdir %BIN_PATH%\JAX 2>NUL
mkdir %BIN_PATH%\KANO 2>NUL
mkdir %BIN_PATH%\LAO 2>NUL
mkdir %BIN_PATH%\LIA 2>NUL
mkdir %BIN_PATH%\LKANG 2>NUL
mkdir %BIN_PATH%\MOTARO 2>NUL
mkdir %BIN_PATH%\ROBO1 2>NUL
mkdir %BIN_PATH%\ROBO2 2>NUL
mkdir %BIN_PATH%\ROBO3 2>NUL
mkdir %BIN_PATH%\SHANG 2>NUL
mkdir %BIN_PATH%\SHAOKAHN 2>NUL
mkdir %BIN_PATH%\SHEEVA 2>NUL
mkdir %BIN_PATH%\SONYA 2>NUL
mkdir %BIN_PATH%\SUBZERO 2>NUL
mkdir %BIN_PATH%\SWAT 2>NUL
mkdir %BIN_PATH%\TUSK 2>NUL
mkdir %BIN_PATH%\VS 2>NUL

call compile_common
call compile_fxdata
call compile_chars
call compile_bkgd
call compile_vs
call compile_bio
call compile_end
