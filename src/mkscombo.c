#include "system.h"
#include "mkbkgd.h"
#include "mkobj.h"
#include "mkos.h"
#include "mkgame.h"
#include "mkutil.h"
#include "mkjoy.h"
#include "mkfatal.h"
#include "mkfriend.h"
#include "mkanimal.h"
#include "moves.h"
#include "mkcombo.h"

const uint16 scom_robo_zap1[] = {
    0x20,        // time to do entire switch combo
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    0
};

const uint16 scom_robo_zap2[] = {
    0x16,
    SW_LEFT,
    SW_DOWN,
    SW_RIGHT,
    0,
    0,
    0,
    SW_RIGHT,
    SW_DOWN,
    SW_LEFT,
    0,
    0,
    0,
    0
};

const uint16 scom_robo_net[] = {
    0x20,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    0,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0,
    0
};

const uint16 scom_bomb_mid[] = {
    0x18,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    0,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0,
    0
};

const uint16 scom_robo_tele[] = {
    0x18,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    0
};

const uint16 scom_robo2_tele[] = {
    0x18,
    SW_DOWN,
    SW_RIGHT,
    0,
    0,
    0,
    0,
    SW_DOWN,
    SW_LEFT,
    0,
    0,
    0,
    0
};

const uint16 scom_robo_air_grab[] = {
    0x18,
    SW_RIGHT,
    SW_DOWN,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_DOWN,
    0,
    0,
    0,
    0
};

const uint16 scom_fly[] = {
    0x28,
    SW_RIGHT,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    SW_LEFT,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0
};

const uint16 scom_lia_anglez[] = {
    0x12,
    SW_RIGHT,
    SW_DOWN,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_DOWN,
    0,
    0,
    0,
    0
};

const uint16 scom_dash[] = {
    0x10,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    0
};

const uint16 scom_jax_zap2[] = {
    0x2a,
    SW_LEFT,
    SW_LEFT,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    SW_RIGHT,
    SW_RIGHT,
    SW_LEFT,
    SW_LEFT,
    0,
    0
};

const uint16 scom_jax_zap1[] = {
    0x10,
    SW_RIGHT,
    SW_LEFT,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_RIGHT,
    0,
    0,
    0,
    0
};

const uint16 scom_bike[] = {
    0x20,
    SW_DOWN,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    SW_DOWN,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0
};

const uint16 scom_ind_charge[] = {
    0x18,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    0
};

const uint16 scom_sonya_zap[] = {
    0x18,
    SW_RIGHT,
    SW_DOWN,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_DOWN,
    0,
    0,
    0,
    0
};

const uint16 scom_sky_zap_on[] = {
    0x20,
    SW_RIGHT,
    SW_DOWN,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_DOWN,
    0,
    0,
    0,
    0
};

const uint16 scom_sky_zap_behind[] = {
    0x30,
    SW_RIGHT,
    SW_LEFT,
    SW_DOWN,
    0,
    0,
    0,
    SW_LEFT,
    SW_RIGHT,
    SW_DOWN,
    0,
    0,
    0
};

const uint16 scom_sky_zap_front[] = {
    0x30,
    SW_LEFT,
    SW_RIGHT,
    SW_DOWN,
    0,
    0,
    0,
    SW_RIGHT,
    SW_LEFT,
    SW_DOWN,
    0,
    0,
    0
};

const uint16 scom_sw_zap[] = {
    0x24,
    SW_RIGHT,
    SW_RIGHT,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_LEFT,
    0,
    0,
    0,
    0
};

const uint16 scom_lao_teleport[] = {
    0x10,
    SW_UP,
    SW_DOWN,
    0,
    0,
    0,
    0,
    SW_UP,
    SW_DOWN,
    0,
    0,
    0,
    0
};

const uint16 scom_lao_angle_kick[] = {
    0x20,
    SW_DOWN,
    SW_UP,
    0,
    0,
    0,
    0,
    SW_DOWN,
    SW_UP,
    0,
    0,
    0,
    0
};

const uint16 scom_lao_zap[] = {
    0x18,
    SW_RIGHT,
    SW_LEFT,
    0,
    0,
    0,
    0,
    SW_LEFT,
    SW_RIGHT,
    0,
    0,
    0,
    0
};


// Secret Move tables
const SMOVE sm_home_codes[] = {
    {
        P1B5,           // player 1 requirements
        P2B5,           // player 2 requirements
        0,
        0,              // yes/no routine
        hc_free_play,   // address of secret move
        0x50,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        SW_RIGHT,
        SW_RIGHT,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        0,
        0               // not last
    },
    {
        P1B2,
        P2B2,
        0,
        0,
        hc_smoke,
        0x60,
        SW_UP,
        SW_LEFT,
        SW_DOWN,
        SW_RIGHT,
        SW_UP,
        SW_LEFT,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B2,
        P2B2,
        0,
        0,
        hc_cheat1,
        0x60,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        SW_BLOCK,
        SW_BLOCK,
        SW_HI_KICK,
        SW_LO_KICK,
        SW_LO_PUNCH,
        SW_HI_PUNCH,
        0,
        0,
        0
    },
    {
        P1B5,
        P2B5,
        0,
        0,
        hc_cheat,
        0x58,
        SW_RUN,
        SW_BLOCK,
        SW_LO_PUNCH,
        SW_HI_PUNCH,
        SW_LO_KICK,
        SW_HI_KICK,
        SW_LO_PUNCH,
        SW_HI_PUNCH,
        SW_LO_KICK,
        SW_HI_KICK,
        0,
        0,
        1
    }
};

const SMOVE sm_all_ro[] = {
    {
        P1B5,
        P2B5,
        X_MERCY,
        q_mercy_req,
        do_mercy,
        0x28,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        0,
        1
    }
};


