;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Subway Street Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include mod.i

    ALIGN 4
    PUBLIC _subway_module
_subway_module:
    DW  0                   ; autoerase color
    DW  16                  ; initial world y
    DW  0e5H                ; ground y offset
    DW  480                 ; initial world x
    DW  0 + 64              ; scroll left limit
    DW  944 - 64 ;999       ; scroll right limit

    DD  _calla_subway
    DD  subway_scroll       ; scroll table
    DD  dlists_subway

    DD  _bakmods
    DD  SKIP_BAKMOD         ; _baklst1 = skip (players)
    DD  SKIP_BAKMOD         ; _baklst2 = skip (gleam)
    DD  SKIP_BAKMOD         ; _baklst3 = skip (gleam)
    DD  SKIP_BAKMOD         ; _baklst4 = skip (rails)
    DD  SUBWAY1BMOD - _subway_module    ; _baklst5 = front plane / pillars
    DW  000H,0ff84H + 16
    DD  SKIP_BAKMOD         ; _baklst6 = train
    DD  SUBWAY2BMOD - _subway_module    ; _baklst7 = blurry back wall
    DW  000H,023H + 16 + 1

    DD  CENTER_X
    DD  SUBWAY1BMOD - _subway_module,_worldtlx1   ; gleam
    DD  SUBWAY1BMOD - _subway_module,_worldtlx2   ; gleam
    DD  SUBWAY1BMOD - _subway_module,_worldtlx4   ; lit/unlit
    DD  SUBWAY1BMOD - _subway_module,_worldtlx5   ; front plane
    DD  SUBWAY2BMOD - _subway_module,_worldtlx7   ; blurry back wall
    DD  END_LIST                ; endlist

    DD  _subflor_FLR - _subway_module   ; sag
    DD  _subflor_PAL - _subway_module   ; palette for floor
    DD  72                      ; floor height
    DD  _scrollx5               ; which scroll variable to follow
    DD  _skew_7

;*****************
;*  module: street                                      *
;*****************
    ALIGN 4
    PUBLIC  _street_module
_street_module:
    DW  000H            ; background color
    DW  000H            ; initial world y
    DW  0e0H    ;$f6    ; ground y offset

    DW  320         ; initial world x
    DW  0           ; scroll left limit
    DW  694         ; scroll right limit
    DD  _calla_street
    DD  street_scroll       ; scroll table
    DD  dlists_street

    DD  _bakmods
    DD  street1BMOD - _street_module     ; _baklst1 = strip ontop of floor
    DW  000H,14 - 010H
    DD  street2BMOD - _street_module     ; _baklst2 = small street
    DW  000H,0a5H - 010H
    DD  street3BMOD - _street_module     ; _baklst3 = blds
    DW  04H,0ffe0H
    DD  SKIP_BAKMOD                      ; _baklst4
    DD  street4BMOD - _street_module     ; _baklst5 = tower
    DW  0fff8H,02aH - 010H

    DD  CENTER_X
    DD  street1BMOD - _street_module,_worldtlx1
    DD  street2BMOD - _street_module,_worldtlx2
    DD  street3BMOD - _street_module,_worldtlx3
    DD  street4BMOD - _street_module,_worldtlx5
    DD  END_LIST

    DD  _street_FLR - _street_module    ; sag
    DD  _street_PAL - _street_module    ; palette for floor
    DD  43  ;51                         ; skew height
    DD  _scrollx1                       ; which scroll variable to follow
    DD  _skew_7

    PUBLIC _subway_perm_list
_subway_perm_list:
    DD _BKRAIL      - _subway_perm_list
    DD _FRTRAIL     - _subway_perm_list
    DD _RAILGLEAM   - _subway_perm_list
    DD _TRAINA      - _subway_perm_list
    DD _TRAINB      - _subway_perm_list
    DD _TRAINC      - _subway_perm_list
    DD _LITE1       - _subway_perm_list
    DD _LITE2       - _subway_perm_list
    DD _LITE3       - _subway_perm_list
    DD _LITE4       - _subway_perm_list
    DD _LITE6       - _subway_perm_list
    DD _LITE7       - _subway_perm_list
    DD _LITE8       - _subway_perm_list
    DD _LITE9       - _subway_perm_list
    DD _LITE10      - _subway_perm_list
    DD _LITE11      - _subway_perm_list
    DD _DARK1       - _subway_perm_list
    DD _DARK2       - _subway_perm_list
    DD _DARK3       - _subway_perm_list
    DD _DARK4       - _subway_perm_list
    DD _DARK6       - _subway_perm_list
    DD _DARK7       - _subway_perm_list
    DD _DARK8       - _subway_perm_list
    DD _DARK9       - _subway_perm_list
    DD _DARK10      - _subway_perm_list
    DD _DARK11      - _subway_perm_list
    DD _STBREAK1    - _subway_perm_list
    DD _STBREAK2    - _subway_perm_list
    DD _STBREAK3    - _subway_perm_list
    DD _SMALL01     - _subway_perm_list
    DD _SMALL02     - _subway_perm_list
    DD _SMALL03     - _subway_perm_list
    DD _SMALL04     - _subway_perm_list
    DD _SMALL05     - _subway_perm_list
    DD _SMALL06     - _subway_perm_list
    DD _SMALL07     - _subway_perm_list
    DD _SMALL08     - _subway_perm_list
    DD _SMALL09     - _subway_perm_list
    DD _SMALL10     - _subway_perm_list
    DD _SMALL11     - _subway_perm_list
    DD _SMALL12     - _subway_perm_list
    DD _MEDIUM01    - _subway_perm_list
    DD _MEDIUM02    - _subway_perm_list
    DD _MEDIUM03    - _subway_perm_list
    DD _MEDIUM04    - _subway_perm_list
    DD _MEDIUM05    - _subway_perm_list
    DD _MEDIUM06    - _subway_perm_list
    DD _MEDIUM07    - _subway_perm_list
    DD _MEDIUM08    - _subway_perm_list
    DD _MEDIUM09    - _subway_perm_list
    DD _MEDIUM10    - _subway_perm_list
    DD _MEDIUM11    - _subway_perm_list
    DD _MEDIUM12    - _subway_perm_list
    DD _LARGE01     - _subway_perm_list
    DD _LARGE02     - _subway_perm_list
    DD _LARGE03     - _subway_perm_list
    DD _LARGE04     - _subway_perm_list
    DD _LARGE05     - _subway_perm_list
    DD _LARGE06     - _subway_perm_list
    DD _LARGE07     - _subway_perm_list
    DD _LARGE08     - _subway_perm_list
    DD _LARGE09     - _subway_perm_list
    DD _LARGE10     - _subway_perm_list
    DD _LARGE11     - _subway_perm_list
    DD _LARGE12     - _subway_perm_list
    DD _XPLODE01    - _subway_perm_list
    DD _XPLODE02    - _subway_perm_list
    DD _XPLODE03    - _subway_perm_list
    DD _XPLODE04    - _subway_perm_list
    DD _XPLODE05    - _subway_perm_list
    DD _XPLODE06    - _subway_perm_list
    DD _XPLODE07    - _subway_perm_list
    DD _XPLODE08    - _subway_perm_list
    DD _XPLODE09    - _subway_perm_list
    DD _XPLODE10    - _subway_perm_list
    DD _XPLODE11    - _subway_perm_list
    DD _XPLODE12    - _subway_perm_list
    DD 0

    PUBLIC _street_perm_list
