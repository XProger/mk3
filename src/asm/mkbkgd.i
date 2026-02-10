NULL_IRQSKYE    equ 444
END_LIST        equ 0
SKIP_BAKMOD     equ 1
FORCE_EXIT      equ -1
CENTER_X        equ -2

calla_return    equ 0
calla_bell      equ 1
calla_bridge    equ 2
calla_city      equ 3
calla_bank      equ 4
calla_grave     equ 5
calla_pit       equ 6
calla_mk3       equ 7
calla_subway    equ 8
calla_street    equ 9
calla_skdie     equ 10
calla_tower     equ 11
calla_soul      equ 12
calla_temple    equ 13

scroll_no       equ (0  shl 8)
scroll_bell     equ (1  shl 8)
scroll_bridge   equ (2  shl 8)
scroll_city     equ (3  shl 8)
scroll_bank     equ (4  shl 8)
scroll_grave    equ (5  shl 8)
scroll_pit      equ (6  shl 8)
scroll_portal   equ (7  shl 8)
scroll_subway   equ (8  shl 8)
scroll_street   equ (9  shl 8)
scroll_tower    equ (10 shl 8)
scroll_soul     equ (11 shl 8)
scroll_temple   equ (12 shl 8)

worldtlx        equ 0
worldtlx1       equ 1
worldtlx2       equ 2
worldtlx3       equ 3
worldtlx4       equ 4
worldtlx5       equ 5
worldtlx6       equ 6
worldtlx7       equ 7
worldtlx8       equ 8

scrollx         equ 0
scrollx1        equ 1
scrollx2        equ 2
scrollx3        equ 3
scrollx4        equ 4
scrollx5        equ 5
scrollx6        equ 6
scrollx7        equ 7
scrollx8        equ 8

dlists_bogus                equ (0  shl 16)
dlists_buyin                equ (1  shl 16)
dlists_bell                 equ (2  shl 16)
dlists_bridge               equ (3  shl 16)
dlists_roof                 equ (4  shl 16)
dlists_roof2                equ (5  shl 16)
dlists_bank                 equ (6  shl 16)
dlists_bank_to_roof         equ (7  shl 16)
dlists_grave                equ (8  shl 16)
dlists_pit                  equ (9  shl 16)
dlists_portal               equ (10 shl 16)
dlists_psel                 equ (11 shl 16)
dlists_ladder               equ (12 shl 16)
dlists_subway               equ (13 shl 16)
dlists_street               equ (14 shl 16)
dlists_subway_to_street     equ (15 shl 16)
dlists_tower                equ (16 shl 16)
dlists_soul                 equ (17 shl 16)
dlists_soul_to_tower        equ (18 shl 16)
dlists_temple               equ (19 shl 16)

; both are hardcoded on C side TODO remove from data
bakmods                     equ 0
skew_7                      equ 0
