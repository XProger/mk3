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
    include BKGDSBST.MOD

    ALIGN 4
    PUBLIC _subway_module
_subway_module:
    SW 0                   ; autoerase color
    SW 16                  ; initial world y
    SW 0e5H                ; ground y offset
    SW 480                 ; initial world x
    SW 0 + 64              ; scroll left limit
    SW 944 - 64 ;999       ; scroll right limit

    SD calla_subway
    SD scroll_subway       ; scroll table
    SD dlists_subway

    SD bakmods
    SD SKIP_BAKMOD         ; _baklst1 = skip (players)
    SD SKIP_BAKMOD         ; _baklst2 = skip (gleam)
    SD SKIP_BAKMOD         ; _baklst3 = skip (gleam)
    SD SKIP_BAKMOD         ; _baklst4 = skip (rails)
    SD SUBWAY1BMOD - _subway_module    ; _baklst5 = front plane / pillars
    SW 000H,0ff84H + 16
    SD SKIP_BAKMOD         ; _baklst6 = train
    SD SUBWAY2BMOD - _subway_module    ; _baklst7 = blurry back wall
    SW 000H,023H + 16 + 1

    SD CENTER_X
    SD SUBWAY1BMOD - _subway_module,worldtlx1   ; gleam
    SD SUBWAY1BMOD - _subway_module,worldtlx2   ; gleam
    SD SUBWAY1BMOD - _subway_module,worldtlx4   ; lit/unlit
    SD SUBWAY1BMOD - _subway_module,worldtlx5   ; front plane
    SD SUBWAY2BMOD - _subway_module,worldtlx7   ; blurry back wall
    SD END_LIST                ; endlist

    SD _subflor_FLR - _subway_module   ; sag
    SD _subflor_PAL - _subway_module   ; palette for floor
    SD 72                      ; floor height
    SD scrollx5                ; which scroll variable to follow
    SD skew_7

;*****************
;*  module: street                                      *
;*****************
    ALIGN 4
    PUBLIC  _street_module
_street_module:
    SW 000H            ; background color
    SW 000H            ; initial world y
    SW 0e0H    ;$f6    ; ground y offset

    SW 320         ; initial world x
    SW 0           ; scroll left limit
    SW 694         ; scroll right limit
    SD calla_street
    SD scroll_street       ; scroll table
    SD dlists_street

    SD bakmods
    SD street1BMOD - _street_module     ; _baklst1 = strip ontop of floor
    SW 000H,14 - 010H
    SD street2BMOD - _street_module     ; _baklst2 = small street
    SW 000H,0a5H - 010H
    SD street3BMOD - _street_module     ; _baklst3 = blds
    SW 04H,0ffe0H
    SD SKIP_BAKMOD                      ; _baklst4
    SD street4BMOD - _street_module     ; _baklst5 = tower
    SW 0fff8H,02aH - 010H

    SD CENTER_X
    SD street1BMOD - _street_module,worldtlx1
    SD street2BMOD - _street_module,worldtlx2
    SD street3BMOD - _street_module,worldtlx3
    SD street4BMOD - _street_module,worldtlx5
    SD END_LIST

    SD _street_FLR - _street_module    ; sag
    SD _street_PAL - _street_module    ; palette for floor
    SD 43  ;51                         ; skew height
    SD scrollx1                        ; which scroll variable to follow
    SD skew_7

    PUBLIC _subway_perm_list
_subway_perm_list:
    SD _BKRAIL      - _subway_perm_list
    SD _FRTRAIL     - _subway_perm_list
    SD _RAILGLEAM   - _subway_perm_list
    SD _TRAINA      - _subway_perm_list
    SD _TRAINB      - _subway_perm_list
    SD _TRAINC      - _subway_perm_list
    SD _LITE1       - _subway_perm_list
    SD _LITE2       - _subway_perm_list
    SD _LITE3       - _subway_perm_list
    SD _LITE4       - _subway_perm_list
    SD _LITE6       - _subway_perm_list
    SD _LITE7       - _subway_perm_list
    SD _LITE8       - _subway_perm_list
    SD _LITE9       - _subway_perm_list
    SD _LITE10      - _subway_perm_list
    SD _LITE11      - _subway_perm_list
    SD _DARK1       - _subway_perm_list
    SD _DARK2       - _subway_perm_list
    SD _DARK3       - _subway_perm_list
    SD _DARK4       - _subway_perm_list
    SD _DARK6       - _subway_perm_list
    SD _DARK7       - _subway_perm_list
    SD _DARK8       - _subway_perm_list
    SD _DARK9       - _subway_perm_list
    SD _DARK10      - _subway_perm_list
    SD _DARK11      - _subway_perm_list
    SD _STBREAK1    - _subway_perm_list
    SD _STBREAK2    - _subway_perm_list
    SD _STBREAK3    - _subway_perm_list
    SD _SMALL01     - _subway_perm_list
    SD _SMALL02     - _subway_perm_list
    SD _SMALL03     - _subway_perm_list
    SD _SMALL04     - _subway_perm_list
    SD _SMALL05     - _subway_perm_list
    SD _SMALL06     - _subway_perm_list
    SD _SMALL07     - _subway_perm_list
    SD _SMALL08     - _subway_perm_list
    SD _SMALL09     - _subway_perm_list
    SD _SMALL10     - _subway_perm_list
    SD _SMALL11     - _subway_perm_list
    SD _SMALL12     - _subway_perm_list
    SD _MEDIUM01    - _subway_perm_list
    SD _MEDIUM02    - _subway_perm_list
    SD _MEDIUM03    - _subway_perm_list
    SD _MEDIUM04    - _subway_perm_list
    SD _MEDIUM05    - _subway_perm_list
    SD _MEDIUM06    - _subway_perm_list
    SD _MEDIUM07    - _subway_perm_list
    SD _MEDIUM08    - _subway_perm_list
    SD _MEDIUM09    - _subway_perm_list
    SD _MEDIUM10    - _subway_perm_list
    SD _MEDIUM11    - _subway_perm_list
    SD _MEDIUM12    - _subway_perm_list
    SD _LARGE01     - _subway_perm_list
    SD _LARGE02     - _subway_perm_list
    SD _LARGE03     - _subway_perm_list
    SD _LARGE04     - _subway_perm_list
    SD _LARGE05     - _subway_perm_list
    SD _LARGE06     - _subway_perm_list
    SD _LARGE07     - _subway_perm_list
    SD _LARGE08     - _subway_perm_list
    SD _LARGE09     - _subway_perm_list
    SD _LARGE10     - _subway_perm_list
    SD _LARGE11     - _subway_perm_list
    SD _LARGE12     - _subway_perm_list
    SD _XPLODE01    - _subway_perm_list
    SD _XPLODE02    - _subway_perm_list
    SD _XPLODE03    - _subway_perm_list
    SD _XPLODE04    - _subway_perm_list
    SD _XPLODE05    - _subway_perm_list
    SD _XPLODE06    - _subway_perm_list
    SD _XPLODE07    - _subway_perm_list
    SD _XPLODE08    - _subway_perm_list
    SD _XPLODE09    - _subway_perm_list
    SD _XPLODE10    - _subway_perm_list
    SD _XPLODE11    - _subway_perm_list
    SD _XPLODE12    - _subway_perm_list
    SD 0

    PUBLIC _street_perm_list