_street_perm_list:
    DD _STORM01         - _street_perm_list
    DD _STORM03         - _street_perm_list
    DD _STORM05         - _street_perm_list
    DD _STORM07         - _street_perm_list
    DD _STORM09         - _street_perm_list
    DD _STORM11         - _street_perm_list
    DD _PAPER1_STRT     - _street_perm_list
    DD _PAPER2_STRT     - _street_perm_list
    DD _PAPER3_STRT     - _street_perm_list
    DD _PAPER4_STRT     - _street_perm_list
    DD _PAPER5_STRT     - _street_perm_list
    DD _PAPER6_STRT     - _street_perm_list
    DD _PAPER7_STRT     - _street_perm_list
    DD _PAPER8_STRT     - _street_perm_list
    DD _PAPER9_STRT     - _street_perm_list
    DD _LGSHEET1_STRT   - _street_perm_list
    DD _LGSHEET2_STRT   - _street_perm_list
    DD _LGSHEET3_STRT   - _street_perm_list
    DD _LGSHEET4_STRT   - _street_perm_list
    DD _LGSHEET5_STRT   - _street_perm_list
    DD _LGSHEET6_STRT   - _street_perm_list
    DD _LGSHEET7_STRT   - _street_perm_list
    DD _LGSHEET8_STRT   - _street_perm_list
    DD _LGSHEET9_STRT   - _street_perm_list
    DD _SMSHEET1_STRT   - _street_perm_list
    DD _SMSHEET2_STRT   - _street_perm_list
    DD _SMSHEET3_STRT   - _street_perm_list
    DD _SMSHEET4_STRT   - _street_perm_list
    DD _SMSHEET5_STRT   - _street_perm_list
    DD _SMSHEET6_STRT   - _street_perm_list
    DD _SMSHEET7_STRT   - _street_perm_list
    DD _SMSHEET8_STRT   - _street_perm_list
    DD _SMSHEET9_STRT   - _street_perm_list
    DD _LEAF1_STRT      - _street_perm_list
    DD _LEAF2_STRT      - _street_perm_list
    DD _LEAF3_STRT      - _street_perm_list
    DD _LEAF4_STRT      - _street_perm_list
    DD _LEAF5_STRT      - _street_perm_list
    DD _LEAF6_STRT      - _street_perm_list
    DD _LEAF7_STRT      - _street_perm_list
    DD _LEAF8_STRT      - _street_perm_list
    DD _SMALL01         - _street_perm_list
    DD _SMALL02         - _street_perm_list
    DD _SMALL03         - _street_perm_list
    DD _SMALL04         - _street_perm_list
    DD _SMALL05         - _street_perm_list
    DD _SMALL06         - _street_perm_list
    DD _SMALL07         - _street_perm_list
    DD _SMALL08         - _street_perm_list
    DD _SMALL09         - _street_perm_list
    DD _SMALL10         - _street_perm_list
    DD _SMALL11         - _street_perm_list
    DD _SMALL12         - _street_perm_list
    DD _MEDIUM01        - _street_perm_list
    DD _MEDIUM02        - _street_perm_list
    DD _MEDIUM03        - _street_perm_list
    DD _MEDIUM04        - _street_perm_list
    DD _MEDIUM05        - _street_perm_list
    DD _MEDIUM06        - _street_perm_list
    DD _MEDIUM07        - _street_perm_list
    DD _MEDIUM08        - _street_perm_list
    DD _MEDIUM09        - _street_perm_list
    DD _MEDIUM10        - _street_perm_list
    DD _MEDIUM11        - _street_perm_list
    DD _MEDIUM12        - _street_perm_list
    DD _LARGE01         - _street_perm_list
    DD _LARGE02         - _street_perm_list
    DD _LARGE03         - _street_perm_list
    DD _LARGE04         - _street_perm_list
    DD _LARGE05         - _street_perm_list
    DD _LARGE06         - _street_perm_list
    DD _LARGE07         - _street_perm_list
    DD _LARGE08         - _street_perm_list
    DD _LARGE09         - _street_perm_list
    DD _LARGE10         - _street_perm_list
    DD _LARGE11         - _street_perm_list
    DD _LARGE12         - _street_perm_list
    DD _XPLODE01        - _street_perm_list
    DD _XPLODE02        - _street_perm_list
    DD _XPLODE03        - _street_perm_list
    DD _XPLODE04        - _street_perm_list
    DD _XPLODE05        - _street_perm_list
    DD _XPLODE06        - _street_perm_list
    DD _XPLODE07        - _street_perm_list
    DD _XPLODE08        - _street_perm_list
    DD _XPLODE09        - _street_perm_list
    DD _XPLODE10        - _street_perm_list
    DD _XPLODE11        - _street_perm_list
    DD _XPLODE12        - _street_perm_list
    DD 0

    PUBLIC _train_pieces
_train_pieces:
    DD _TRAINA
    DD _TRAINB
    DD _TRAINC

    PUBLIC _unlit_object_table
