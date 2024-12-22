; set if background is active/loadavle (0equno, 1equyes)
ACT_BG_SUB_STREET equ 1
ACT_BG_ROOF   equ 1
ACT_BG_BANK   equ 1
ACT_BG_TOWER  equ 1
ACT_BG_SOUL   equ 1
ACT_BG_BELL   equ 1
ACT_BG_GRAVE  equ 1
ACT_BG_BRIDGE equ 1
ACT_BG_TEMPLE equ 1
ACT_BG_THRONE equ 1

ACT_BG_LADDER equ 1
ACT_BG_BIO  equ 1
ACT_BG_COIN equ 1
ACT_BG_VS equ 1
ACT_BG_BUYIN equ 1


SCX equ 100

; EXTRN EQUATES
NULL_IRQSKYE equ 0
END_LIST equ 0
SKIP_BAKMOD equ 1
FORCE_EXIT equ -1
CENTER_X equ -2

ifndef OVERLAY_SYMBOLS
	
	EXTRN _bakmods:DWORD
    EXTRN _worldtlx:DWORD
    EXTRN _worldtlx1:DWORD
    EXTRN _worldtlx2:DWORD
    EXTRN _worldtlx3:DWORD
    EXTRN _worldtlx4:DWORD
    EXTRN _worldtlx5:DWORD
    EXTRN _worldtlx6:DWORD
    EXTRN _worldtlx7:DWORD
    EXTRN _worldtlx8:DWORD
    EXTRN _worldtly:DWORD
    EXTRN _worldtly1:DWORD
    EXTRN _worldtly2:DWORD
    EXTRN _worldtly3:DWORD
    EXTRN _worldtly4:DWORD
    EXTRN _worldtly5:DWORD
    EXTRN _worldtly6:DWORD
    EXTRN _worldtly7:DWORD
    EXTRN _worldtly8:DWORD
    EXTRN _scrollx:DWORD
    EXTRN _scrollx1:DWORD
    EXTRN _scrollx2:DWORD
    EXTRN _scrollx3:DWORD
    EXTRN _scrollx4:DWORD
    EXTRN _scrollx5:DWORD
    EXTRN _scrollx6:DWORD
    EXTRN _scrollx7:DWORD
    EXTRN _scrollx8:DWORD
    EXTRN _objlst:DWORD
    EXTRN _objlst2:DWORD
    EXTRN _baklst1:DWORD
    EXTRN _baklst2:DWORD
    EXTRN _baklst3:DWORD
    EXTRN _baklst4:DWORD
    EXTRN _baklst5:DWORD
    EXTRN _baklst6:DWORD
    EXTRN _baklst7:DWORD
    EXTRN _baklst8:DWORD
    EXTRN _baklst9:DWORD

    EXTRN _objlst_t:DWORD
    EXTRN _baklst1_t:DWORD
    EXTRN _baklst2_t:DWORD
    EXTRN _baklst3_t:DWORD
    EXTRN _baklst4_t:DWORD
    EXTRN _baklst5_t:DWORD
    EXTRN _baklst6_t:DWORD
    EXTRN _baklst7_t:DWORD
    EXTRN _baklst8_t:DWORD

    EXTRN _worldtlx8_t:DWORD
    EXTRN _worldtlx7_t:DWORD
    EXTRN _worldtlx6_t:DWORD
    EXTRN _worldtlx5_t:DWORD
    EXTRN _worldtlx4_t:DWORD
    EXTRN _worldtlx3_t:DWORD
    EXTRN _worldtlx2_t:DWORD
    EXTRN _worldtlx1_t:DWORD
    EXTRN _worldtlx_t:DWORD

    EXTRN _calla_return:DWORD
    EXTRN _skew_7:DWORD
    EXTRN _floor_code:DWORD
    EXTRN _shadow_p1p2:DWORD
    EXTRN _use_next_y:DWORD
    EXTRN _use_worldtly_t:DWORD
    EXTRN _check_only_t:DWORD
    EXTRN _use_worldtly:DWORD

endif

