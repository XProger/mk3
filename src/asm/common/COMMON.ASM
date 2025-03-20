    include overlay.i

BEGIN_CHAR
    DD 3

    DD CONTROLP - base_anims
    DW 640, 0, 256, 256

    DD FONT - base_anims
    DW 640+128, 170, 256, 60
    
    DD LOADING - base_anims
    DW 640+128+128, 170, 256, 70

_IMG:
    include CONTROLP.IMG
    include FONT.IMG
    include LOADING.IMG

END_CHAR