// Smoke
const SMOVE sm_smoke_lkc[] = {
    {
        P1B4,
        P2B4,
        X_AIRBORN,
        q_smoke_tele,
        do_robo_tele,
        0x18,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x20,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_smoke_uc[] = {
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_FATAL,
        q_eatit_fatal,
        do_fatality_2,
        0x30,
        SW_UP,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        SW_UP,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        1
    }
};

const SMOVE sm_smoke_dc[] = {
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_FATAL,
        q_earth_fatal,
        do_fatality_1,
        0x30,
        SW_DOWN,
        SW_RIGHT,
        SW_UP,
        SW_UP,
        0,
        0,
        SW_DOWN,
        SW_LEFT,
        SW_UP,
        SW_UP,
        0,
        0,
        1
    }
};

const SMOVE sm_smoke_hkc[] = {
    {
        P1B3,
        P2B3,
        X_FRIEND,
        q_smoke_friend,
        do_friendship,
        0x2a,
        SW_HI_KICK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        SW_HI_KICK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0
    },
    {
        P1B3,
        P2B3,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        1
    }
};

const SMOVE sm_smoke_bc[] = {
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_smoke_animal,
        do_animality,
        0x28,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_smoke_lpc[] = {
    {
        P1B1,
        P2B1,
        X_GROUND,
        q_spear_ok,
        do_smoke_spear,
        0x14,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_smoke_rc[] = {
    {
        P1B5 | P1B2,
        P2B5 | P2B2,
        X_GROUND,
        0,
        do_inviso,
        0x28,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        0,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        0,
        1
    }
};


// Kano ================================
const SMOVE sm_kano_hpc[] = {
    {
        P1B0 | P1B4,
        P2B0 | P2B4,
        X_GROUND,
        0,
        do_kano_swipe,
        0x18,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B0 | P1B4,
        P2B0 | P2B4,
        X_GROUND,
        0,
        do_kano_zap,
        0x18,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_kano_lpo[] = {
    {
        P1B1,
        P2B1,
        X_FATAL,
        q_skel_fatal,
        do_fatality_2,
        0x30,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        1
    }
};

const SMOVE sm_kano_lkc[] = {
    {
        P1B4,
        P2B4,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_DOWN,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0
    },
    {
        P1B2 | P1B4,
        P2B2 | P2B4,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_LEFT,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        SW_RIGHT,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_kano_hpo[] = {
    {
        P1B0,
        P2B0,
        X_ANIMAL,
        q_kano_animal,
        do_animality,
        0x28,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        0,
        0,
        0,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_kano_hkc[] = {
    {
        P1B3,
        P2B3,
        X_FATAL,
        q_half_screen_fatal,
        do_fatality_1,
        0x28,
        SW_HI_KICK,
        SW_BLOCK,
        SW_BLOCK,
        SW_LO_PUNCH,
        0,
        0,
        SW_HI_KICK,
        SW_BLOCK,
        SW_BLOCK,
        SW_LO_PUNCH,
        0,
        0,
        0
    },
    {
        P1B3,
        P2B3,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x28,
        SW_HI_KICK,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        SW_HI_KICK,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        1
    }
};

const SMOVE sm_kano_lpc[] = {
    {
        P1B1 | P1B4,
        P2B1 | P2B4,
        X_GROUND,
        0,
        do_shake,
        0x18,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        1
    }
};


// Sektor ================================
const SMOVE sm_robo2_uc[] = {
    {
        P1B5,
        P2B5,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x2a,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_robo1_dc[] = {
    {
        P1B5,
        P2B5,
        X_FRIEND,
        q_dinger_friend,
        do_friendship,
        0x2a,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0
    },
    {
        P1B5,
        P2B5,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x20,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_robo1_uc[] = {
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_UP,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_UP,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        1
    }
};

const SMOVE sm_robo_hkc[] = {
    {
        P1B3,
        P2B3,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        1
    }
};

const SMOVE sm_robo_bc[] = {
    {
        P1B2,
        P2B2,
        X_FATAL,
        q_robo_flame_fatal,
        do_fatality_2,
        0x28,
        SW_LEFT,
        SW_RIGHT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_RIGHT,
        SW_LEFT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0
    },
    {
        P1B2,
        P2B2,
        X_FATAL,
        q_robo_crush_fatal,
        do_fatality_1,
        0x28,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        SW_LO_PUNCH,
        0,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        SW_LO_PUNCH,
        0,
        0,
        1
    }
};


// Cyrax ================================
const SMOVE sm_robo2_hpc[] = {
    {
        P1B0 | P1B2,
        P2B0 | P2B2,
        X_FATAL,
        q_fatality_req,
        do_fatality_2,
        0x28,
        SW_DOWN,
        SW_UP,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        SW_DOWN,
        SW_UP,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LEFT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_RIGHT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_robo2_dc[] = {
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_DOWN,
        SW_DOWN,
        SW_UP,
        SW_UP,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_UP,
        SW_UP,
        0,
        0,
        1
    }
};

const SMOVE sm_robo2_rc[] = {
    {
        P1B5,
        P2B5,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x12,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        0,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        0,
        0
    },
    {
        P1B5 | P1B2,
        P2B5 | P2B2,
        X_FATAL,
        q_close_fatal,
        do_fatality_1,
        0x28,
        SW_UP,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        SW_UP,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        1
    }
};


// Lia ================================
const SMOVE sm_lia_uc[] = {
    {
        P1B2,
        P2B2,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x2a,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0
    },
    {
        P1B2,
        P2B2,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lia_hpc[] = {
    {
        P1B0,
        P2B0,
        X_GROUND,
        q_lia_scream,
        do_lia_scream,
        0x20,
        SW_RIGHT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_ANIMAL,
        q_animal_req,
        do_animality,
        0x2a,
        SW_UP,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_UP,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lia_bc[] = {
    {
        P1B2,
        P2B2,
        X_FATAL,
        q_lia_hair_fatal,
        do_fatality_2,
        0x30,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        0,
        0
    },
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_FATAL,
        q_scream_fatal,
        do_fatality_1,
        0x30,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        1
    }
};

const SMOVE sm_lia_lpc[] = {
    {
        P1B1,
        P2B1,
        X_GROUND,
        0,
        do_lia_forward,
        0x18,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B1,
        P2B1,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x20,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};


// Sub-Zero ================================
const SMOVE sm_sz_rc[] = {
    {
        P1B5,
        P2B5,
        X_FATAL,
        q_half_screen_fatal,
        do_fatality_1,
        0x28,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0
    },
    {
        P1B5,
        P2B5,
        X_FATAL,
        q_close_fatal,
        do_fatality_2,
        0x28,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_BLOCK,
        0,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_BLOCK,
        0,
        1
    }
};

const SMOVE sm_sz_uc[] = {
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_UP,
        SW_UP,
        SW_RIGHT,
        0,
        0,
        0,
        SW_UP,
        SW_UP,
        SW_LEFT,
        0,
        0,
        0,
        0
    },
    {
        P1B5,
        P2B5,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x2a,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_sz_lpc[] = {
    {
        P1B1,
        P2B1,
        X_AIRBORN,
        q_sz_decoy,
        do_sz_decoy,
        0x14,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B1,
        P2B1,
        X_GROUND,
        q_sz_forward_zap,
        do_sz_forward_zap,
        0x14,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_sz_hkc[] = {
    {
        P1B3,
        P2B3,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        0
    },
    {
        P1B3,
        P2B3,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};


// Indian ================================
const SMOVE sm_ind_lpc[] = {
    {
        P1B1,
        P2B1,
        X_GROUND,
        0,
        do_ind_zap,
        0x18,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B1,
        P2B1,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LEFT,
        SW_RIGHT,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        SW_RIGHT,
        SW_LEFT,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        1
    }
};

const SMOVE sm_ind_bc[] = {
    {
        P1B2,
        P2B2,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x18,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        0
    },
    {
        P1B2,
        P2B2,
        X_FATAL,
        q_close_fatal,
        do_fatality_1,
        0x2a,
        SW_RIGHT,
        SW_LEFT,
        SW_UP,
        SW_UP,
        0,
        0,
        SW_LEFT,
        SW_RIGHT,
        SW_UP,
        SW_UP,
        0,
        0,
        1
    }
};

const SMOVE sm_ind_dc[] = {
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_DOWN,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0
    },
    {
        P1B5,
        P2B5,
        X_FRIEND,
        q_ind_friend,
        do_friendship,
        0x2a,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_HI_PUNCH,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_HI_PUNCH,
        0,
        0,
        1
    }
};

const SMOVE sm_ind_hpo[] = {
    {
        P1B0,
        P2B0,
        X_FATAL,
        q_ind_axe_fatal,
        do_fatality_2,
        0x28,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_ind_hpc[] = {
    {
        P1B0,
        P2B0,
        X_GROUND,
        0,
        do_axe_up,
        0x18,       // scom_axe_up from here
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_ind_hkc[] = {
    {
        P1B3,
        P2B3,
        X_GROUND,
        0,
        do_reflect,
        0x20,
        SW_LEFT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        1
    },
};


// Sonya ================================
const SMOVE sm_sonya_hpc[] = {
    {
        P1B0,
        P2B0,
        X_GROUND,
        0,
        do_square_wave,
        0x18,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_FATAL,
        q_pit_fatal,
        do_pit_fatality,
        0x22,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_sonya_dc[] = {
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_FATAL,
        q_bubble_fatal,
        do_fatality_2,
        0x30,
        SW_DOWN,
        SW_LEFT,
        SW_UP,
        SW_UP,
        0,
        0,
        SW_DOWN,
        SW_RIGHT,
        SW_UP,
        SW_UP,
        0,
        0,
        1
    },
};

const SMOVE sm_sonya_rc[] = {
    {
        P1B5,
        P2B5,
        X_FRIEND,
        q_sonya_friend,
        do_friendship,
        0x2a,
        SW_DOWN,
        SW_LEFT,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        SW_DOWN,
        SW_RIGHT,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        0
    },
    {
        P1B5,
        P2B5,
        X_FATAL,
        q_fatality_req,
        do_fatality_1,
        0x28,
        SW_DOWN,
        SW_DOWN,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        1
    }
};

const SMOVE sm_sonya_lpo[] = {
    {
        P1B1,
        P2B1,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        1
    }
};

const SMOVE sm_sonya_lkc[] = {
    {
        P1B4,
        P2B4,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};


// Jax ================================
const SMOVE sm_jax_lpc[] = {
    {
        P1B1 | P1B4,
        P2B1 | P1B4,
        X_GROUND,
        0,
        do_noogy,
        0x18,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B1,
        P2B1,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_DOWN,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        SW_DOWN,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_jax_lkc[] = {
    {
        P1B4,
        P2B4,
        X_FATAL,
        q_grow_fatal,
        do_fatality_2,
        0x30,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x2a,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        1
    }
};

const SMOVE sm_jax_bo[] = {
    {
        P1B2,
        P2B2,
        X_FATAL,
        q_close_fatal,
        do_fatality_1,
        0x28,
        SW_UP,
        SW_RIGHT,
        SW_DOWN,
        SW_UP,
        0,
        0,
        SW_UP,
        SW_LEFT,
        SW_DOWN,
        SW_UP,
        0,
        0,
        1
    }
};

const SMOVE sm_jax_lpo[] = {
    {
        P1B1,
        P2B1,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        1
    }
};


// Swat ================================
const SMOVE sm_sw_bc[] = {
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_FATAL,
        q_close_fatal,
        do_fatality_2,
        0x30,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0
    },
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_swat_animal,
        do_animality,
        0x28,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        1
    }
};

const SMOVE sm_sw_lkc[] = {
    {
        P1B4,
        P2B4,
        X_FATAL,
        q_taser_fatal,
        do_fatality_1,
        0x1f,
        SW_RIGHT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x30,
        SW_LO_KICK,
        SW_RUN,
        SW_LO_PUNCH,
        SW_RUN,
        0,
        0,
        SW_LO_KICK,
        SW_RUN,
        SW_LO_PUNCH,
        SW_RUN,
        0,
        0,
        1
    }
};

const SMOVE sm_swat_hkc[] = {
    {
        P1B2 | P1B3,
        P2B2 | P2B3,
        X_GROUND,
        0,
        do_swat_zoom,
        0x1f,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B3 | P1B2,
        P2B3 | P2B2,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_UP,
        SW_UP,
        SW_RIGHT,
        0,
        0,
        0,
        SW_UP,
        SW_UP,
        SW_LEFT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_swat_lpc[] = {
    {
        P1B1,
        P2B1,
        X_GROUND,
        0,
        do_swat_bomb_lo,
        0x10,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B1,
        P2B1,
        X_GROUND,
        0,
        do_stick_sweep,
        0x10,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B1,
        P2B1,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x28,
        SW_LO_PUNCH,
        SW_RUN,
        SW_RUN,
        SW_LO_PUNCH,
        0,
        0,
        SW_LO_PUNCH,
        SW_RUN,
        SW_RUN,
        SW_LO_PUNCH,
        0,
        0,
        1
    }
};

const SMOVE sm_swat_hpc[] = {
    {
        P1B0,
        P2B0,
        X_GROUND,
        0,
        do_swat_bomb_hi,
        0x10,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LEFT,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        SW_RIGHT,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        1
    }
};


// She Goro ================================
const SMOVE sm_sg_bc[] = {
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        1
    }
};

const SMOVE sm_sg_hko[] = {
    {
        P1B3,
        P2B3,
        X_FATAL,
        q_sherip_fatal,
        do_fatality_2,
        0x28,
        SW_RIGHT,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_sg_lpc[] = {
    {
        P1B1,
        P2B1,
        X_FATAL,
        q_close_fatal,
        do_fatality_1,
        0x28,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        0
    },
    {
        P1B1,
        P2B1,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        1
    }
};

const SMOVE sm_sg_hkc[] = {
    {
        P1B3,
        P2B3,
        X_GROUND,
        0,
        do_sg_quake,
        0x1a,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        0,
        0
    },
    {
        P1B3,
        P2B3,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        1
    }
};

const SMOVE sm_sg_hpc[] = {
    {
        P1B0,
        P2B0,
        X_GROUND,
        0,
        do_sg_zap,
        0x10,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x28,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        1
    }
};

const SMOVE sm_sg_uc[] = {
    {
        P1B0 | P1B1 | P1B2 | P1B3 | P1B4,
        P2B0 | P2B1 | P2B2 | P2B3 | P2B4,
        X_GROUND,
        q_pounce_ok_now,
        do_sg_pounce,
        0x10,
        SW_UP,
        SW_DOWN,
        0,
        0,
        0,
        0,
        SW_UP,
        SW_DOWN,
        0,
        0,
        0,
        0,
        1
    }
};


// Kung Lao ================================
const SMOVE sm_lao_lkc[] = {
    {
        P1B4,
        P2B4,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x30,
        SW_LO_KICK,
        SW_RUN,
        SW_LO_PUNCH,
        SW_RUN,
        0,
        0,
        SW_LO_KICK,
        SW_RUN,
        SW_LO_PUNCH,
        SW_RUN,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        1
    }
};

const SMOVE sm_lao_bc[] = {
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_close_animal,
        do_animality,
        0x28,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        1
    }
};

const SMOVE sm_lao_hpc[] = {
    {
        P1B0,
        P2B0,
        X_FATAL,
        q_lao_hat_fatal,
        do_fatality_2,
        0x30,
        SW_DOWN,
        SW_LEFT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_DOWN,
        SW_RIGHT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lao_dc[] = {
    {
        P1B0,
        P2B0,
        X_FATAL,
        q_fatality_req,
        do_fatality_1,
        0x2a,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        1
    }
};

const SMOVE sm_lao_rc[] = {
    {
        P1B5,
        P2B5,
        X_GROUND,
        0,
        do_lao_spin,
        0x10,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        0,
        1
    }
};


// Liu Kang ================================
const SMOVE sm_lk_dc[] = {
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_FRIEND,
        q_lk_friend,
        do_friendship,
        0x20,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lk_uc[] = {
    {
        P1B2,
        P2B2,
        X_ANIMAL,
        q_lk_animal,
        do_animality,
        0x30,
        SW_UP,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        SW_UP,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lk_bc[] = {
    {
        P1B2 | P1B5,
        P2B2 | P2B5,
        X_FATAL,
        q_lk_mk_fatal,
        do_fatality_2,
        0x30,
        SW_UP,
        SW_UP,
        SW_DOWN,
        SW_UP,
        0,
        0,
        SW_UP,
        SW_UP,
        SW_DOWN,
        SW_UP,
        0,
        0,
        1
    }
};

const SMOVE sm_lk_lkc[] = {
    {
        P1B4,
        P2B4,
        X_FATAL,
        q_fatality_req,
        do_fatality_1,
        0x30,
        SW_DOWN,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_LO_KICK,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        SW_LO_KICK,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        1
    }
};

const SMOVE sm_lk_hkc[] = {
    {
        P1B3 | P1B4,
        P2B3 | P2B4,
        X_GROUND,
        0,
        do_super_kang,
        0x1e,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B3,
        P2B3,
        X_BABY,
        q_babality,
        do_baby,
        0x20,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        SW_DOWN,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lk_hpc[] = {
    {
        P1B0 | P1B4,
        P2B0 | P2B4,
        X_AIRBORN,
        0,
        lk_zap_hi,
        0x1a,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lk_lko[] = {
    {
        P1B4,
        P2B4,
        X_GROUND,
        q_bike_req,
        lk_bike_kick,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_lk_lpc[] = {
    {
        P1B1 | P1B4,
        P2B1 | P2B4,
        X_GROUND,
        0,
        lk_zap_lo,
        0x1a,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        1
    }
};


// Shang Tsung ================================
const SMOVE sm_st_hpo[] = {
    {
        P1B0,
        P2B0,
        X_ANIMAL,
        q_shang_animal,
        do_animality,
        0x22,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_lpo[] = {
    {
        P1B1,
        P2B1,
        X_FATAL,
        q_st_spike_fatal,
        do_fatality_1,
        0x30,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0
    },
    {
        P1B1 | P1B2 | P1B5,
        P2B1 | P2B2 | P2B5,
        X_FATAL,
        q_close_fatal,
        do_fatality_2,
        0x30,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        SW_BLOCK,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        0,
        0,
        1
    }
};

const SMOVE sm_st_dc[] = {
    {
        P1B2,
        P2B2,
        X_GROUND,
        q_shang_morph_lk,
        do_st_2_lk,
        0x18,
        SW_DOWN,
        SW_RIGHT,
        SW_UP,
        SW_LEFT,
        0,
        0,
        SW_DOWN,
        SW_LEFT,
        SW_UP,
        SW_RIGHT,
        0,
        0,
        0
    },
    {
        P1B2,
        P2B2,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x28,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_lko[] = {
    {
        P1B5,
        P2B5,
        X_GROUND,
        q_shang_morph_sg,
        do_st_2_sg,
        0x20,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_rc[] = {
    {
        P1B5,
        P2B5,
        X_GROUND,
        q_shang_morph_lao,
        do_st_2_lao,
        0x20,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        0,
        0,
        SW_RUN,
        SW_BLOCK,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0
    },
    {
        P1B5,
        P2B5,
        X_GROUND,
        q_shang_morph_robo1,
        do_st_2_robo1,
        0x20,
        SW_LEFT,
        SW_RIGHT,
        SW_DOWN,
        0,
        0,
        0,
        SW_RIGHT,
        SW_LEFT,
        SW_DOWN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_hkc[] = {
    {
        P1B3,
        P2B3,
        X_GROUND,
        q_shang_morph_swat,
        do_st_2_swat,
        0x20,
        SW_RIGHT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0
    },
    {
        P1B3,
        P2B3,
        X_GROUND,
        q_shang_morph_tusk,
        do_st_2_tusk,
        0x10,
        SW_HI_KICK,
        SW_BLOCK,
        SW_LO_PUNCH,
        0,
        0,
        0,
        SW_HI_KICK,
        SW_BLOCK,
        SW_LO_PUNCH,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_uc[] = {
    {
        P1B2,
        P2B2,
        X_GROUND,
        q_shang_morph_ind,
        do_st_2_ind,
        0x20,
        SW_UP,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        SW_UP,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_bc[] = {
    {
        P1B2,
        P2B2,
        X_GROUND,
        q_shang_morph_robo2,
        do_st_2_robo2,
        0x13,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        0,
        0,
        0,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        0,
        0,
        0,
        0
    },
    {
        P1B2,
        P2B2,
        X_GROUND,
        q_shang_morph_kano,
        do_st_2_kano,
        0x08,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_lpc[] = {
    {
        P1B1,
        P2B1,
        X_GROUND,
        q_shang_morph_jax,
        do_st_2_jax,
        0x1d,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0
    },
    {
        P1B1 | P1B2,
        P2B1 | P2B2,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x28,
        SW_LEFT,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        SW_RIGHT,
        SW_UP,
        SW_UP,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_st_hpc[] = {
    {
        P1B0,
        P2B0,
        X_GROUND,
        q_shang_morph_sz,
        do_st_2_sz,
        0x18,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_GROUND,
        0,
        do_st_zap1,
        0x24,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_GROUND,
        0,
        do_st_zap2,
        0x28,
        SW_RIGHT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        SW_LEFT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0
    },
    {
        P1B0,
        P2B0,
        X_GROUND,
        0,
        do_st_zap3,
        0x30,
        SW_RIGHT,
        SW_RIGHT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        SW_LEFT,
        SW_LEFT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        1
    }
};

const SMOVE sm_st_lkc[] = {
    {
        P1B4,
        P2B4,
        X_GROUND,
        q_shang_morph_lia,
        do_st_2_lia,
        0x18,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        0,
        0,
        0,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        0,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_GROUND,
        q_shang_morph_smoke,
        do_st_2_smoke,
        0x18,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_GROUND,
        0,
        do_summon,
        0x28,
        SW_LEFT,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        SW_RUN,
        0,
        0,
        1
    }
};

// Tusk ================================
const SMOVE sm_tusk_hpo[] = {
    {
        P1B0,
        P2B0,
        X_CLOSE_ANIMAL,
        q_kabal_animal,
        do_animality,
        0x28,
        SW_RIGHT,
        SW_DOWN,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        SW_LEFT,
        SW_DOWN,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        1
    }
};

const SMOVE sm_tusk_uc[] = {
    {
        P1B5,
        P2B5,
        X_FRIEND,
        q_friend,
        do_friendship,
        0x38,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        SW_RUN,
        0,
        0,
        SW_RUN,
        SW_RUN,
        SW_LO_KICK,
        SW_RUN,
        0,
        0,
        1
    }
};

const SMOVE sm_tusk_hkc[] = {
    {
        P1B3,
        P2B3,
        X_FATAL,
        q_close_fatal,
        do_fatality_2,
        0x30,
        SW_HI_KICK,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        SW_HI_KICK,
        SW_BLOCK,
        SW_BLOCK,
        SW_BLOCK,
        SW_RUN,
        0,
        0
    },
    {
        P1B3,
        P2B3,
        X_GROUND,
        q_pit_fatal,
        do_pit_fatality,
        0x18,
        SW_HI_KICK,
        SW_BLOCK,
        SW_BLOCK,
        0,
        0,
        0,
        SW_HI_KICK,
        SW_BLOCK,
        SW_BLOCK,
        0,
        0,
        0,
        1
    },
};

const SMOVE sm_tusk_lkc[] = {
    {
        P1B4,
        P2B4,
        X_GROUND,
        q_blurred_req,
        do_tusk_blur,
        0x12,
        SW_RIGHT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        SW_LEFT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        0
    },
    {
        P1B4,
        P2B4,
        X_BABY,
        q_babality,
        do_baby,
        0x28,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        SW_LO_KICK,
        SW_RUN,
        SW_RUN,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_tusk_bc[] = {
    {
        P1B2,
        P2B2,
        X_FATAL,
        q_inflate_fatal,
        do_fatality_1,
        0x30,
        SW_RIGHT,
        SW_LEFT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        SW_LEFT,
        SW_RIGHT,
        SW_DOWN,
        SW_DOWN,
        0,
        0,
        1
    }
};

const SMOVE sm_tusk_rc[] = {
    {
        P1B5,
        P2B5,
        X_GROUND,
        q_floor_blade,
        do_floor_blade,
        0x20,
        SW_LEFT,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        1
    }
};

const SMOVE sm_tusk_zap[] = {
    {
        P1B0,
        P2B0,
        X_AIRBORN,
        0,
        do_tusk_zap,
        0x18,
        SW_LEFT,
        SW_LEFT,
        0,
        0,
        0,
        0,
        SW_RIGHT,
        SW_RIGHT,
        0,
        0,
        0,
        0,
        1
    }
};


// COMBO MOVE TABLES ================================

// Tusk combos ================================
static const COMBO ct_tusk_knee4[] = {
    {
        9 | LAST_OPTION,            // time allowed
        ATK_ROUNDH,                 // attack
        C_SPEED2 | CB_HIKICK,       // speed,button = hi kick
        0x1102,                     // retract = elbow
        STK_H2 | REQ_STKAWAY,       // strike check / requirements
        0,                          // padding to align structure
        (const COMBO*)0x10
    }
};

static const COMBO ct_tusk_elbow4[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW4,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_2_STAB | REQ_STKDOWN,
        0,
        (const COMBO*)0x1a,
    }
};

static const COMBO ct_tusk_elbow3[] = {
    {
        9,
        ATK_HIKICK,
        C_SPEED2 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_tusk_knee4
    },
    {
        9,
        ATK_UPCUT,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_5 | REQ_STKDOWN,
        0,
        (const COMBO*)0x10
    },
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_1_STAB | REQ_STKDOWN,
        0,
        ct_tusk_elbow4
    }
};

const COMBO ct_tusk_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_1_STAB | REQ_HALFDAMAGE,
        0,
        ct_tusk_elbow3
    }
};

static const COMBO ct_tusk_knee3[] = {
    {
        9,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        0x1304,
        STK_H2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    },
    {
        9,
        ATK_ELBOW1,
        C_SPEED2 | CB_HIPUNCH,
        0x1304,
        STK_1_STAB | REQ_NONE,
        0,
        ct_tusk_elbow2
    },
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED2 | CB_HIKICK,
        0x1304,
        STK_H1 | REQ_NONE,
        0,
        ct_tusk_knee4
    }
};

const COMBO ct_tusk_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE2,
        C_SPEED2 | CB_LOKICK,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_tusk_knee3
    }
};


// She Goro combos ================================
static const COMBO ct_sg_knee4[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_KNEE,
        STK_H2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x12
    }
};

static const COMBO ct_sg_knee3[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE3,
        C_SPEED2 | CB_LOKICK,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_sg_knee4
    }
};

const COMBO ct_sg_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE2,
        C_SPEED3 | CB_HIKICK,
        RETRACT_KNEE,
        STK_H1 | REQ_NONE,
        0,
        ct_sg_knee3
    }
};

static const COMBO ct_sg_elbow4[] = {
    {
        9,
        ATK_KNEE1,
        C_SPEED2 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_sg_knee2
    },
    {
        9 | LAST_OPTION,
        ATK_ELBOW4,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_6 | REQ_STKTOW,
        0,
        (const COMBO*)0x1a
    }
};

static const COMBO ct_sg_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_H1 | REQ_NONE,
        0,
        ct_sg_elbow4
    }
};

const COMBO ct_sg_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_H1 | REQ_NONE,
        0,
        ct_sg_elbow3
    }
};


// Sonya combos ================================
static const COMBO ct_sonya_roundh[] = {
    {
        9,
        ATK_ROUNDH,
        C_SPEED3 | CB_HIKICK,
        RETRACT_KNEE,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x0e
    }
};

static const COMBO ct_sonya_elbow4[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW4,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x0f
    }
};

static const COMBO ct_sonya_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_sonya_elbow4
    }
};

const COMBO ct_sonya_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_sonya_elbow3
    }
};

const COMBO ct_sonya_knee2[] = {
    {
        6,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_KNEE,
        STK_0 | REQ_NONE,
        0,
        ct_sonya_roundh
    },
    {
        9 | LAST_OPTION,
        ATK_ELBOW1,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_sonya_elbow2
    }
};

#if 0 // TODO unused?
static const COMBO ct_sonya_elbow1[] = {
    {
        9 | LAST_OPTION,
        0x1007,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_sonya_elbow2
    }
};
#endif


// Indian combos ================================
static const COMBO ct_ind_roundh[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

static const COMBO ct_ind_hikick[] = {
    {
        9,
        CB_JUMP_ADDRESS,
        CB_HIPUNCH,
        RETRACT_ELBOW,
        0x0002,
        0,
        (const COMBO*)do_fast_axe_up
    },
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_NONE,
        0,
        (const COMBO*)0x20
    }
};

static const COMBO ct_ind_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED2 | CB_LOPUNCH,
        RETRACT_ELBOW,
        0x0000,
        0,
        ct_ind_hikick
    }
};

const COMBO ct_ind_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        0x0000,
        0,
        ct_ind_elbow3
    }
};

const COMBO ct_ind_knee2[] = {
    {
        9,
        ATK_ELBOW1,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_ind_elbow2
    },
    {
        6 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_ind_roundh
    }
};


// Swat combos ================================
static const COMBO ct_swat_elbow3[] = {
    {
        4 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED1 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_5 | REQ_NONE,
        0,
        (const COMBO*)0x08
    }
};

const COMBO ct_swat_elbow2[] = {
    {
        6 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_swat_elbow3
    }
};

const COMBO ct_swat_knee2[] = {
    {
        9,
        ATK_ELBOW1,
        C_SPEED1 | CB_HIPUNCH,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_swat_elbow2
    }
};

#if 0 // TODO unused?
static const COMBO ct_swat_roundh[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        0x10
    }
};

static const COMBO ct_swat_baton[] = {
    {
        9,
        ATK_ELBOW3,
        C_SPEED1 | CB_LOPUNCH,
        RETRACT_KNEE,
        STK_1 | REQ_STKAWAY,
        0,
        ct_swat_roundh
    }
};

static const COMBO ct_swat_hikick[] = {
    {
        6 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED2 | CB_LOKICK,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_swat_baton
    }
};
#endif


// Liu Kang combos ================================
static const COMBO ct_lk_knee4[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE4,
        C_SPEED3 | CB_LOKICK,
        RETRACT_KNEE,
        STK_4 | REQ_NONE,
        0,
        (const COMBO*)0x14
    }
};

static const COMBO ct_lk_knee3[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE3,
        C_SPEED3 | CB_HIKICK,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_lk_knee4
    }
};

const COMBO ct_lk_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE2,
        C_SPEED3 | CB_LOKICK,
        RETRACT_KNEE,
        STK_H1 | REQ_NONE,
        0,
        ct_lk_knee3
    }
};

static const COMBO ct_lk_knee1[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE1,
        C_SPEED3 | CB_LOKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_lk_knee2
    }
};

static const COMBO ct_lk_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED3 | CB_BLOCK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_lk_knee1
    }
};

const COMBO ct_lk_elbow2[] = {
    {
        9,
        ATK_ELBOW2,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_lk_elbow3
    }
};


// Shang Tsung combos ================================
static const COMBO ct_st_roundh[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

static const COMBO ct_st_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_st_roundh
    }
};

const COMBO ct_st_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_st_elbow3
    }
};

const COMBO ct_st_knee2[] = {
    {
        9,
        ATK_ELBOW1,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_st_elbow2
    },
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED2 | CB_HIKICK,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_st_roundh
    }
};


// Kano combos ================================
static const COMBO ct_kano_roundh[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_KNEE,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

static const COMBO ct_kano_hikick[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED2 | CB_LOKICK,
        RETRACT_KNEE,
        STK_1 | REQ_NONE,
        0,
        ct_kano_roundh
    }
};

static const COMBO ct_kano_diff_upcut[] = {
    {
        9 | LAST_OPTION,
        ATK_UPCUT,
        C_SPEED2 | CB_HIPUNCH,
        0x1004,
        STK_5 | REQ_STKDOWN,
        0,
        (const COMBO*)0x10
    }
};

const COMBO ct_kano_knee2[] = {
    {
        9,
        ATK_KNEE1,
        C_SPEED3 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_kano_hikick
    },
    {
        9,
        ATK_ELBOW2,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_KLANG | REQ_STKDOWN,
        0,
        ct_kano_diff_upcut
    },
    {
        9 | LAST_OPTION,
        ATK_UPCUT,
        C_SPEED2 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_5 | REQ_NONE,
        0,
        (const COMBO*)0x10
    }
};

const COMBO ct_kano_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW1,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_kano_knee2
    }
};


// Jax combos ================================
static const COMBO ct_jax_roundh[] = {
    {
        9,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_KNEE,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

const COMBO ct_jax_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_KNEE,
        STK_0 | REQ_NONE,
        0,
        ct_jax_roundh
    }
};

static const COMBO ct_jax_elbow5[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW5,
        C_SPEED2 | CB_HIPUNCH,
        0x0e04,
        STK_4 | REQ_STKAWAY,
        0,
        (const COMBO*)0x0f
    }
};

static const COMBO ct_jax_elbow4[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW4,
        C_SPEED2 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_3 | REQ_NONE,
        0,
        ct_jax_elbow5
    }
};

static const COMBO ct_jax_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED2 | CB_BLOCK,
        0x0e05,
        STK_0 | REQ_NONE,
        0,
        ct_jax_elbow4
    }
};

const COMBO ct_jax_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_jax_elbow3
    }
};

#if 0 // TODO unused?
static const COMBO ct_jax_elbow1[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW1,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_KNEE,
        STK_1 | REQ_STKDOWN,
        0,
        ct_jax_elbow2
    }
};
#endif


// Lia combos ================================
static const COMBO ct_lia_roundh[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_KNEE,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

static const COMBO ct_lia_hikick[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_NONE,
        0,
        (const COMBO*)0x08
    }
};

static const COMBO ct_lia_elbow3_up[] = {
    {
        9,
        ATK_ELBOW3,
        C_SPEED2 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_1_STAB | REQ_NONE,
        0,
        ct_lia_hikick
    },
    {
        9 | LAST_OPTION,
        ATK_UPCUT,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_5 | REQ_STKDOWN,
        0,
        (const COMBO*)0x10
    }
};

const COMBO ct_lia_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_1_STAB | REQ_NONE,
        0,
        ct_lia_elbow3_up
    }
};

const COMBO ct_lia_knee[] = {
    {
        9,
        ATK_ELBOW1,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_KNEE,
        STK_1_STAB | REQ_NONE,
        0,
        ct_lia_elbow2
    },
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_lia_roundh
    }
};



// Sektor combos ================================
static const COMBO ct_sektor_roundh1[] = {
    {
        9,
        ATK_KNEE2,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

static const COMBO ct_sektor_knee1[] = {
    {
        9,
        ATK_KNEE1,
        C_SPEED3 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_sektor_roundh1
    },
    {
        9 | LAST_OPTION,
        ATK_UPCUT,
        C_SPEED2 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_5 | REQ_STKDOWN,
        0,
        (const COMBO*)0x10
    }
};

const COMBO ct_sektor_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_sektor_knee1
    }
};

const COMBO ct_sektor_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_NONE,
        0,
        (const COMBO*)0x0e
    }
};

#if 0 // TODO unused
static const COMBO ct_sektor_roundh2[] = { 
    {
        9 | LAST_OPTION,
        ATK_KNEE2,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        0x10
    }
};

static const COMBO ct_wimpy_hikick[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_sektor_roundh2
    }
};
#endif


// Cyrax combos ================================
static const COMBO ct_cyrax_hikick[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

static const COMBO ct_cyrax_eknee2[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE1,
        C_SPEED3 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_cyrax_hikick
    }
};

static const COMBO ct_cyrax_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW1,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_KNEE,
        STK_0 | REQ_NONE,
        0,
        ct_cyrax_eknee2
    }
};

static const COMBO ct_cyrax_eknee1[] = {
    {
        9,
        ATK_ELBOW3,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_ELBOW,
        STK_2 | REQ_NONE,
        0,
        (const COMBO*)0x0e
    },
    {
        9 | LAST_OPTION,
        ATK_KNEE1,
        C_SPEED3 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_cyrax_elbow3
    }
};

const COMBO ct_cyrax_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_cyrax_eknee1
    }
};

static const COMBO ct_cyrax_roundh2[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x10
    }
};

const COMBO ct_cyrax_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_cyrax_roundh2
    }
};