_unlit_object_table:
    ; left side
    DD _DARK1 - _unlit_object_table
    DD _P_DARK1 - _unlit_object_table
    DW 17+15+85*001dh/100
    DW 1+14+80*0154h/100
    DD 0

    DD _DARK2 - _unlit_object_table
    DD _P_DARK1 - _unlit_object_table
    DW 17+15+85*001dh/100
    DW 1+14+80*01c2h/100
    DD 0

    DD _DARK4 - _unlit_object_table
    DD _P_DARK3 - _unlit_object_table
    DW 17+15+85*0022h/100
    DW 1+12+80*0165h/100
    DD 0

    DD _DARK6 - _unlit_object_table
    DD _P_DARK6 - _unlit_object_table
    DW 17+15+85*0084h/100
    DW 1+16+80*0155h/100
    DD 0

    DD _DARK7 - _unlit_object_table
    DD _P_DARK6 - _unlit_object_table
    DW 17+15+85*0084h/100
    DW 1+12+80*01c2h/100
    DD 0

    DD _DARK9 - _unlit_object_table
    DD _P_DLITE - _unlit_object_table
    DW 17+13+85*0028h/100
    DW 1+14+80*019fh/100
    DD 0

    ; right side
    DD _DARK1 - _unlit_object_table
    DD _P_DARK1 - _unlit_object_table
    DW 17+15+85*001dh/100
    DW 14+80*053bh/100
    DD 1

    DD _DARK2 - _unlit_object_table
    DD _P_DARK1 - _unlit_object_table
    DW 17+15+85*001dh/100
    DW 13+80*04cch/100
    DD 1

    DD _DARK3 - _unlit_object_table
    DD _P_DARK3 - _unlit_object_table
    DW 17+15+85*0022h/100
    DW 14+80*0594h/100
    DD 1

    DD _DARK6 - _unlit_object_table
    DD _P_DARK6 - _unlit_object_table
    DW 17+15+85*0084h/100
    DW 12+80*053dh/100
    DD 1

    DD _DARK7 - _unlit_object_table
    DD _P_DARK6 - _unlit_object_table
    DW 17+15+85*0084h/100
    DW 13+80*04cch/100
    DD 1

    DD _DARK9 - _unlit_object_table
    DD _P_DLITE - _unlit_object_table
    DW 17+13+85*0028h/100
    DW 14+80*0513h/100
    DD 1

    ; middle
    DD _DARK1 - _unlit_object_table
    DD _P_DARK1 - _unlit_object_table
    DW 17+15+85*001dh/100
    DW 730
    DD 1

    DD _DARK1 - _unlit_object_table
    DD _P_DARK1 - _unlit_object_table
    DW 17+15+85*001dh/100
    DW 642
    DD 0

    DD _DARK3 - _unlit_object_table
    DD _P_DARK3 - _unlit_object_table
    DW 17+15+85*0022h/100
    DW 800+1
    DD 1

    DD _DARK4 - _unlit_object_table
    DD _P_DARK3 - _unlit_object_table
    DW 17+15+85*0022h/100
    DW 653-1
    DD 0

    DD _DARK8 - _unlit_object_table
    DD _P_DARK8 - _unlit_object_table
    DW 17+15+85*0084h/100
    DW 640
    DD 0

    DD _DARK8 - _unlit_object_table
    DD _P_DARK8 - _unlit_object_table
    DW 17+15+85*0084h/100
    DW 729
    DD 1

    DD _DARK10 - _unlit_object_table
    DD _P_DLITE - _unlit_object_table
    DW 17+13+85*0029h/100
    DW 701
    DD 0
    DD _DARK11 - _unlit_object_table
    DD _P_DARK11 - _unlit_object_table
    DW 17+19+85*005fh/100
    DW 705
    DD 0
    DD _DARK11 - _unlit_object_table
    DD _P_DARK11 - _unlit_object_table
    DW 17+19+85*005fh/100
    DW 728
    DD 1

    ; end
    DD 0
    DD 0
    DW 0
    DW 0
    DD 0

    PUBLIC _lit_object_table
_lit_object_table:
    ; left side
    DD _LITE1 - _lit_object_table
    DD _P_LITE1 - _lit_object_table
    DW 17+15+85*001dh/100
    DW 1+14+80*0154h/100
    DD 0

    DD _LITE2 - _lit_object_table
    DD _P_LITE1 - _lit_object_table
    DW 17+15+85*001dh/100
    DW 1+14+80*01c2h/100
    DD 0

    DD _LITE4 - _lit_object_table
    DD _P_LITE3 - _lit_object_table
    DW 17+15+85*0022h/100
    DW 1+12+80*0165h/100
    DD 0

    DD _LITE6 - _lit_object_table
    DD _P_LITE6 - _lit_object_table
    DW 17+15+85*0084h/100
    DW 1+16+80*0155h/100
    DD 0

    DD _LITE7 - _lit_object_table
    DD _P_LITE6 - _lit_object_table
    DW 17+15+85*0084h/100
    DW 1+12+80*01c2h/100
    DD 0

    DD _LITE9 - _lit_object_table
    DD _P_LLITE - _lit_object_table
    DW 17+13+85*0028h/100
    DW 1+14+80*019fh/100
    DD 0

    ; right side
    DD _LITE1 - _lit_object_table
    DD _P_LITE1 - _lit_object_table
    DW 17+15+85*001dh/100
    DW 14+80*053bh/100
    DD 1

    DD _LITE2 - _lit_object_table
    DD _P_LITE1 - _lit_object_table
    DW 17+15+85*001dh/100
    DW 13+80*04cch/100
    DD 1

    DD _LITE3 - _lit_object_table
    DD _P_LITE3 - _lit_object_table
    DW 17+15+85*0022h/100
    DW 14+80*0594h/100
    DD 1

    DD _LITE6 - _lit_object_table
    DD _P_LITE6 - _lit_object_table
    DW 17+15+85*0084h/100
    DW 12+80*053dh/100
    DD 1

    DD _LITE7 - _lit_object_table
    DD _P_LITE6 - _lit_object_table
    DW 17+15+85*0084h/100
    DW 13+80*04cch/100
    DD 1

    DD _LITE9 - _lit_object_table
    DD _P_LLITE - _lit_object_table
    DW 17+13+85*0028h/100
    DW 14+80*0513h/100
    DD 1

    ; middle
    DD _LITE1 - _lit_object_table
    DD _P_LITE1 - _lit_object_table
    DW 17+15+85*001dh/100
    DW 730
    DD 1

    DD _LITE1 - _lit_object_table
    DD _P_LITE1 - _lit_object_table
    DW 17+15+85*001dh/100
    DW 642
    DD 0

    DD _LITE3 - _lit_object_table
    DD _P_LITE3 - _lit_object_table
    DW 17+15+85*0022h/100
    DW 800
    DD 1

    DD _LITE4 - _lit_object_table
    DD _P_LITE3 - _lit_object_table
    DW 17+15+85*0022h/100
    DW 653
    DD 1

    DD _LITE8 - _lit_object_table
    DD _P_LITE8 - _lit_object_table
    DW 17+15+85*0084h/100
    DW 640
    DD 0

    DD _LITE8 - _lit_object_table
    DD _P_LITE8 - _lit_object_table
    DW 17+15+85*0084h/100
    DW 729
    DD 1

    DD _LITE10 - _lit_object_table
    DD _P_LLITE - _lit_object_table
    DW 17+14+85*0029h/100
    DW 701
    DD 0

    DD _LITE11 - _lit_object_table
    DD _P_LITE11 - _lit_object_table
    DW 17+19+85*005fh/100
    DW 705
    DD 0

    DD _LITE11 - _lit_object_table
    DD _P_LITE11 - _lit_object_table
    DW 17+19+85*005fh/100
    DW 728
    DD 1

    ; end
    DD 0
    DD 0
    DW 0
    DW 0
    DD 0