_street_perm_list:
    SD _STORM01         - _street_perm_list
    SD _STORM03         - _street_perm_list
    SD _STORM05         - _street_perm_list
    SD _STORM07         - _street_perm_list
    SD _STORM09         - _street_perm_list
    SD _STORM11         - _street_perm_list
    SD _PAPER1_STRT     - _street_perm_list
    SD _PAPER2_STRT     - _street_perm_list
    SD _PAPER3_STRT     - _street_perm_list
    SD _PAPER4_STRT     - _street_perm_list
    SD _PAPER5_STRT     - _street_perm_list
    SD _PAPER6_STRT     - _street_perm_list
    SD _PAPER7_STRT     - _street_perm_list
    SD _PAPER8_STRT     - _street_perm_list
    SD _PAPER9_STRT     - _street_perm_list
    SD _LGSHEET1_STRT   - _street_perm_list
    SD _LGSHEET2_STRT   - _street_perm_list
    SD _LGSHEET3_STRT   - _street_perm_list
    SD _LGSHEET4_STRT   - _street_perm_list
    SD _LGSHEET5_STRT   - _street_perm_list
    SD _LGSHEET6_STRT   - _street_perm_list
    SD _LGSHEET7_STRT   - _street_perm_list
    SD _LGSHEET8_STRT   - _street_perm_list
    SD _LGSHEET9_STRT   - _street_perm_list
    SD _SMSHEET1_STRT   - _street_perm_list
    SD _SMSHEET2_STRT   - _street_perm_list
    SD _SMSHEET3_STRT   - _street_perm_list
    SD _SMSHEET4_STRT   - _street_perm_list
    SD _SMSHEET5_STRT   - _street_perm_list
    SD _SMSHEET6_STRT   - _street_perm_list
    SD _SMSHEET7_STRT   - _street_perm_list
    SD _SMSHEET8_STRT   - _street_perm_list
    SD _SMSHEET9_STRT   - _street_perm_list
    SD _LEAF1_STRT      - _street_perm_list
    SD _LEAF2_STRT      - _street_perm_list
    SD _LEAF3_STRT      - _street_perm_list
    SD _LEAF4_STRT      - _street_perm_list
    SD _LEAF5_STRT      - _street_perm_list
    SD _LEAF6_STRT      - _street_perm_list
    SD _LEAF7_STRT      - _street_perm_list
    SD _LEAF8_STRT      - _street_perm_list
    SD _SMALL01         - _street_perm_list
    SD _SMALL02         - _street_perm_list
    SD _SMALL03         - _street_perm_list
    SD _SMALL04         - _street_perm_list
    SD _SMALL05         - _street_perm_list
    SD _SMALL06         - _street_perm_list
    SD _SMALL07         - _street_perm_list
    SD _SMALL08         - _street_perm_list
    SD _SMALL09         - _street_perm_list
    SD _SMALL10         - _street_perm_list
    SD _SMALL11         - _street_perm_list
    SD _SMALL12         - _street_perm_list
    SD _MEDIUM01        - _street_perm_list
    SD _MEDIUM02        - _street_perm_list
    SD _MEDIUM03        - _street_perm_list
    SD _MEDIUM04        - _street_perm_list
    SD _MEDIUM05        - _street_perm_list
    SD _MEDIUM06        - _street_perm_list
    SD _MEDIUM07        - _street_perm_list
    SD _MEDIUM08        - _street_perm_list
    SD _MEDIUM09        - _street_perm_list
    SD _MEDIUM10        - _street_perm_list
    SD _MEDIUM11        - _street_perm_list
    SD _MEDIUM12        - _street_perm_list
    SD _LARGE01         - _street_perm_list
    SD _LARGE02         - _street_perm_list
    SD _LARGE03         - _street_perm_list
    SD _LARGE04         - _street_perm_list
    SD _LARGE05         - _street_perm_list
    SD _LARGE06         - _street_perm_list
    SD _LARGE07         - _street_perm_list
    SD _LARGE08         - _street_perm_list
    SD _LARGE09         - _street_perm_list
    SD _LARGE10         - _street_perm_list
    SD _LARGE11         - _street_perm_list
    SD _LARGE12         - _street_perm_list
    SD _XPLODE01        - _street_perm_list
    SD _XPLODE02        - _street_perm_list
    SD _XPLODE03        - _street_perm_list
    SD _XPLODE04        - _street_perm_list
    SD _XPLODE05        - _street_perm_list
    SD _XPLODE06        - _street_perm_list
    SD _XPLODE07        - _street_perm_list
    SD _XPLODE08        - _street_perm_list
    SD _XPLODE09        - _street_perm_list
    SD _XPLODE10        - _street_perm_list
    SD _XPLODE11        - _street_perm_list
    SD _XPLODE12        - _street_perm_list
    SD 0

    PUBLIC _train_pieces
_train_pieces:
    SD _TRAINA - _train_pieces
    SD _TRAINB - _train_pieces
    SD _TRAINC - _train_pieces

    PUBLIC _unlit_object_table