// Smoke combos ================================
static const COMBO ct_smoke_turnaround[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_KNEE,
        STK_2 | REQ_NONE,
        0,
        (const COMBO*)0x0e
    }
};

const COMBO ct_smoke_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_smoke_turnaround
    }
};

static const COMBO ct_smoke_elbow3[] = {
    {
        9,
        ATK_KNEE1,
        C_SPEED3 | CB_LOKICK,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_smoke_knee2
    },
    {
        9,
        ATK_HIKICK,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        STK_2 | REQ_NONE,
        0,
        (const COMBO*)0x0e
    },
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        C_SPEED3 | CB_LOPUNCH,
        RETRACT_KNEE,
        STK_2 | REQ_NONE,
        0,
        (const COMBO*)0x0e
    }
};

const COMBO ct_smoke_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED3 | CB_HIPUNCH,
        RETRACT_ELBOW,
        STK_0 | REQ_NONE,
        0,
        ct_smoke_elbow3
    }
};


// Sub-Zero combos ================================
static const COMBO ct_sz_roundh[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        RETRACT_KNEE,
        STK_4 | REQ_STKAWAY,
        0,
        (const COMBO*)0x0e
    }
};

const COMBO ct_sz_knee2[] = {
    {
        12 | LAST_OPTION,
        ATK_KNEE2,
        C_SPEED3 | CB_HIKICK,
        RETRACT_KNEE,
        0x0100,
        0,
        ct_sz_roundh
    }
};