;*********************************
;**         ANIMATIONS          **
;*********************************
;*****************
;*  module: subway
;*****************
    ALIGN 4
    PUBLIC _street_anims
_street_anims:

_BKRAIL:
    DD _BKRAIL_TPG - _street_anims
    DW 161, 8, 0, 0
    DD _RAIL_P - _street_anims
_BKRAIL_TPG:
    DW 0,     1,   192,   0

_FRTRAIL:
    DD _FRTRAIL_TPG - _street_anims
    DW 161, 9, 0, 0
    DD _RAIL_P - _street_anims
_FRTRAIL_TPG:
    DW 0,     1,   183,   0

_RAILGLEAM:
    DD _RAILGLEAM_TPG - _street_anims
    DW 103, 1, 0, 0
    DD _P_RAILGLM - _street_anims
_RAILGLEAM_TPG:
    DW 0,     1,   251,   0

_DARK10:
    DD _DARK10_TPG - _street_anims
    DW 58, 5, 31, 20
_DARK10_TPG:
    DW 0,   181,   168,    0

_DARK11:
    DD _DARK11_TPG - _street_anims
    DW 25, 31, 29,  - 25
_DARK11_TPG:
    DW 1,    93,   214,    0

_DARK1:
    DD _DARK1_TPG - _street_anims
    DW 88, 10, 94, 31
_DARK1_TPG:
    DW 2,     1,   201,    0

_DARK2:
    DD _DARK2_TPG - _street_anims
    DW 90, 10, 6, 31
_DARK2_TPG:
    DW 1,   153,    77,    0

_DARK3:
    DD _DARK3_TPG - _street_anims
    DW 6, 92, 83, 27
_DARK3_TPG:
    DW 1,   245,   101,     0

_DARK4:
    DD _DARK4_TPG - _street_anims
    DW 6, 90, 83, 27
_DARK4_TPG:
    DW 3,    77,   128,     0

_DARK6:
    DD _DARK6_TPG - _street_anims
    DW 87, 11, 94,  - 56
_DARK6_TPG:
    DW 2,     1,   222,    0

_DARK7:
    DD _DARK7_TPG - _street_anims
    DW 90, 11, 7,  - 56
_DARK7_TPG:
    DW 1,   153,    98,    0

_DARK8:
    DD _DARK8_TPG - _street_anims
    DW 90, 11, 94,  - 56
_DARK8_TPG:
    DW 1,     1,   235,    0

_DARK9:
    DD _DARK9_TPG - _street_anims
    DW 60, 5, 34, 20
_DARK9_TPG:
    DW 0,   181,   178,    0

_LITE1:
    DD _LITE1_TPG - _street_anims
    DW 88, 10, 94, 31
_LITE1_TPG:
    DW 2,   113,   235,    0

_LITE10:
    DD _LITE10_TPG - _street_anims
    DW 58, 5, 34, 20
_LITE10_TPG:
    DW 0,   181,   163,    0

_LITE11:
    DD _LITE11_TPG - _street_anims
    DW 25, 31, 29,  - 25
_LITE11_TPG:
    DW 1,   217,   213,    0

_LITE2:
    DD _LITE2_TPG - _street_anims
    DW 90, 10, 6, 31
_LITE2_TPG:
    DW 1,     1,   214,    0

_LITE3:
    DD _LITE3_TPG - _street_anims
    DW 6, 91, 83, 27
_LITE3_TPG:
    DW 3,   245,     1,     0

_LITE4:
    DD _LITE4_TPG - _street_anims
    DW 6, 90, 83, 27
_LITE4_TPG:
    DW 3,   245,    92,     0

_LITE6:
    DD _LITE6_TPG - _street_anims
    DW 87, 11, 94,  - 56
_LITE6_TPG:
    DW 2,     1,   211,    0

_LITE7:
    DD _LITE7_TPG - _street_anims
    DW 90, 11, 7,  - 56
_LITE7_TPG:
    DW 1,   153,    87,    0

_LITE8:
    DD _LITE8_TPG - _street_anims
    DW 90, 11, 94,  - 56
_LITE8_TPG:
    DW 1,     1,   224,    0

_LITE9:
    DD _LITE9_TPG - _street_anims
    DW 60, 5, 34, 20
_LITE9_TPG:
    DW 0,   181,   173,    0

_TRAINA:
    DD _TRAINA_TPG - _street_anims
    DW 74, 81, 0, 0
    DD _TRAIN_P - _street_anims
_TRAINA_TPG:
    DW 3,     1,   115,    0

_TRAINB:
    DD _TRAINB_TPG - _street_anims
    DW 65, 81, 0, 0
    DD _TRAIN_P - _street_anims
_TRAINB_TPG:
    DW 0,   181,    82,    0

_TRAINC:
    DD _TRAINC_TPG - _street_anims
    DW 80, 81, 0, 0
    DD _TRAIN_P - _street_anims
_TRAINC_TPG:
    DW 3,    89,    85,    0

_STBREAK1:
    DD _STBREAK1_TPG - _street_anims
    DW 74,53,0,0
    DD _STBREAK_P - _street_anims
