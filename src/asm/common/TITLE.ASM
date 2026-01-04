    include overlay.i

BEGIN_CHAR

ANI
    SD 3

    SD CONTROLP - base_anims
    SW 640, 0, 256, 256

    SD FONT - base_anims
    SW 640+128, 170, 256, 60
    
    SD LOADING - base_anims
    SW 640+128+128, 170, 256, 70

PAL

IMG
    include CONTROLP.IMG
    include FONT.IMG
    include LOADING.IMG

END_CHAR