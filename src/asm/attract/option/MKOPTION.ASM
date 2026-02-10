    include overlay.i

BEGIN_BKGD

    ALIGN 4
options_MOD:
    SW 320,   240
    SW 1, options_BLK - options_MOD, options_HDR - options_MOD, options_CLT - options_MOD

options_BLK:
    SW 0,  12,  64,     00000h,     0

    ALIGN 4
options_HDR:
    SD img_options - $
    SW 0, 0, 320, 180

options_CLT:
    SD pal_options - $

    PUBLIC _options_module
_options_module:
    SW 0                    ; autoerase color
    SW 0                    ; initial world y
    SW 0                    ; ground y
    SW 0                    ; initial worldx
    SW 0                    ; scroll left limit
    SW 0                    ; scroll right limit
    SD calla_return + scroll_no + dlists_bogus
    SD options_MOD - $
    SW 0,0
    SD FORCE_EXIT
    SD END_LIST


    ALIGN 4
optcoin_MOD:
    SW 416,   444
    SW 18, optcoin_BLK - optcoin_MOD, optcoin_HDR - optcoin_MOD, optcoin_CLT - optcoin_MOD

optcoin_BLK:
    SW   8,     8,    64, 00000h,     0
    SW   8,   117,    64, 00000h,     0
    SW   8,   226,    64, 00000h,     0
    SW   8,   335,    64, 00000h,     0
    SW 110,     8,    64, 00000h,     0
    SW 110,   117,    64, 00000h,     0
    SW 110,   226,    64, 00000h,     0
    SW 110,   335,    64, 00000h,     0
    SW 212,     8,    64, 00000h,     0
    SW 212,   117,    64, 00000h,     0
    SW 212,   226,    64, 00000h,     0
    SW 212,   335,    64, 00000h,     0
    SW 314,     8,    64, 00000h,     0
    SW 314,   117,    64, 00000h,     0
    SW 314,   226,    64, 00000h,     0
    SW 314,   335,    64, 00000h,     0
    SW  79,   143,    69, 00100h,     1
    SW  77,   141,    70, 00200h,     2

    ALIGN 4
optcoin_HDR:
    SD img_crump - $
    SW 0,   0,   102,   109
    SD img_shadow - $
    SW 0,   0,   293,    50
    SD img_logo - $
    SW 0,   0,   293,    48

    ALIGN 4
optcoin_CLT:
    SD pal_crump - $
    SD pal_shadow - $
    SD pal_logo - $
    
    PUBLIC _optcoin_module
_optcoin_module:
    SW NULL_IRQSKYE         ; autoerase color
    SW 0                    ; initial world y
    SW 0                    ; ground y
    SW 0                    ; initial worldx
    SW 0                    ; scroll left limit
    SW 0                    ; scroll right limit
    SD calla_return + scroll_no + dlists_buyin
    SD optcoin_MOD - $
    SW 0ffbeh,0ff98h
    SD FORCE_EXIT
    SD END_LIST

    include MKOPTION.ANI

PAL
    include options.pal
    include crump.pal
    include shadow.pal
    include logo.pal
    
    include frame01.pal
    include frame02.pal
    include frame03.pal
    include frame04.pal
    include frame05.pal
    include frame06.pal
    include frame07.pal
    include frame08.pal
    include frame09.pal
    include frame10.pal
    include frame11.pal
    include frame12.pal
    include frame13.pal
    include frame14.pal
    include frame15.pal
    include frame16.pal

    include quest1.pal
    include quest2.pal
    include quest4.pal
    
    include pole01.pal
    include pole02.pal
    include pole03.pal
    include pole04.pal
    include pole05.pal
    include pole06.pal
    include pole07.pal
    include pole08.pal
    include pole09.pal
    include pole10.pal
    include pole11.pal
    include pole12.pal
    include pole13.pal
    include pole14.pal
    include pole15.pal
    include pole16.pal
    include pole17.pal
    include pole18.pal
    include pole19.pal
    include pole20.pal
    include pole21.pal
    include pole22.pal
    include pole23.pal
    include pole24.pal

IMG
    include options.img
    include crump.img
    include shadow.img
    include logo.img
    
    include frame01.img
    include frame02.img
    include frame03.img
    include frame04.img
    include frame05.img
    include frame06.img
    include frame07.img
    include frame08.img
    include frame09.img
    include frame10.img
    include frame11.img
    include frame12.img
    include frame13.img
    include frame14.img
    include frame15.img
    include frame16.img

    include quest1.img
    include quest2.img
    include quest4.img
    
    include pole01.img
    include pole02.img
    include pole03.img
    include pole04.img
    include pole05.img
    include pole06.img
    include pole07.img
    include pole08.img
    include pole09.img
    include pole10.img
    include pole11.img
    include pole12.img
    include pole13.img
    include pole14.img
    include pole15.img
    include pole16.img
    include pole17.img
    include pole18.img
    include pole19.img
    include pole20.img
    include pole21.img
    include pole22.img
    include pole23.img
    include pole24.img

END_BKGD