_unlit_object_table:
    ; left side
    SD _DARK1 - _unlit_object_table
    SD _P_DARK1 - _unlit_object_table
    SW 17+15+85*001dh/100
    SW 1+14+80*0154h/100
    SD 0

    SD _DARK2 - _unlit_object_table
    SD _P_DARK1 - _unlit_object_table
    SW 17+15+85*001dh/100
    SW 1+14+80*01c2h/100
    SD 0

    SD _DARK4 - _unlit_object_table
    SD _P_DARK3 - _unlit_object_table
    SW 17+15+85*0022h/100
    SW 1+12+80*0165h/100
    SD 0

    SD _DARK6 - _unlit_object_table
    SD _P_DARK6 - _unlit_object_table
    SW 17+15+85*0084h/100
    SW 1+16+80*0155h/100
    SD 0

    SD _DARK7 - _unlit_object_table
    SD _P_DARK6 - _unlit_object_table
    SW 17+15+85*0084h/100
    SW 1+12+80*01c2h/100
    SD 0

    SD _DARK9 - _unlit_object_table
    SD _P_DLITE - _unlit_object_table
    SW 17+13+85*0028h/100
    SW 1+14+80*019fh/100
    SD 0

    ; right side
    SD _DARK1 - _unlit_object_table
    SD _P_DARK1 - _unlit_object_table
    SW 17+15+85*001dh/100
    SW 14+80*053bh/100
    SD 1

    SD _DARK2 - _unlit_object_table
    SD _P_DARK1 - _unlit_object_table
    SW 17+15+85*001dh/100
    SW 13+80*04cch/100
    SD 1

    SD _DARK3 - _unlit_object_table
    SD _P_DARK3 - _unlit_object_table
    SW 17+15+85*0022h/100
    SW 14+80*0594h/100
    SD 1

    SD _DARK6 - _unlit_object_table
    SD _P_DARK6 - _unlit_object_table
    SW 17+15+85*0084h/100
    SW 12+80*053dh/100
    SD 1

    SD _DARK7 - _unlit_object_table
    SD _P_DARK6 - _unlit_object_table
    SW 17+15+85*0084h/100
    SW 13+80*04cch/100
    SD 1

    SD _DARK9 - _unlit_object_table
    SD _P_DLITE - _unlit_object_table
    SW 17+13+85*0028h/100
    SW 14+80*0513h/100
    SD 1

    ; middle
    SD _DARK1 - _unlit_object_table
    SD _P_DARK1 - _unlit_object_table
    SW 17+15+85*001dh/100
    SW 730
    SD 1

    SD _DARK1 - _unlit_object_table
    SD _P_DARK1 - _unlit_object_table
    SW 17+15+85*001dh/100
    SW 642
    SD 0

    SD _DARK3 - _unlit_object_table
    SD _P_DARK3 - _unlit_object_table
    SW 17+15+85*0022h/100
    SW 800+1
    SD 1

    SD _DARK4 - _unlit_object_table
    SD _P_DARK3 - _unlit_object_table
    SW 17+15+85*0022h/100
    SW 653-1
    SD 0

    SD _DARK8 - _unlit_object_table
    SD _P_DARK8 - _unlit_object_table
    SW 17+15+85*0084h/100
    SW 640
    SD 0

    SD _DARK8 - _unlit_object_table
    SD _P_DARK8 - _unlit_object_table
    SW 17+15+85*0084h/100
    SW 729
    SD 1

    SD _DARK10 - _unlit_object_table
    SD _P_DLITE - _unlit_object_table
    SW 17+13+85*0029h/100
    SW 701
    SD 0
    SD _DARK11 - _unlit_object_table
    SD _P_DARK11 - _unlit_object_table
    SW 17+19+85*005fh/100
    SW 705
    SD 0
    SD _DARK11 - _unlit_object_table
    SD _P_DARK11 - _unlit_object_table
    SW 17+19+85*005fh/100
    SW 728
    SD 1

    ; end
    SD 0
    SD 0
    SW 0
    SW 0
    SD 0

    PUBLIC _lit_object_table
_lit_object_table:
    ; left side
    SD _LITE1 - _lit_object_table
    SD _P_LITE1 - _lit_object_table
    SW 17+15+85*001dh/100
    SW 1+14+80*0154h/100
    SD 0

    SD _LITE2 - _lit_object_table
    SD _P_LITE1 - _lit_object_table
    SW 17+15+85*001dh/100
    SW 1+14+80*01c2h/100
    SD 0

    SD _LITE4 - _lit_object_table
    SD _P_LITE3 - _lit_object_table
    SW 17+15+85*0022h/100
    SW 1+12+80*0165h/100
    SD 0

    SD _LITE6 - _lit_object_table
    SD _P_LITE6 - _lit_object_table
    SW 17+15+85*0084h/100
    SW 1+16+80*0155h/100
    SD 0

    SD _LITE7 - _lit_object_table
    SD _P_LITE6 - _lit_object_table
    SW 17+15+85*0084h/100
    SW 1+12+80*01c2h/100
    SD 0

    SD _LITE9 - _lit_object_table
    SD _P_LLITE - _lit_object_table
    SW 17+13+85*0028h/100
    SW 1+14+80*019fh/100
    SD 0

    ; right side
    SD _LITE1 - _lit_object_table
    SD _P_LITE1 - _lit_object_table
    SW 17+15+85*001dh/100
    SW 14+80*053bh/100
    SD 1

    SD _LITE2 - _lit_object_table
    SD _P_LITE1 - _lit_object_table
    SW 17+15+85*001dh/100
    SW 13+80*04cch/100
    SD 1

    SD _LITE3 - _lit_object_table
    SD _P_LITE3 - _lit_object_table
    SW 17+15+85*0022h/100
    SW 14+80*0594h/100
    SD 1

    SD _LITE6 - _lit_object_table
    SD _P_LITE6 - _lit_object_table
    SW 17+15+85*0084h/100
    SW 12+80*053dh/100
    SD 1

    SD _LITE7 - _lit_object_table
    SD _P_LITE6 - _lit_object_table
    SW 17+15+85*0084h/100
    SW 13+80*04cch/100
    SD 1

    SD _LITE9 - _lit_object_table
    SD _P_LLITE - _lit_object_table
    SW 17+13+85*0028h/100
    SW 14+80*0513h/100
    SD 1

    ; middle
    SD _LITE1 - _lit_object_table
    SD _P_LITE1 - _lit_object_table
    SW 17+15+85*001dh/100
    SW 730
    SD 1

    SD _LITE1 - _lit_object_table
    SD _P_LITE1 - _lit_object_table
    SW 17+15+85*001dh/100
    SW 642
    SD 0

    SD _LITE3 - _lit_object_table
    SD _P_LITE3 - _lit_object_table
    SW 17+15+85*0022h/100
    SW 800
    SD 1

    SD _LITE4 - _lit_object_table
    SD _P_LITE3 - _lit_object_table
    SW 17+15+85*0022h/100
    SW 653
    SD 1

    SD _LITE8 - _lit_object_table
    SD _P_LITE8 - _lit_object_table
    SW 17+15+85*0084h/100
    SW 640
    SD 0

    SD _LITE8 - _lit_object_table
    SD _P_LITE8 - _lit_object_table
    SW 17+15+85*0084h/100
    SW 729
    SD 1

    SD _LITE10 - _lit_object_table
    SD _P_LLITE - _lit_object_table
    SW 17+14+85*0029h/100
    SW 701
    SD 0

    SD _LITE11 - _lit_object_table
    SD _P_LITE11 - _lit_object_table
    SW 17+19+85*005fh/100
    SW 705
    SD 0

    SD _LITE11 - _lit_object_table
    SD _P_LITE11 - _lit_object_table
    SW 17+19+85*005fh/100
    SW 728
    SD 1

    ; end
    SD 0
    SD 0
    SW 0
    SW 0
    SD 0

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
    SD _BKRAIL_TPG - _street_anims
    SW 161, 8, 0, 0
    SD _RAIL_P - _street_anims
