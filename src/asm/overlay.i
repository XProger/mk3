.386

DD_BE MACRO args:VARARG
    FOR arg, <args>
        LOCAL v
        v = arg
        db 0FFh AND (v SHR 24)
        db 0FFh AND (v SHR 16)
        db 0FFh AND (v SHR 8)
        db 0FFh AND (v)
    ENDM
ENDM

DW_BE MACRO args:VARARG
    FOR arg, <args>
        LOCAL v
        v = arg
        db 0FFh AND (v SHR 8)
        db 0FFh AND (v)
    ENDM
ENDM

SB EQU db

IFDEF BIG_ENDIAN
    SD EQU DD_BE
    SW EQU DW_BE
ELSE
    SD EQU DD
    SW EQU DW
ENDIF


BEGIN_CHAR macro
    include mkchar.i

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'
_START:
base_anims:
endm

END_CHAR macro
    _DATA ENDS
    end
endm

BEGIN_BKGD macro
    include mkchar.i
	include mkbkgd.i

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'
_START:
endm

END_BKGD macro
_END:
    ALIGN 4
; OVL_HEADER
    DD _IMG - _START
    DD _PAL - _START
    DD _END - _START
	
    _DATA ENDS
    end
endm

ANI macro
    ALIGN 4
_ANI:
endm

PAL macro
    ALIGN 4
_PAL:
endm

IMG macro
    ALIGN 4
_IMG:
endm