static const COMBO ct_sz_knee1[] = {
    {
        9,
        ATK_KNEE4,
        C_SPEED3 | CB_LOKICK,
        RETRACT_ELBOW,
        0x0100 | REQ_HALFDAMAGE,
        0,
        ct_sz_knee2
    },
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED1 | CB_HIKICK,
        RETRACT_ELBOW,
        0x0100 | REQ_STKAWAY,
        0,
        (const COMBO*)0x0e
    }
};

static const COMBO ct_sz_elbow3[] = {
    {
        9,
        ATK_ELBOW3,
        C_SPEED2 | CB_LOPUNCH,
        RETRACT_ELBOW,
        0x0000,
        0,
        ct_sz_knee1
    }
};

const COMBO ct_sz_elbow2[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED2 | CB_HIPUNCH,
        RETRACT_ELBOW,
        0x0000,
        0,
        ct_sz_elbow3
    }
};


// Kung Lao combos ================================
static const COMBO ct_lao_roundh[] = {
    {
        9 | LAST_OPTION,
        ATK_ROUNDH,
        C_SPEED2 | CB_HIKICK,
        0x1102,
        STK_2 | REQ_STKAWAY,
        0,
        (const COMBO*)0x0e
    }
};

static const COMBO ct_lao_knee3[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE3,
        C_SPEED2 | CB_HIKICK,
        0x1102,
        STK_4 | REQ_NONE,
        0,
        (const COMBO*)0x0e
    }
};