_BKRAIL_TPG:
    SW 0,     1,   192,   0

_FRTRAIL:
    SD _FRTRAIL_TPG - _street_anims
    SW 161, 9, 0, 0
    SD _RAIL_P - _street_anims
_FRTRAIL_TPG:
    SW 0,     1,   183,   0

_RAILGLEAM:
    SD _RAILGLEAM_TPG - _street_anims
    SW 103, 1, 0, 0
    SD _P_RAILGLM - _street_anims
_RAILGLEAM_TPG:
    SW 0,     1,   251,   0

_DARK10:
    SD _DARK10_TPG - _street_anims
    SW 58, 5, 31, 20
_DARK10_TPG:
    SW 0,   181,   168,    0

_DARK11:
    SD _DARK11_TPG - _street_anims
    SW 25, 31, 29,  - 25
_DARK11_TPG:
    SW 1,    93,   214,    0

_DARK1:
    SD _DARK1_TPG - _street_anims
    SW 88, 10, 94, 31
_DARK1_TPG:
    SW 2,     1,   201,    0

_DARK2:
    SD _DARK2_TPG - _street_anims
    SW 90, 10, 6, 31
_DARK2_TPG:
    SW 1,   153,    77,    0

_DARK3:
    SD _DARK3_TPG - _street_anims
    SW 6, 92, 83, 27
_DARK3_TPG:
    SW 1,   245,   101,     0

_DARK4:
    SD _DARK4_TPG - _street_anims
    SW 6, 90, 83, 27
_DARK4_TPG:
    SW 3,    77,   128,     0

_DARK6:
    SD _DARK6_TPG - _street_anims
    SW 87, 11, 94,  - 56
_DARK6_TPG:
    SW 2,     1,   222,    0

_DARK7:
    SD _DARK7_TPG - _street_anims
    SW 90, 11, 7,  - 56
_DARK7_TPG:
    SW 1,   153,    98,    0

_DARK8:
    SD _DARK8_TPG - _street_anims
    SW 90, 11, 94,  - 56
_DARK8_TPG:
    SW 1,     1,   235,    0

_DARK9:
    SD _DARK9_TPG - _street_anims
    SW 60, 5, 34, 20
_DARK9_TPG:
    SW 0,   181,   178,    0

_LITE1:
    SD _LITE1_TPG - _street_anims
    SW 88, 10, 94, 31
_LITE1_TPG:
    SW 2,   113,   235,    0

_LITE10:
    SD _LITE10_TPG - _street_anims
    SW 58, 5, 34, 20
_LITE10_TPG:
    SW 0,   181,   163,    0

_LITE11:
    SD _LITE11_TPG - _street_anims
    SW 25, 31, 29,  - 25
_LITE11_TPG:
    SW 1,   217,   213,    0

_LITE2:
    SD _LITE2_TPG - _street_anims
    SW 90, 10, 6, 31
_LITE2_TPG:
    SW 1,     1,   214,    0

_LITE3:
    SD _LITE3_TPG - _street_anims
    SW 6, 91, 83, 27
_LITE3_TPG:
    SW 3,   245,     1,     0

_LITE4:
    SD _LITE4_TPG - _street_anims
    SW 6, 90, 83, 27
_LITE4_TPG:
    SW 3,   245,    92,     0

_LITE6:
    SD _LITE6_TPG - _street_anims
    SW 87, 11, 94,  - 56
_LITE6_TPG:
    SW 2,     1,   211,    0

_LITE7:
    SD _LITE7_TPG - _street_anims
    SW 90, 11, 7,  - 56
_LITE7_TPG:
    SW 1,   153,    87,    0

_LITE8:
    SD _LITE8_TPG - _street_anims
    SW 90, 11, 94,  - 56
_LITE8_TPG:
    SW 1,     1,   224,    0

_LITE9:
    SD _LITE9_TPG - _street_anims
    SW 60, 5, 34, 20
_LITE9_TPG:
    SW 0,   181,   173,    0

_TRAINA:
    SD _TRAINA_TPG - _street_anims
    SW 74, 81, 0, 0
    SD _TRAIN_P - _street_anims
_TRAINA_TPG:
    SW 3,     1,   115,    0

_TRAINB:
    SD _TRAINB_TPG - _street_anims
    SW 65, 81, 0, 0
    SD _TRAIN_P - _street_anims
_TRAINB_TPG:
    SW 0,   181,    82,    0

_TRAINC:
    SD _TRAINC_TPG - _street_anims
    SW 80, 81, 0, 0
    SD _TRAIN_P - _street_anims
_TRAINC_TPG:
    SW 3,    89,    85,    0

_STBREAK1:
    SD _STBREAK1_TPG - _street_anims
    SW 74,53,0,0
    SD _STBREAK_P - _street_anims