_STBREAK1_TPG:
    DW 3,    89,   166,    0

_STBREAK2:
    DD _STBREAK2_TPG - _street_anims
    DW 90,54, - 73,0
    DD _STBREAK_P - _street_anims
_STBREAK2_TPG:
    DW 1,   153,   109,    0

_STBREAK3:
    DD _STBREAK3_TPG - _street_anims
    DW 71,54,0,0
    DD _STBREAK_P - _street_anims
_STBREAK3_TPG:
    DW 3,   109,    31,    0

;*****************
;*  module: street
;*****************
    ALIGN 4

    PUBLIC _a_storm
_a_storm:
    DD _STORM01 - _street_anims
    DD _STORM03 - _street_anims
    DD _STORM05 - _street_anims
    DD _STORM07 - _street_anims
    DD _STORM09 - _street_anims
    DD _STORM11 - _street_anims
    DD ani_jump
    DD _a_storm - _street_anims

_STORM01:
    DD _STORM01_TPG - _street_anims
    DW 165, 52,  - 15,  - 9
    DD _NUSTORM_P - _street_anims
_STORM01_TPG:
    DW  0,     1,   131,   0

_STORM03:
    DD _STORM03_TPG - _street_anims
    DW 151, 61,  - 15,  - 4
_STORM03_TPG:
    DW  1,     1,    66,   0

_STORM05:
    DD _STORM05_TPG - _street_anims
    DW 173, 54,  - 9,  - 9
_STORM05_TPG:
    DW  0,     1,    56,   0

_STORM07:
    DD _STORM07_TPG - _street_anims
    DW 162, 51,  - 6,  - 8
_STORM07_TPG:
    DW  0,     1,   200,   0

_STORM09:
    DD _STORM09_TPG - _street_anims
    DW 155, 65,  - 20, 0
_STORM09_TPG:
    DW  1,     1,     1,   0

_STORM11:
    DD _STORM11_TPG - _street_anims
    DW 177, 55,  - 14,  - 5
_STORM11_TPG:
    DW  0,     1,     1,   0

    PUBLIC _a_paper1_strt
_a_paper1_strt:
    DD _PAPER1_STRT - _street_anims
    DD _PAPER2_STRT - _street_anims
    DD _PAPER3_STRT - _street_anims
    DD _PAPER4_STRT - _street_anims
    DD _PAPER5_STRT - _street_anims
    DD _PAPER6_STRT - _street_anims
    DD _PAPER7_STRT - _street_anims
    DD _PAPER8_STRT - _street_anims
    DD _PAPER9_STRT - _street_anims
    DD 0

    PUBLIC _a_big_paper_strt
_a_big_paper_strt:
    DD _LGSHEET1_STRT - _street_anims
    DD _LGSHEET2_STRT - _street_anims
    DD _LGSHEET3_STRT - _street_anims
    DD _LGSHEET4_STRT - _street_anims
    DD _LGSHEET5_STRT - _street_anims
    DD _LGSHEET6_STRT - _street_anims
    DD _LGSHEET7_STRT - _street_anims
    DD _LGSHEET8_STRT - _street_anims
    DD _LGSHEET9_STRT - _street_anims
    DD ani_jump
    DD _a_big_paper_strt - _street_anims

    PUBLIC _a_lil_paper_strt
_a_lil_paper_strt:
    DD _SMSHEET1_STRT - _street_anims
    DD _SMSHEET2_STRT - _street_anims
    DD _SMSHEET3_STRT - _street_anims
    DD _SMSHEET4_STRT - _street_anims
    DD _SMSHEET5_STRT - _street_anims
    DD _SMSHEET6_STRT - _street_anims
    DD _SMSHEET7_STRT - _street_anims
    DD _SMSHEET8_STRT - _street_anims
    DD _SMSHEET9_STRT - _street_anims
    DD ani_jump
    DD _a_lil_paper_strt - _street_anims

    PUBLIC _a_leaf_strt
_a_leaf_strt:
    DD _LEAF1_STRT - _street_anims
    DD _LEAF2_STRT - _street_anims
    DD _LEAF3_STRT - _street_anims
    DD _LEAF4_STRT - _street_anims
    DD _LEAF5_STRT - _street_anims
    DD _LEAF6_STRT - _street_anims
    DD _LEAF7_STRT - _street_anims
    DD _LEAF8_STRT - _street_anims
    DD ani_jump
    DD _a_leaf_strt - _street_anims

_PAPER1_STRT:
    DD _PAPER1_STRT_TPG - _street_anims
    DW 18, 12, 7, 11
    DD _PAPER_P - _street_anims
_PAPER1_STRT_TPG:
    DW  1,   133,   127,    0

_PAPER2_STRT:
    DD _PAPER2_STRT_TPG - _street_anims
    DW 18, 12, 7, 11
_PAPER2_STRT_TPG:
    DW  1,   133,   149,    0

_PAPER3_STRT:
    DD _PAPER3_STRT_TPG - _street_anims
    DW 18, 12, 7, 11
_PAPER3_STRT_TPG:
    DW  1,   133,   173,    0

_PAPER4_STRT:
    DD _PAPER4_STRT_TPG - _street_anims
    DW 18, 11, 7, 10
_PAPER4_STRT_TPG:
    DW  1,   133,   199,    0

_PAPER5_STRT:
    DD _PAPER5_STRT_TPG - _street_anims
    DW 18, 10, 7, 9
_PAPER5_STRT_TPG:
    DW  2,    89,   201,    0

_PAPER6_STRT:
    DD _PAPER6_STRT_TPG - _street_anims
    DW 19, 10, 7, 9
_PAPER6_STRT_TPG:
    DW  1,   133,   139,    0

    ALIGN 4
_PAPER7_STRT:
    DD _PAPER7_STRT_TPG - _street_anims
    DW 20, 12, 7, 11
_PAPER7_STRT_TPG:
    DW  1,   133,   161,    0

_PAPER8_STRT:
    DD _PAPER8_STRT_TPG - _street_anims
    DW 19, 14, 9, 13
_PAPER8_STRT_TPG:
    DW  1,   133,   185,    0

_PAPER9_STRT:
    DD _PAPER9_STRT_TPG - _street_anims
    DW 20, 15, 8, 14
_PAPER9_STRT_TPG:
    DW  1,   133,   210,    0