const COMBO ct_lao_knee2[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE2,
        C_SPEED3 | CB_LOKICK,
        RETRACT_KNEE,
        0x0000,
        0,
        ct_lao_knee3
    }
};

static const COMBO ct_lao_e2k[] = {
    {
        9 | LAST_OPTION,
        ATK_KNEE1,
        C_SPEED2 | CB_LOKICK,
        RETRACT_ELBOW,
        STK_1 | REQ_NONE,
        0,
        ct_lao_knee2
    }
};

static const COMBO ct_lao_elbow4[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW4,
        0x0301,
        0x1002,
        0x0000,
        0,
        ct_lao_e2k
    }
};

static const COMBO ct_lao_elbow3[] = {
    {
        9 | LAST_OPTION,
        ATK_ELBOW3,
        0x0300,
        0x1002,
        0x0000,
        0,
        ct_lao_elbow4
    }
};

const COMBO ct_lao_elbow2[] = {
    {
        9,
        ATK_HIKICK,
        C_SPEED1 | CB_LOKICK,
        0x1002,
        0x0000,
        0,
        ct_lao_roundh
    },
    {
        9 | LAST_OPTION,
        ATK_ELBOW2,
        C_SPEED3 | CB_LOPUNCH,
        0x1002,
        0x0000,
        0,
        ct_lao_elbow3
    }
};
