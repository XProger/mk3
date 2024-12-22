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

; EXTERN EQUATES
NULL_IRQSKYE equ 0
END_LIST equ 0
SKIP_BAKMOD equ 1
FORCE_EXIT equ -1
CENTER_X equ -2

ifndef OVERLAY_SYMBOLS
	
	EXTERN _bakmods
    EXTERN _worldtlx
    EXTERN _worldtlx1
    EXTERN _worldtlx2
    EXTERN _worldtlx3
    EXTERN _worldtlx4
    EXTERN _worldtlx5
    EXTERN _worldtlx6
    EXTERN _worldtlx7
    EXTERN _worldtlx8
    EXTERN _worldtly
    EXTERN _worldtly1
    EXTERN _worldtly2
    EXTERN _worldtly3
    EXTERN _worldtly4
    EXTERN _worldtly5
    EXTERN _worldtly6
    EXTERN _worldtly7
    EXTERN _worldtly8
    EXTERN _scrollx
    EXTERN _scrollx1
    EXTERN _scrollx2
    EXTERN _scrollx3
    EXTERN _scrollx4
    EXTERN _scrollx5
    EXTERN _scrollx6
    EXTERN _scrollx7
    EXTERN _scrollx8
    EXTERN _objlst
    EXTERN _objlst2
    EXTERN _baklst1
    EXTERN _baklst2
    EXTERN _baklst3
    EXTERN _baklst4
    EXTERN _baklst5
    EXTERN _baklst6
    EXTERN _baklst7
    EXTERN _baklst8
    EXTERN _baklst9

    EXTERN _objlst_t
    EXTERN _baklst1_t
    EXTERN _baklst2_t
    EXTERN _baklst3_t
    EXTERN _baklst4_t
    EXTERN _baklst5_t
    EXTERN _baklst6_t
    EXTERN _baklst7_t
    EXTERN _baklst8_t

    EXTERN _worldtlx8_t
    EXTERN _worldtlx7_t
    EXTERN _worldtlx6_t
    EXTERN _worldtlx5_t
    EXTERN _worldtlx4_t
    EXTERN _worldtlx3_t
    EXTERN _worldtlx2_t
    EXTERN _worldtlx1_t
    EXTERN _worldtlx_t

    EXTERN _calla_return
    EXTERN _skew_7
    EXTERN _floor_code
    EXTERN _shadow_p1p2
    EXTERN _use_next_y
    EXTERN _use_worldtly_t
    EXTERN _check_only_t
    EXTERN _use_worldtly

endif