_LGSHEET1_STRT:
    DD _LGSHEET1_STRT_TPG - _street_anims
    DW 9, 17, 4, 8
    DD _PAPER_P - _street_anims
_LGSHEET1_STRT_TPG:
    DW  0,   241,   177,    0

_LGSHEET2_STRT:
    DD _LGSHEET2_STRT_TPG - _street_anims
    DW 12, 12, 3, 4
_LGSHEET2_STRT_TPG:
    DW  0,   241,   216,    0

_LGSHEET3_STRT:
    DD _LGSHEET3_STRT_TPG - _street_anims
    DW 14, 11, 2, 3
_LGSHEET3_STRT_TPG:
    DW  0,   165,   198,    0

_LGSHEET4_STRT:
    DD _LGSHEET4_STRT_TPG - _street_anims
    DW 11, 13, 2, 3
_LGSHEET4_STRT_TPG:
    DW  0,   229,   197,    0

_LGSHEET5_STRT:
    DD _LGSHEET5_STRT_TPG - _street_anims
    DW 5, 14, 0, 4
_LGSHEET5_STRT_TPG:
    DW  1,   245,    87,     0

_LGSHEET6_STRT:
    DD _LGSHEET6_STRT_TPG - _street_anims
    DW 11, 13, 5, 3
_LGSHEET6_STRT_TPG:
    DW  0,   241,   194,    0

_LGSHEET7_STRT:
    DD _LGSHEET7_STRT_TPG - _street_anims
    DW 14, 14, 6, 3
_LGSHEET7_STRT_TPG:
    DW  0,   165,   184,    0

_LGSHEET8_STRT:
    DD _LGSHEET8_STRT_TPG - _street_anims
    DW 11, 14, 3, 4
_LGSHEET8_STRT_TPG:
    DW  0,   169,   147,    0

_LGSHEET9_STRT:
    DD _LGSHEET9_STRT_TPG - _street_anims
    DW 9, 14, 3, 6
_LGSHEET9_STRT_TPG:
    DW  0,   241,   239,    0

_SMSHEET1_STRT:
    DD _SMSHEET1_STRT_TPG - _street_anims
    DW 7, 14, 3, 7
    DD _PAPER_P - _street_anims
_SMSHEET1_STRT_TPG:
    DW  0,   241,   163,     0

_SMSHEET2_STRT:
    DD _SMSHEET2_STRT_TPG - _street_anims
    DW 8, 9, 2, 4
_SMSHEET2_STRT_TPG:
    DW  0,   173,   117,     0

_SMSHEET3_STRT:
    DD _SMSHEET3_STRT_TPG - _street_anims
    DW 10, 9, 2, 3
_SMSHEET3_STRT_TPG:
    DW  0,   229,   188,    0

_SMSHEET4_STRT:
    DD _SMSHEET4_STRT_TPG - _street_anims
    DW 8, 10, 0, 3
_SMSHEET4_STRT_TPG:
    DW  0,   173,   126,     0

_SMSHEET5_STRT:
    DD _SMSHEET5_STRT_TPG - _street_anims
    DW 3, 11, 0, 4
_SMSHEET5_STRT_TPG:
    DW  0,   177,    63,     0

_SMSHEET6_STRT:
    DD _SMSHEET6_STRT_TPG - _street_anims
    DW 9, 9, 4, 3
_SMSHEET6_STRT_TPG:
    DW  0,   241,   207,    0

_SMSHEET7_STRT:
    DD _SMSHEET7_STRT_TPG - _street_anims
    DW 10, 11, 6, 4
_SMSHEET7_STRT_TPG:
    DW  0,   169,   136,    0

_SMSHEET8_STRT:
    DD _SMSHEET8_STRT_TPG - _street_anims
    DW 9, 11, 4, 5
_SMSHEET8_STRT_TPG:
    DW  0,   241,   228,    0

_SMSHEET9_STRT:
    DD _SMSHEET9_STRT_TPG - _street_anims
    DW 6, 10, 4, 5
_SMSHEET9_STRT_TPG:
    DW  1,   245,    77,     0

_LEAF1_STRT:
    DD _LEAF1_STRT_TPG - _street_anims
    DW 5, 3, 3, 1
    DD _PAPER_P - _street_anims
_LEAF1_STRT_TPG:
    DW  0,   173,   114,     0

_LEAF2_STRT:
    DD _LEAF2_STRT_TPG - _street_anims
    DW 3, 3, 2, 2
_LEAF2_STRT_TPG:
    DW  0,   249,    82,     0

_LEAF3_STRT:
    DD _LEAF3_STRT_TPG - _street_anims
    DW 3, 3, 1, 2
_LEAF3_STRT_TPG:
    DW  0,   177,    60,     0

_LEAF4_STRT:
    DD _LEAF4_STRT_TPG - _street_anims
    DW 4, 3, 1, 1
_LEAF4_STRT_TPG:
    DW  0,   169,   131,     0

_LEAF5_STRT:
    DD _LEAF5_STRT_TPG - _street_anims
    DW 2, 4, 0, 2
_LEAF5_STRT_TPG:
    DW  0,   177,    56,     0

_LEAF6_STRT:
    DD _LEAF6_STRT_TPG - _street_anims
    DW 2, 3, 0, 0
_LEAF6_STRT_TPG:
    DW  0,   173,   110,     0

_LEAF7_STRT:
    DD _LEAF7_STRT_TPG - _street_anims
    DW 3, 1, 2,  - 1
_LEAF7_STRT_TPG:
    DW  0,   249,    85,     0

_LEAF8_STRT:
    DD _LEAF8_STRT_TPG - _street_anims
    DW 3, 1, 2, 0
_LEAF8_STRT_TPG:
    DW  0,   173,   113,     0

_SMALL01:
    DD _SMALL01_TPG - _street_anims
    DW 9, 12, 5, 6
    DD _SMALL_p - _street_anims
_SMALL01_TPG:
    DW 0,   229,   210,    0

_SMALL02:
    DD _SMALL02_TPG - _street_anims
    DW 7, 12, 4, 6
    DD _SMALL_p - _street_anims
_SMALL02_TPG:
    DW 1,   125,   214,     0

_SMALL03:
    DD _SMALL03_TPG - _street_anims
    DW 8, 12, 4, 6
    DD _SMALL_p - _street_anims
_SMALL03_TPG:
    DW 1,   245,   203,     0

