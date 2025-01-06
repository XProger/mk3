.386

BEGIN_CHAR macro
    include mkchar.i

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'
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