_STBREAK1_TPG:
    SW 3,    89,   166,    0

_STBREAK2:
    SD _STBREAK2_TPG - _street_anims
    SW 90,54, - 73,0
    SD _STBREAK_P - _street_anims
_STBREAK2_TPG:
    SW 1,   153,   109,    0

_STBREAK3:
    SD _STBREAK3_TPG - _street_anims
    SW 71,54,0,0
    SD _STBREAK_P - _street_anims
_STBREAK3_TPG:
    SW 3,   109,    31,    0

;*****************
;*  module: street
;*****************
    ALIGN 4

    PUBLIC _a_storm
_a_storm:
    SD _STORM01 - _street_anims
    SD _STORM03 - _street_anims
    SD _STORM05 - _street_anims
    SD _STORM07 - _street_anims
    SD _STORM09 - _street_anims
    SD _STORM11 - _street_anims
    SD ani_jump
    SD _a_storm - _street_anims

_STORM01:
    SD _STORM01_TPG - _street_anims
    SW 165, 52,  - 15,  - 9
    SD _NUSTORM_P - _street_anims
_STORM01_TPG:
    SW 0,     1,   131,   0

_STORM03:
    SD _STORM03_TPG - _street_anims
    SW 151, 61,  - 15,  - 4
_STORM03_TPG:
    SW 1,     1,    66,   0

_STORM05:
    SD _STORM05_TPG - _street_anims
    SW 173, 54,  - 9,  - 9
_STORM05_TPG:
    SW 0,     1,    56,   0

_STORM07:
    SD _STORM07_TPG - _street_anims
    SW 162, 51,  - 6,  - 8
_STORM07_TPG:
    SW 0,     1,   200,   0

_STORM09:
    SD _STORM09_TPG - _street_anims
    SW 155, 65,  - 20, 0
_STORM09_TPG:
    SW 1,     1,     1,   0

_STORM11:
    SD _STORM11_TPG - _street_anims
    SW 177, 55,  - 14,  - 5
_STORM11_TPG:
    SW 0,     1,     1,   0

    PUBLIC _a_paper1_strt
_a_paper1_strt:
    SD _PAPER1_STRT - _street_anims
    SD _PAPER2_STRT - _street_anims
    SD _PAPER3_STRT - _street_anims
    SD _PAPER4_STRT - _street_anims
    SD _PAPER5_STRT - _street_anims
    SD _PAPER6_STRT - _street_anims
    SD _PAPER7_STRT - _street_anims
    SD _PAPER8_STRT - _street_anims
    SD _PAPER9_STRT - _street_anims
    SD 0

    PUBLIC _a_big_paper_strt
_a_big_paper_strt:
    SD _LGSHEET1_STRT - _street_anims
    SD _LGSHEET2_STRT - _street_anims
    SD _LGSHEET3_STRT - _street_anims
    SD _LGSHEET4_STRT - _street_anims
    SD _LGSHEET5_STRT - _street_anims
    SD _LGSHEET6_STRT - _street_anims
    SD _LGSHEET7_STRT - _street_anims
    SD _LGSHEET8_STRT - _street_anims
    SD _LGSHEET9_STRT - _street_anims
    SD ani_jump
    SD _a_big_paper_strt - _street_anims

    PUBLIC _a_lil_paper_strt
_a_lil_paper_strt:
    SD _SMSHEET1_STRT - _street_anims
    SD _SMSHEET2_STRT - _street_anims
    SD _SMSHEET3_STRT - _street_anims
    SD _SMSHEET4_STRT - _street_anims
    SD _SMSHEET5_STRT - _street_anims
    SD _SMSHEET6_STRT - _street_anims
    SD _SMSHEET7_STRT - _street_anims
    SD _SMSHEET8_STRT - _street_anims
    SD _SMSHEET9_STRT - _street_anims
    SD ani_jump
    SD _a_lil_paper_strt - _street_anims

    PUBLIC _a_leaf_strt
_a_leaf_strt:
    SD _LEAF1_STRT - _street_anims
    SD _LEAF2_STRT - _street_anims
    SD _LEAF3_STRT - _street_anims
    SD _LEAF4_STRT - _street_anims
    SD _LEAF5_STRT - _street_anims
    SD _LEAF6_STRT - _street_anims
    SD _LEAF7_STRT - _street_anims
    SD _LEAF8_STRT - _street_anims
    SD ani_jump
    SD _a_leaf_strt - _street_anims

_PAPER1_STRT:
    SD _PAPER1_STRT_TPG - _street_anims
    SW 18, 12, 7, 11
    SD _PAPER_P - _street_anims
_PAPER1_STRT_TPG:
    SW 1,   133,   127,    0

_PAPER2_STRT:
    SD _PAPER2_STRT_TPG - _street_anims
    SW 18, 12, 7, 11
_PAPER2_STRT_TPG:
    SW 1,   133,   149,    0

_PAPER3_STRT:
    SD _PAPER3_STRT_TPG - _street_anims
    SW 18, 12, 7, 11
_PAPER3_STRT_TPG:
    SW 1,   133,   173,    0

_PAPER4_STRT:
    SD _PAPER4_STRT_TPG - _street_anims
    SW 18, 11, 7, 10
_PAPER4_STRT_TPG:
    SW 1,   133,   199,    0

_PAPER5_STRT:
    SD _PAPER5_STRT_TPG - _street_anims
    SW 18, 10, 7, 9
_PAPER5_STRT_TPG:
    SW 2,    89,   201,    0

_PAPER6_STRT:
    SD _PAPER6_STRT_TPG - _street_anims
    SW 19, 10, 7, 9
_PAPER6_STRT_TPG:
    SW 1,   133,   139,    0

    ALIGN 4
_PAPER7_STRT:
    SD _PAPER7_STRT_TPG - _street_anims
    SW 20, 12, 7, 11
_PAPER7_STRT_TPG:
    SW 1,   133,   161,    0

_PAPER8_STRT:
    SD _PAPER8_STRT_TPG - _street_anims
    SW 19, 14, 9, 13
_PAPER8_STRT_TPG:
    SW 1,   133,   185,    0

_PAPER9_STRT:
    SD _PAPER9_STRT_TPG - _street_anims
    SW 20, 15, 8, 14
_PAPER9_STRT_TPG:
    SW 1,   133,   210,    0