_SMALL04:
    DD _SMALL04_TPG - _street_anims
    DW 10, 11, 5, 6
    DD _SMALL_p - _street_anims
_SMALL04_TPG:
    DW 0,   229,   243,    0

_SMALL05:
    DD _SMALL05_TPG - _street_anims
    DW 10, 12, 5, 6
    DD _SMALL_p - _street_anims
_SMALL05_TPG:
    DW 1,   121,   178,    0

_SMALL06:
    DD _SMALL06_TPG - _street_anims
    DW 10, 11, 5, 5
    DD _SMALL_p - _street_anims
_SMALL06_TPG:
    DW 1,   121,   203,    0

_SMALL07:
    DD _SMALL07_TPG - _street_anims
    DW 11, 10, 6, 5
    DD _SMALL_p - _street_anims
_SMALL07_TPG:
    DW 0,   169,   161,    0

_SMALL08:
    DD _SMALL08_TPG - _street_anims
    DW 12, 13, 6, 7
    DD _SMALL_p - _street_anims
_SMALL08_TPG:
    DW 0,   169,   171,    0

_SMALL09:
    DD _SMALL09_TPG - _street_anims
    DW 11, 12, 6, 6
    DD _SMALL_p - _street_anims
_SMALL09_TPG:
    DW 0,   229,   231,    0

_SMALL10:
    DD _SMALL10_TPG - _street_anims
    DW 10, 13, 6, 6
    DD _SMALL_p - _street_anims
_SMALL10_TPG:
    DW 1,   121,   165,    0

_SMALL11:
    DD _SMALL11_TPG - _street_anims
    DW 9, 13, 5, 6
    DD _SMALL_p - _street_anims
_SMALL11_TPG:
    DW 1,   121,   190,    0

_SMALL12:
    DD _SMALL12_TPG - _street_anims
    DW 9, 13, 5, 6
    DD _SMALL_p - _street_anims
_SMALL12_TPG:
    DW 3,    77,   115,    0

_MEDIUM01:
    DD _MEDIUM01_TPG - _street_anims
    DW 16, 17, 8, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM01_TPG:
    DW 0,   165,   222,    0

_MEDIUM02:
    DD _MEDIUM02_TPG - _street_anims
    DW 15, 17, 8, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM02_TPG:
    DW 3,   237,   182,    0

_MEDIUM03:
    DD _MEDIUM03_TPG - _street_anims
    DW 16, 15, 9, 6
    DD _MEDIUM_p - _street_anims
_MEDIUM03_TPG:
    DW 0,   165,   239,    0

_MEDIUM04:
    DD _MEDIUM04_TPG - _street_anims
    DW 17, 17, 9, 7
    DD _MEDIUM_p - _street_anims
_MEDIUM04_TPG:
    DW 2,    89,   226,    0

_MEDIUM05:
    DD _MEDIUM05_TPG - _street_anims
    DW 17, 19, 9, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM05_TPG:
    DW 2,   225,   231,    0

_MEDIUM06:
    DD _MEDIUM06_TPG - _street_anims
    DW 17, 19, 9, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM06_TPG:
    DW 3,    89,    66,    0

_MEDIUM07:
    DD _MEDIUM07_TPG - _street_anims
    DW 17, 18, 10, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM07_TPG:
    DW 2,   201,   235,    0

_MEDIUM08:
    DD _MEDIUM08_TPG - _street_anims
    DW 17, 15, 10, 7
    DD _MEDIUM_p - _street_anims
_MEDIUM08_TPG:
    DW 2,    89,   211,    0

_MEDIUM09:
    DD _MEDIUM09_TPG - _street_anims
    DW 17, 15, 10, 8
    DD _MEDIUM_p - _street_anims
_MEDIUM09_TPG:
    DW 2,   225,   199,    0

_MEDIUM10:
    DD _MEDIUM10_TPG - _street_anims
    DW 17, 17, 9, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM10_TPG:
    DW 2,   225,   214,    0

_MEDIUM11:
    DD _MEDIUM11_TPG - _street_anims
    DW 16, 18, 8, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM11_TPG:
    DW 3,   237,   199,    0

_MEDIUM12:
    DD _MEDIUM12_TPG - _street_anims
    DW 15, 18, 8, 9
    DD _MEDIUM_p - _street_anims
_MEDIUM12_TPG:
    DW 3,   165,   189,    0

_LARGE01:
    DD _LARGE01_TPG - _street_anims
    DW 42, 31, 24, 17
    DD _MEDIUM_p - _street_anims
_LARGE01_TPG:
    DW 4,    89,     1,    0

_LARGE02:
    DD _LARGE02_TPG - _street_anims
    DW 46, 30, 25, 16
    DD _MEDIUM_p - _street_anims
_LARGE02_TPG:
    DW 0,   181,   217,    0

_LARGE03:
    DD _LARGE03_TPG - _street_anims
    DW 40, 30, 20, 16
    DD _MEDIUM_p - _street_anims
_LARGE03_TPG:
    DW 4,   129,    32,    0

_LARGE04:
    DD _LARGE04_TPG - _street_anims
    DW 41, 30, 18, 16
    DD _MEDIUM_p - _street_anims
_LARGE04_TPG:
    DW 4,   177,     1,    0

_LARGE05:
    DD _LARGE05_TPG - _street_anims
    DW 34, 30, 13, 16
    DD _MEDIUM_p - _street_anims
_LARGE05_TPG:
    DW 4,    89,   189,    0

_LARGE06:
    DD _LARGE06_TPG - _street_anims
    DW 26, 29, 9, 16
    DD _MEDIUM_p - _street_anims
_LARGE06_TPG:
    DW 2,   225,   170,    0

_LARGE07:
    DD _LARGE07_TPG - _street_anims
    DW 38, 29, 16, 16
    DD _MEDIUM_p - _street_anims
_LARGE07_TPG:
    DW 4,    41,   158,    0

_LARGE08:
    DD _LARGE08_TPG - _street_anims
    DW 45, 29, 22, 16
    DD _MEDIUM_p - _street_anims
_LARGE08_TPG:
    DW 0,   181,   188,    0

_LARGE09:
    DD _LARGE09_TPG - _street_anims
    DW 42, 29, 22, 16
    DD _MEDIUM_p - _street_anims
_LARGE09_TPG:
    DW 4,   133,     1,    0

_LARGE10:
    DD _LARGE10_TPG - _street_anims
    DW 40, 29, 23, 16
    DD _MEDIUM_p - _street_anims
