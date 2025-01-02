
;******************************************************************************
;
; By: David Schwartz
;
; Date: August 1994
;
; (C) Williams Entertainment
;
; Mortal Kombat III Select Screen Stances & Victories Animation Tables
;******************************************************************************/

    include mkchar.i

    PUBLIC _kano_panitab1
    PUBLIC _sonya_panitab1
    PUBLIC _jax_panitab1
    PUBLIC _ind_panitab1
    PUBLIC _sz_panitab1
    PUBLIC _swat_panitab1
    PUBLIC _lia_panitab1
    PUBLIC _robo1_panitab1
    PUBLIC _robo2_panitab1
    PUBLIC _lao_panitab1
    PUBLIC _tusk_panitab1
    PUBLIC _sg_panitab1
    PUBLIC _st_panitab1
    PUBLIC _lk_panitab1

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'

    PUBLIC _MKSELVIC_START
    PUBLIC _MKSELVIC_END
_MKSELVIC_START:
_START:

    ALIGN 4
    PUBLIC _character_sel_anitabs
_character_sel_anitabs:
    DD _kano_panitab1   - _character_sel_anitabs
    DD _sonya_panitab1  - _character_sel_anitabs
    DD _jax_panitab1    - _character_sel_anitabs
    DD _ind_panitab1    - _character_sel_anitabs
    DD _sz_panitab1     - _character_sel_anitabs
    DD _swat_panitab1   - _character_sel_anitabs
    DD _lia_panitab1    - _character_sel_anitabs
    DD _robo1_panitab1  - _character_sel_anitabs
    DD _robo2_panitab1  - _character_sel_anitabs
    DD _lao_panitab1    - _character_sel_anitabs
    DD _tusk_panitab1   - _character_sel_anitabs
    DD _sg_panitab1     - _character_sel_anitabs
    DD _st_panitab1     - _character_sel_anitabs
    DD _lk_panitab1     - _character_sel_anitabs
    DD _robo1_panitab1  - _character_sel_anitabs
    DD _robo1_panitab1  - _character_sel_anitabs

    include chars\sonya\pselect\mksonyap.psx
    include chars\kano\pselect\mkkanop.psx
    include chars\jax\pselect\mkjaxp.psx
    include chars\lia\pselect\mkliap.psx
    include chars\lkang\pselect\mklkp.psx
    include chars\shang\pselect\mkstp.psx
    include chars\indian\pselect\mkindp.psx
    include chars\femgoro\pselect\mksgp.psx
    include chars\robo1\pselect\mkrobo1p.psx
    include chars\robo2\pselect\mkrobo2p.psx
    include chars\lao\pselect\mklaop.psx
    include chars\subzero\pselect\mkszp.psx
    include chars\swat\pselect\mkswatp.psx
    include chars\tusk\pselect\mktuskp.psx

_IMG:
    include img\mkselvic.img

_PAL:
    include pal\mkselvic.pal


_END:

    ALIGN 4
; OVL_HEADER
    DD _IMG - _START
    DD _PAL - _START
    DD _END - _START

_MKSELVIC_END:

    _DATA ENDS
    end