_LGSHEET1_STRT:
    SD _LGSHEET1_STRT_TPG - _street_anims
    SW 9, 17, 4, 8
    SD _PAPER_P - _street_anims
_LGSHEET1_STRT_TPG:
    SW 0,   241,   177,    0

_LGSHEET2_STRT:
    SD _LGSHEET2_STRT_TPG - _street_anims
    SW 12, 12, 3, 4
_LGSHEET2_STRT_TPG:
    SW 0,   241,   216,    0

_LGSHEET3_STRT:
    SD _LGSHEET3_STRT_TPG - _street_anims
    SW 14, 11, 2, 3
_LGSHEET3_STRT_TPG:
    SW 0,   165,   198,    0

_LGSHEET4_STRT:
    SD _LGSHEET4_STRT_TPG - _street_anims
    SW 11, 13, 2, 3
_LGSHEET4_STRT_TPG:
    SW 0,   229,   197,    0

_LGSHEET5_STRT:
    SD _LGSHEET5_STRT_TPG - _street_anims
    SW 5, 14, 0, 4
_LGSHEET5_STRT_TPG:
    SW 1,   245,    87,     0

_LGSHEET6_STRT:
    SD _LGSHEET6_STRT_TPG - _street_anims
    SW 11, 13, 5, 3
_LGSHEET6_STRT_TPG:
    SW 0,   241,   194,    0

_LGSHEET7_STRT:
    SD _LGSHEET7_STRT_TPG - _street_anims
    SW 14, 14, 6, 3
_LGSHEET7_STRT_TPG:
    SW 0,   165,   184,    0

_LGSHEET8_STRT:
    SD _LGSHEET8_STRT_TPG - _street_anims
    SW 11, 14, 3, 4
_LGSHEET8_STRT_TPG:
    SW 0,   169,   147,    0

_LGSHEET9_STRT:
    SD _LGSHEET9_STRT_TPG - _street_anims
    SW 9, 14, 3, 6
_LGSHEET9_STRT_TPG:
    SW 0,   241,   239,    0

_SMSHEET1_STRT:
    SD _SMSHEET1_STRT_TPG - _street_anims
    SW 7, 14, 3, 7
    SD _PAPER_P - _street_anims
_SMSHEET1_STRT_TPG:
    SW 0,   241,   163,     0

_SMSHEET2_STRT:
    SD _SMSHEET2_STRT_TPG - _street_anims
    SW 8, 9, 2, 4
_SMSHEET2_STRT_TPG:
    SW 0,   173,   117,     0

_SMSHEET3_STRT:
    SD _SMSHEET3_STRT_TPG - _street_anims
    SW 10, 9, 2, 3
_SMSHEET3_STRT_TPG:
    SW 0,   229,   188,    0

_SMSHEET4_STRT:
    SD _SMSHEET4_STRT_TPG - _street_anims
    SW 8, 10, 0, 3
_SMSHEET4_STRT_TPG:
    SW 0,   173,   126,     0

_SMSHEET5_STRT:
    SD _SMSHEET5_STRT_TPG - _street_anims
    SW 3, 11, 0, 4
_SMSHEET5_STRT_TPG:
    SW 0,   177,    63,     0

_SMSHEET6_STRT:
    SD _SMSHEET6_STRT_TPG - _street_anims
    SW 9, 9, 4, 3
_SMSHEET6_STRT_TPG:
    SW 0,   241,   207,    0

_SMSHEET7_STRT:
    SD _SMSHEET7_STRT_TPG - _street_anims
    SW 10, 11, 6, 4
_SMSHEET7_STRT_TPG:
    SW 0,   169,   136,    0

_SMSHEET8_STRT:
    SD _SMSHEET8_STRT_TPG - _street_anims
    SW 9, 11, 4, 5
_SMSHEET8_STRT_TPG:
    SW 0,   241,   228,    0

_SMSHEET9_STRT:
    SD _SMSHEET9_STRT_TPG - _street_anims
    SW 6, 10, 4, 5
_SMSHEET9_STRT_TPG:
    SW 1,   245,    77,     0

_LEAF1_STRT:
    SD _LEAF1_STRT_TPG - _street_anims
    SW 5, 3, 3, 1
    SD _PAPER_P - _street_anims
_LEAF1_STRT_TPG:
    SW 0,   173,   114,     0

_LEAF2_STRT:
    SD _LEAF2_STRT_TPG - _street_anims
    SW 3, 3, 2, 2
_LEAF2_STRT_TPG:
    SW 0,   249,    82,     0

_LEAF3_STRT:
    SD _LEAF3_STRT_TPG - _street_anims
    SW 3, 3, 1, 2
_LEAF3_STRT_TPG:
    SW 0,   177,    60,     0

_LEAF4_STRT:
    SD _LEAF4_STRT_TPG - _street_anims
    SW 4, 3, 1, 1
_LEAF4_STRT_TPG:
    SW 0,   169,   131,     0

_LEAF5_STRT:
    SD _LEAF5_STRT_TPG - _street_anims
    SW 2, 4, 0, 2
_LEAF5_STRT_TPG:
    SW 0,   177,    56,     0

_LEAF6_STRT:
    SD _LEAF6_STRT_TPG - _street_anims
    SW 2, 3, 0, 0
_LEAF6_STRT_TPG:
    SW 0,   173,   110,     0

_LEAF7_STRT:
    SD _LEAF7_STRT_TPG - _street_anims
    SW 3, 1, 2,  - 1
_LEAF7_STRT_TPG:
    SW 0,   249,    85,     0

_LEAF8_STRT:
    SD _LEAF8_STRT_TPG - _street_anims
    SW 3, 1, 2, 0
_LEAF8_STRT_TPG:
    SW 0,   173,   113,     0

_SMALL01:
    SD _SMALL01_TPG - _street_anims
    SW 9, 12, 5, 6
    SD _SMALL_p - _street_anims
_SMALL01_TPG:
    SW 0,   229,   210,    0

_SMALL02:
    SD _SMALL02_TPG - _street_anims
    SW 7, 12, 4, 6
    SD _SMALL_p - _street_anims
_SMALL02_TPG:
    SW 1,   125,   214,     0

_SMALL03:
    SD _SMALL03_TPG - _street_anims
    SW 8, 12, 4, 6
    SD _SMALL_p - _street_anims