_LARGE10_TPG:
    DW 4,   177,    31,    0

_LARGE11:
    DD _LARGE11_TPG - _street_anims
    DW 38, 30, 25, 17
    DD _MEDIUM_p - _street_anims
_LARGE11_TPG:
    DW 4,     1,   187,    0

_LARGE12:
    DD _LARGE12_TPG - _street_anims
    DW 30, 30, 22, 17
    DD _MEDIUM_p - _street_anims
_LARGE12_TPG:
    DW 4,   221,     1,    0

_XPLODE01:
    DD _XPLODE01_TPG - _street_anims
    DW 7, 10, 3, 9
    DD _SMALL_p - _street_anims
_XPLODE01_TPG:
    DW 1,   245,   193,     0

_XPLODE02:
    DD _XPLODE02_TPG - _street_anims
    DW 9, 9, 4, 10
    DD _SMALL_p - _street_anims
_XPLODE02_TPG:
    DW 0,   229,   222,    0

_XPLODE03:
    DD _XPLODE03_TPG - _street_anims
    DW 14, 10, 6, 12
    DD _SMALL_p - _street_anims
_XPLODE03_TPG:
    DW 3,   165,   179,    0

_XPLODE04:
    DD _XPLODE04_TPG - _street_anims
    DW 20, 11, 9, 12
    DD _SMALL_p - _street_anims
_XPLODE04_TPG:
    DW 2,    89,   243,    0

_XPLODE05:
    DD _XPLODE05_TPG - _street_anims
    DW 26, 10, 11, 9
    DD _SMALL_p - _street_anims
_XPLODE05_TPG:
    DW 2,   225,   160,    0

_XPLODE06:
    DD _XPLODE06_TPG - _street_anims
    DW 31, 9, 14, 7
    DD _SMALL_p - _street_anims
_XPLODE06_TPG:
    DW 1,   217,   244,    0

_XPLODE07:
    DD _XPLODE07_TPG - _street_anims
    DW 35, 8, 15, 5
    DD _SMALL_p - _street_anims
_XPLODE07_TPG:
    DW 1,   125,   246,    0

_XPLODE08:
    DD _XPLODE08_TPG - _street_anims
    DW 38, 8, 16, 5
    DD _SMALL_p - _street_anims
_XPLODE08_TPG:
    DW 1,    85,   246,    0

_XPLODE09:
    DD _XPLODE09_TPG - _street_anims
    DW 40, 8, 17, 5
    DD _SMALL_p - _street_anims
_XPLODE09_TPG:
    DW 1,    45,   246,    0

_XPLODE10:
    DD _XPLODE10_TPG - _street_anims
    DW 42, 7, 18, 4
    DD _SMALL_p - _street_anims
_XPLODE10_TPG:
    DW 0,   181,   247,    0

_XPLODE11:
    DD _XPLODE11_TPG - _street_anims
    DW 43, 3, 18, 1
    DD _SMALL_p - _street_anims
_XPLODE11_TPG:
    DW 1,     1,   246,    0

_XPLODE12:
    DD _XPLODE12_TPG - _street_anims
    DW 45, 3, 19, 1
    DD _SMALL_p - _street_anims
_XPLODE12_TPG:
    DW 0,   105,   251,    0

    ALIGN 4
    PUBLIC _a_small_rock
_a_small_rock:
    DD  _SMALL01 - _street_anims
    DD  _SMALL02 - _street_anims
    DD  _SMALL03 - _street_anims
    DD  _SMALL04 - _street_anims
    DD  _SMALL05 - _street_anims
    DD  _SMALL06 - _street_anims
_a_small_rock2:
    DD  _SMALL07 - _street_anims
    DD  _SMALL08 - _street_anims
    DD  _SMALL09 - _street_anims
    DD  _SMALL10 - _street_anims
    DD  _SMALL11 - _street_anims
    DD  _SMALL12 - _street_anims
    DD  ani_jump,_a_small_rock - _street_anims

    PUBLIC _a_med_rock
_a_med_rock:
    DD  _MEDIUM01 - _street_anims
    DD  _MEDIUM02 - _street_anims
    DD  _MEDIUM03 - _street_anims
    DD  _MEDIUM04 - _street_anims
    DD  _MEDIUM05 - _street_anims
    DD  _MEDIUM06 - _street_anims
    DD  _MEDIUM07 - _street_anims
    DD  _MEDIUM08 - _street_anims
    DD  _MEDIUM09 - _street_anims
    DD  _MEDIUM10 - _street_anims
    DD  _MEDIUM11 - _street_anims
    DD  _MEDIUM12 - _street_anims
    DD  ani_jump,_a_med_rock - _street_anims

    PUBLIC _a_large_rock
_a_large_rock:
    DD  _LARGE01 - _street_anims
    DD  _LARGE02 - _street_anims
    DD  _LARGE03 - _street_anims
    DD  _LARGE04 - _street_anims
    DD  _LARGE05 - _street_anims
    DD  _LARGE06 - _street_anims
    DD  _LARGE07 - _street_anims
    DD  _LARGE08 - _street_anims
    DD  _LARGE09 - _street_anims
    DD  _LARGE10 - _street_anims
    DD  _LARGE11 - _street_anims
    DD  _LARGE12 - _street_anims
    DD  ani_jump,_a_large_rock - _street_anims

    PUBLIC _a_crumple
_a_crumple:
    DD  _XPLODE01 - _street_anims
    DD  _XPLODE02 - _street_anims
    DD  _XPLODE03 - _street_anims
    DD  _XPLODE04 - _street_anims
    DD  _XPLODE05 - _street_anims
    DD  _XPLODE06 - _street_anims
    DD  _XPLODE07 - _street_anims
    DD  _XPLODE08 - _street_anims
    DD  _XPLODE09 - _street_anims
    DD  _XPLODE10 - _street_anims
    DD  _XPLODE11 - _street_anims
    DD  _XPLODE12 - _street_anims
    DD  0

;*********************************
;**      FLOOR DATA             **
;*********************************
    ALIGN 4
    PUBLIC _subflor_addr
_subflor_addr:
    DD  _subflor_FLR - _subflor_addr

_subflor_FLR:
    include sb_flr.i
_street_FLR:
    include st_flr.i

_PAL:
    include pal.i

_IMG:
    include img.i

END_BKGD
