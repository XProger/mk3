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

    EXTRN _skew_7:DWORD

_calla_return   equ 0
_calla_bell     equ 1
_bridge_calla   equ 2
_calla_city     equ 3
_calla_bank     equ 4
_grave_calla    equ 5
_calla_pit      equ 6
_mk3_calla      equ 7
_calla_subway   equ 8
_calla_street   equ 9
_skdie_calla    equ 10
_calla_tower    equ 11
_calla_soul     equ 12
_temple_calla   equ 13

_no_scroll      equ 0
bell_scroll     equ 1
bridge_scroll   equ 2
city_scroll     equ 3
bank_scroll     equ 4
grave_scroll    equ 5
pit_scroll      equ 6
portal_scroll   equ 7
subway_scroll   equ 8
street_scroll   equ 9
tower_scroll    equ 10
soul_scroll     equ 11
temple_scroll   equ 12

_dlists_bogus               equ 0
_dlists_buyin               equ 1
dlists_bell                 equ 2
dlists_bridge               equ 3
dlists_roof                 equ 4
dlists_roof2                equ 5
dlists_bank                 equ 6
_dlists_bank_to_roof        equ 7
dlists_grave                equ 8
dlists_pit                  equ 9
dlists_portal               equ 10
dlists_psel                 equ 11
dlists_ladder               equ 12
dlists_subway               equ 13
dlists_street               equ 14
_dlists_subway_to_street    equ 15
dlists_tower                equ 16
dlists_soul                 equ 17
_dlists_soul_to_tower       equ 18
dlists_temple               equ 19

_bakmods        equ 0   ; hardcoded on C side TODO remove