_SMALL03_TPG:
    SW 1,   245,   203,     0

_SMALL04:
    SD _SMALL04_TPG - _street_anims
    SW 10, 11, 5, 6
    SD _SMALL_p - _street_anims
_SMALL04_TPG:
    SW 0,   229,   243,    0

_SMALL05:
    SD _SMALL05_TPG - _street_anims
    SW 10, 12, 5, 6
    SD _SMALL_p - _street_anims
_SMALL05_TPG:
    SW 1,   121,   178,    0

_SMALL06:
    SD _SMALL06_TPG - _street_anims
    SW 10, 11, 5, 5
    SD _SMALL_p - _street_anims
_SMALL06_TPG:
    SW 1,   121,   203,    0

_SMALL07:
    SD _SMALL07_TPG - _street_anims
    SW 11, 10, 6, 5
    SD _SMALL_p - _street_anims
_SMALL07_TPG:
    SW 0,   169,   161,    0

_SMALL08:
    SD _SMALL08_TPG - _street_anims
    SW 12, 13, 6, 7
    SD _SMALL_p - _street_anims
_SMALL08_TPG:
    SW 0,   169,   171,    0

_SMALL09:
    SD _SMALL09_TPG - _street_anims
    SW 11, 12, 6, 6
    SD _SMALL_p - _street_anims
_SMALL09_TPG:
    SW 0,   229,   231,    0

_SMALL10:
    SD _SMALL10_TPG - _street_anims
    SW 10, 13, 6, 6
    SD _SMALL_p - _street_anims
_SMALL10_TPG:
    SW 1,   121,   165,    0

_SMALL11:
    SD _SMALL11_TPG - _street_anims
    SW 9, 13, 5, 6
    SD _SMALL_p - _street_anims
_SMALL11_TPG:
    SW 1,   121,   190,    0

_SMALL12:
    SD _SMALL12_TPG - _street_anims
    SW 9, 13, 5, 6
    SD _SMALL_p - _street_anims
_SMALL12_TPG:
    SW 3,    77,   115,    0

_MEDIUM01:
    SD _MEDIUM01_TPG - _street_anims
    SW 16, 17, 8, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM01_TPG:
    SW 0,   165,   222,    0

_MEDIUM02:
    SD _MEDIUM02_TPG - _street_anims
    SW 15, 17, 8, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM02_TPG:
    SW 3,   237,   182,    0

_MEDIUM03:
    SD _MEDIUM03_TPG - _street_anims
    SW 16, 15, 9, 6
    SD _MEDIUM_p - _street_anims
_MEDIUM03_TPG:
    SW 0,   165,   239,    0

_MEDIUM04:
    SD _MEDIUM04_TPG - _street_anims
    SW 17, 17, 9, 7
    SD _MEDIUM_p - _street_anims
_MEDIUM04_TPG:
    SW 2,    89,   226,    0

_MEDIUM05:
    SD _MEDIUM05_TPG - _street_anims
    SW 17, 19, 9, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM05_TPG:
    SW 2,   225,   231,    0

_MEDIUM06:
    SD _MEDIUM06_TPG - _street_anims
    SW 17, 19, 9, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM06_TPG:
    SW 3,    89,    66,    0

_MEDIUM07:
    SD _MEDIUM07_TPG - _street_anims
    SW 17, 18, 10, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM07_TPG:
    SW 2,   201,   235,    0

_MEDIUM08:
    SD _MEDIUM08_TPG - _street_anims
    SW 17, 15, 10, 7
    SD _MEDIUM_p - _street_anims
_MEDIUM08_TPG:
    SW 2,    89,   211,    0

_MEDIUM09:
    SD _MEDIUM09_TPG - _street_anims
    SW 17, 15, 10, 8
    SD _MEDIUM_p - _street_anims
_MEDIUM09_TPG:
    SW 2,   225,   199,    0

_MEDIUM10:
    SD _MEDIUM10_TPG - _street_anims
    SW 17, 17, 9, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM10_TPG:
    SW 2,   225,   214,    0

_MEDIUM11:
    SD _MEDIUM11_TPG - _street_anims
    SW 16, 18, 8, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM11_TPG:
    SW 3,   237,   199,    0

_MEDIUM12:
    SD _MEDIUM12_TPG - _street_anims
    SW 15, 18, 8, 9
    SD _MEDIUM_p - _street_anims
_MEDIUM12_TPG:
    SW 3,   165,   189,    0

_LARGE01:
    SD _LARGE01_TPG - _street_anims
    SW 42, 31, 24, 17
    SD _MEDIUM_p - _street_anims
_LARGE01_TPG:
    SW 4,    89,     1,    0

_LARGE02:
    SD _LARGE02_TPG - _street_anims
    SW 46, 30, 25, 16
    SD _MEDIUM_p - _street_anims
_LARGE02_TPG:
    SW 0,   181,   217,    0

_LARGE03:
    SD _LARGE03_TPG - _street_anims
    SW 40, 30, 20, 16
    SD _MEDIUM_p - _street_anims
_LARGE03_TPG:
    SW 4,   129,    32,    0

_LARGE04:
    SD _LARGE04_TPG - _street_anims
    SW 41, 30, 18, 16
    SD _MEDIUM_p - _street_anims
_LARGE04_TPG:
    SW 4,   177,     1,    0

_LARGE05:
    SD _LARGE05_TPG - _street_anims
    SW 34, 30, 13, 16
    SD _MEDIUM_p - _street_anims
_LARGE05_TPG:
    SW 4,    89,   189,    0

_LARGE06:
    SD _LARGE06_TPG - _street_anims
    SW 26, 29, 9, 16
    SD _MEDIUM_p - _street_anims
_LARGE06_TPG:
    SW 2,   225,   170,    0

_LARGE07:
    SD _LARGE07_TPG - _street_anims
    SW 38, 29, 16, 16
    SD _MEDIUM_p - _street_anims
_LARGE07_TPG:
    SW 4,    41,   158,    0

_LARGE08:
    SD _LARGE08_TPG - _street_anims
    SW 45, 29, 22, 16
    SD _MEDIUM_p - _street_anims
_LARGE08_TPG:
    SW 0,   181,   188,    0

_LARGE09:
    SD _LARGE09_TPG - _street_anims
    SW 42, 29, 22, 16
    SD _MEDIUM_p - _street_anims
_LARGE09_TPG:
    SW 4,   133,     1,    0

_LARGE10:
    SD _LARGE10_TPG - _street_anims
    SW 40, 29, 23, 16
    SD _MEDIUM_p - _street_anims
_LARGE10_TPG:
    SW 4,   177,    31,    0

_LARGE11:
    SD _LARGE11_TPG - _street_anims
    SW 38, 30, 25, 17
    SD _MEDIUM_p - _street_anims
_LARGE11_TPG:
    SW 4,     1,   187,    0

_LARGE12:
    SD _LARGE12_TPG - _street_anims
    SW 30, 30, 22, 17
    SD _MEDIUM_p - _street_anims
_LARGE12_TPG:
    SW 4,   221,     1,    0

_XPLODE01:
    SD _XPLODE01_TPG - _street_anims
    SW 7, 10, 3, 9
    SD _SMALL_p - _street_anims
_XPLODE01_TPG:
    SW 1,   245,   193,     0

_XPLODE02:
    SD _XPLODE02_TPG - _street_anims
    SW 9, 9, 4, 10
    SD _SMALL_p - _street_anims
_XPLODE02_TPG:
    SW 0,   229,   222,    0

_XPLODE03:
    SD _XPLODE03_TPG - _street_anims
    SW 14, 10, 6, 12
    SD _SMALL_p - _street_anims
_XPLODE03_TPG:
    SW 3,   165,   179,    0

_XPLODE04:
    SD _XPLODE04_TPG - _street_anims
    SW 20, 11, 9, 12
    SD _SMALL_p - _street_anims
_XPLODE04_TPG:
    SW 2,    89,   243,    0

_XPLODE05:
    SD _XPLODE05_TPG - _street_anims
    SW 26, 10, 11, 9
    SD _SMALL_p - _street_anims
_XPLODE05_TPG:
    SW 2,   225,   160,    0

_XPLODE06:
    SD _XPLODE06_TPG - _street_anims
    SW 31, 9, 14, 7
    SD _SMALL_p - _street_anims
_XPLODE06_TPG:
    SW 1,   217,   244,    0

_XPLODE07:
    SD _XPLODE07_TPG - _street_anims
    SW 35, 8, 15, 5
    SD _SMALL_p - _street_anims
_XPLODE07_TPG:
    SW 1,   125,   246,    0

_XPLODE08:
    SD _XPLODE08_TPG - _street_anims
    SW 38, 8, 16, 5
    SD _SMALL_p - _street_anims
_XPLODE08_TPG:
    SW 1,    85,   246,    0

_XPLODE09:
    SD _XPLODE09_TPG - _street_anims
    SW 40, 8, 17, 5
    SD _SMALL_p - _street_anims
_XPLODE09_TPG:
    SW 1,    45,   246,    0

_XPLODE10:
    SD _XPLODE10_TPG - _street_anims
    SW 42, 7, 18, 4
    SD _SMALL_p - _street_anims
_XPLODE10_TPG:
    SW 0,   181,   247,    0

_XPLODE11:
    SD _XPLODE11_TPG - _street_anims
    SW 43, 3, 18, 1
    SD _SMALL_p - _street_anims
_XPLODE11_TPG:
    SW 1,     1,   246,    0

_XPLODE12:
    SD _XPLODE12_TPG - _street_anims
    SW 45, 3, 19, 1
    SD _SMALL_p - _street_anims
_XPLODE12_TPG:
    SW 0,   105,   251,    0

    ALIGN 4
    PUBLIC _a_small_rock
_a_small_rock:
    SD _SMALL01 - _street_anims
    SD _SMALL02 - _street_anims
    SD _SMALL03 - _street_anims
    SD _SMALL04 - _street_anims
    SD _SMALL05 - _street_anims
    SD _SMALL06 - _street_anims
_a_small_rock2:
    SD _SMALL07 - _street_anims
    SD _SMALL08 - _street_anims
    SD _SMALL09 - _street_anims
    SD _SMALL10 - _street_anims
    SD _SMALL11 - _street_anims
    SD _SMALL12 - _street_anims
    SD ani_jump,_a_small_rock - _street_anims

    PUBLIC _a_med_rock
_a_med_rock:
    SD _MEDIUM01 - _street_anims
    SD _MEDIUM02 - _street_anims
    SD _MEDIUM03 - _street_anims
    SD _MEDIUM04 - _street_anims
    SD _MEDIUM05 - _street_anims
    SD _MEDIUM06 - _street_anims
    SD _MEDIUM07 - _street_anims
    SD _MEDIUM08 - _street_anims
    SD _MEDIUM09 - _street_anims
    SD _MEDIUM10 - _street_anims
    SD _MEDIUM11 - _street_anims
    SD _MEDIUM12 - _street_anims
    SD ani_jump,_a_med_rock - _street_anims

    PUBLIC _a_large_rock
_a_large_rock:
    SD _LARGE01 - _street_anims
    SD _LARGE02 - _street_anims
    SD _LARGE03 - _street_anims
    SD _LARGE04 - _street_anims
    SD _LARGE05 - _street_anims
    SD _LARGE06 - _street_anims
    SD _LARGE07 - _street_anims
    SD _LARGE08 - _street_anims
    SD _LARGE09 - _street_anims
    SD _LARGE10 - _street_anims
    SD _LARGE11 - _street_anims
    SD _LARGE12 - _street_anims
    SD ani_jump,_a_large_rock - _street_anims

    PUBLIC _a_crumple
_a_crumple:
    SD _XPLODE01 - _street_anims
    SD _XPLODE02 - _street_anims
    SD _XPLODE03 - _street_anims
    SD _XPLODE04 - _street_anims
    SD _XPLODE05 - _street_anims
    SD _XPLODE06 - _street_anims
    SD _XPLODE07 - _street_anims
    SD _XPLODE08 - _street_anims
    SD _XPLODE09 - _street_anims
    SD _XPLODE10 - _street_anims
    SD _XPLODE11 - _street_anims
    SD _XPLODE12 - _street_anims
    SD 0

    include BKGDSBST.FLR

    ALIGN 4
_PAL:
    include BKGDSBST.PAL

    ALIGN 4
_IMG:
    include BKGDSBST.IMG

END_BKGD
