#include "system.h"
#include "mkbkgd.h"
#include "mkobj.h"
#include "mkos.h"
#include "mkgame.h"
#include "mkutil.h"

#define combo_damage    0x701
#define hard_damage     0xa01


// Dummy strike ================================
static const STRKTBL stk_dummy = {
    10          , // x offset of collision box
    10          , // y offset of collision box
    10          , // x size of collision box
    10          , // y size of collision box
    0x00000     , // strike routine
    0x00000     , // damage
    SF_SQUEEZE
};


// Shao Kahn strikes ================================
static const STRKTBL stk_sk_punch = {
    0x53        , // x offset of collision box
    0x12        , // y offset of collision box
    0x46        , // x size of collision box
    0x75        , // y size of collision box
    0x6215      , // strike routine
    0x2206      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sk_kick = {
    0x6d        , // x offset of collision box
    0x20        , // y offset of collision box
    0x4e        , // x size of collision box
    0x3d        , // y size of collision box
    0x6215      , // strike routine
    0x2706      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sk_hammer = {
    0x86        , // x offset of collision box
    0x20        , // y offset of collision box
    0x77        , // x size of collision box
    0x39        , // y size of collision box
    0x6315      , // strike routine
    0x2706      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sk_charge = {
    0x40        , // x offset of collision box
    0x11        , // y offset of collision box
    0x42        , // x size of collision box
    0x90        , // y size of collision box
    0x6415      , // strike routine
    0x2005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sk_zap = {
    0x78        , // x offset of collision box
    0x29        , // y offset of collision box
    0x34        , // x size of collision box
    0x31        , // y size of collision box
    0x6415      , // strike routine
    0x2306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sk_air_charge = {
    0x4d        , // x offset of collision box
    0x17        , // y offset of collision box
    0x46        , // x size of collision box
    0x4a        , // y size of collision box
    0x6515      , // strike routine
    0x2005      , // damage
    SF_SQUEEZE
};

static const STRKTBL *sk_strikes[] = {
    &stk_sk_punch       , // 0 - punch
    &stk_sk_kick        , // 1 - kick
    &stk_sk_hammer      , // 2 - hammah time !
    &stk_sk_charge      , // 3 - charge
    &stk_sk_zap         , // 4 - zap
    &stk_sk_air_charge    // 5 - air charge
};


// Motaro strikes ================================
static const STRKTBL stk_mot_punch = {
    0x6b        , // x offset of collision box
    0x12        , // y offset of collision box
    0x5f        , // x size of collision box
    0x75        , // y size of collision box
    0x6015      , // strike routine
    0x2809      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_mot_kick = {
    0x0b        , // x offset of collision box
    0x23        , // y offset of collision box
    0x72        , // x size of collision box
    0x64        , // y size of collision box
    0x6115      , // strike routine
    0x300d      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_mot_sweep = {
    0xe3        , // x offset of collision box
    0x6e        , // y offset of collision box
    0xbd        , // x size of collision box
    0x34        , // y size of collision box
    0x0403      , // strike routine
    0x2007      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_mot_zap = {
    0x0d        , // x offset of collision box
    0xfff2      , // y offset of collision box
    0x19        , // x size of collision box
    0x1c        , // y size of collision box
    0x6015      , // strike routine
    0x2005      , // damage
    SF_SQUEEZE
};

static const STRKTBL *mot_strikes[] = {
    &stk_mot_punch,
    &stk_mot_kick,
    &stk_mot_sweep,
    &stk_mot_zap,
    &stk_dummy,
    &stk_dummy,
    &stk_dummy,
};


// Liu Kang strikes ================================
static const STRKTBL stk_lk_hikick = {
    0x4e        , // x offset of collision box
    0x0e        , // y offset of collision box
    0x4e        , // x size of collision box
    0x2a        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_lokick = {
    0x5f        , // x offset of collision box
    0x30        , // y offset of collision box
    0x4f        , // x size of collision box
    0x0f        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_hi_punch = {
    0x48        , // x offset of collision box
    0x09        , // y offset of collision box
    0x35        , // x size of collision box
    0x1d        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_lo_punch = {
    0x54        , // x offset of collision box
    0x20        , // y offset of collision box
    0x41        , // x size of collision box
    0x15        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_sweep = {
    0x6a        , // x offset of collision box
    0x6c        , // y offset of collision box
    0x4a        , // x size of collision box
    0x19        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_lk_duck_punch = {
    0x4d        , // x offset of collision box
    0x49        , // y offset of collision box
    0x3b        , // x size of collision box
    0x10        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_duck_kickh = {
    0x50        , // x offset of collision box
    0x37        , // y offset of collision box
    0x40        , // x size of collision box
    0x21        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_duck_kickl = {
    0x51        , // x offset of collision box
    0x6d        , // y offset of collision box
    0x3c        , // x size of collision box
    0x18        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_uppercut = {
    0x46        , // x offset of collision box
    0xfff6      , // y offset of collision box
    0x37        , // x size of collision box
    0x43        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_jump_punch = {
    0x55        , // x offset of collision box
    0x05        , // y offset of collision box
    0x3a        , // x size of collision box
    0x28        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_jump_kick = {
    0x3d        , // x offset of collision box
    0xfffa      , // y offset of collision box
    0x36        , // x size of collision box
    0x34        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_flip_kick = {
    0x57        , // x offset of collision box
    0x10        , // y offset of collision box
    0x3f        , // x size of collision box
    0x2c        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_flip_punch = {
    0x55        , // x offset of collision box
    0x05        , // y offset of collision box
    0x3a        , // x size of collision box
    0x28        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_roundh = {
    0x6b        , // x offset of collision box
    0x05        , // y offset of collision box
    0x53        , // x size of collision box
    0x34        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_knee = {
    0x47        , // x offset of collision box
    0x21        , // y offset of collision box
    0x33        , // x size of collision box
    0x3d        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_elbow = {
    0x40        , // x offset of collision box
    0x0c        , // y offset of collision box
    0x2e        , // x size of collision box
    0x32        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_zap = {
    0xd0        , // x offset of collision box
    0x10        , // y offset of collision box
    0x51        , // x size of collision box
    0x14        , // y size of collision box
    0x5501      , // strike routine
    0x1603      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lk_bike = {
    0x42        , // x offset of collision box
    0x10        , // y offset of collision box
    0x41        , // x size of collision box
    0x2a        , // y size of collision box
    0x5600      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_super_kang = {
    0x63        , // x offset of collision box
    0x21        , // y offset of collision box
    0x4b        , // x size of collision box
    0x1c        , // y size of collision box
    0x5700      , // strike routine
    0x1704      , // damage
    SF_SQUEEZE
};

static const STRKTBL *lk_strikes[] = {
    &stk_lk_hikick          , // 0
    &stk_lk_lokick          , // 1
    &stk_lk_hi_punch        , // 2
    &stk_lk_lo_punch        , // 3
    &stk_lk_sweep           , // 4
    &stk_lk_duck_punch      , // 5
    &stk_lk_duck_kickh      , // 6
    &stk_lk_duck_kickl      , // 7
    &stk_lk_uppercut        , // 8
    &stk_lk_jump_punch      , // 9
    &stk_lk_jump_kick       , // a
    &stk_lk_flip_kick       , // d
    &stk_lk_flip_punch      , // c
    &stk_lk_roundh          , // d
    &stk_lk_knee            , // e
    &stk_lk_elbow           , // f
    &stk_dummy              , // 10
    &stk_lk_zap             , // 11
    &stk_lk_bike            , // 12
    &stk_super_kang         , // 13
    &stk_dummy              , // 14
    &stk_dummy              , //
    &stk_dummy              , //
    &stk_dummy              , //
};


// Shang Tsung strikes ================================
static const STRKTBL stk_st_hikick = {
    0x55        , // x offset of collision box
    0xfffb      , // y offset of collision box
    0x49        , // x size of collision box
    0x31        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_lokick = {
    0x6a        , // x offset of collision box
    0x27        , // y offset of collision box
    0x53        , // x size of collision box
    0x14        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_hi_punch = {
    0x54        , // x offset of collision box
    0x03        , // y offset of collision box
    0x3e        , // x size of collision box
    0x1d        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_lo_punch = {
    0x53        , // x offset of collision box
    0x18        , // y offset of collision box
    0x39        , // x size of collision box
    0x1b        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_sweep = {
    0x60        , // x offset of collision box
    0x67        , // y offset of collision box
    0x52        , // x size of collision box
    0x1a        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_st_duck_punch = {
    0x4d        , // x offset of collision box
    0x37        , // y offset of collision box
    0x39        , // x size of collision box
    0x10        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_duck_kickh = {
    0x59        , // x offset of collision box
    0x3c        , // y offset of collision box
    0x40        , // x size of collision box
    0x1c        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_duck_kickl = {
    0x5a        , // x offset of collision box
    0x69        , // y offset of collision box
    0x44        , // x size of collision box
    0x15        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_uppercut = {
    0x55        , // x offset of collision box
    0xfff2      , // y offset of collision box
    0x3d        , // x size of collision box
    0x40        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_jump_punch = {
    0x57        , // x offset of collision box
    0x09        , // y offset of collision box
    0x3e        , // x size of collision box
    0x28        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_jump_kick = {
    0x5d        , // x offset of collision box
    0xfff5      , // y offset of collision box
    0x4e        , // x size of collision box
    0x2d        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_flip_kick = {
    0x57        , // x offset of collision box
    0x17        , // y offset of collision box
    0x3a        , // x size of collision box
    0x2c        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_flip_punch = {
    0x57        , // x offset of collision box
    0x09        , // y offset of collision box
    0x3e        , // x size of collision box
    0x28        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_roundh = {
    0x65        , // x offset of collision box
    0xfff6      , // y offset of collision box
    0x49        , // x size of collision box
    0x37        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_knee = {
    0x4a        , // x offset of collision box
    0x21        , // y offset of collision box
    0x36        , // x size of collision box
    0x3d        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_elbow = {
    0x47        , // x offset of collision box
    0xfffe      , // y offset of collision box
    0x32        , // x size of collision box
    0x30        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_st_zap = {
    0x9a        , // x offset of collision box
    0x15        , // y offset of collision box
    0x4e        , // x size of collision box
    0x16        , // y size of collision box
    0x5101      , // strike routine
    0x0d02      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_summon = {
    0x14        , // x offset of collision box
    0xff9b      , // y offset of collision box
    0x27        , // x size of collision box
    0x5d        , // y size of collision box
    0x5001      , // strike routine
    0x0803      , // damage
    SF_SQUEEZE
};

static const STRKTBL *st_strikes[] = {
    &stk_st_hikick      , // 0
    &stk_st_lokick      , // 1
    &stk_st_hi_punch    , // 2
    &stk_st_lo_punch    , // 3
    &stk_st_sweep       , // 4
    &stk_st_duck_punch  , // 5
    &stk_st_duck_kickh  , // 6
    &stk_st_duck_kickl  , // 7
    &stk_st_uppercut    , // 8
    &stk_st_jump_punch  , // 9
    &stk_st_jump_kick   , // a
    &stk_st_flip_kick   , // d
    &stk_st_flip_punch  , // c
    &stk_st_roundh      , // d
    &stk_st_knee        , // e
    &stk_st_elbow       , // f
    &stk_dummy          , // 10
    &stk_st_zap         , // 11
    &stk_summon         , // 12
    &stk_dummy          , // 13
    &stk_dummy          , // 14
    &stk_dummy          , //
    &stk_dummy          , //
    &stk_dummy          , //
};


// She Goro strikes ================================
static const STRKTBL stk_sg_hikick = {
    0x65        , // x offset of collision box
    0x16        , // y offset of collision box
    0x50        , // x size of collision box
    0x2a        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_lokick = {
    0x6b        , // x offset of collision box
    0x31        , // y offset of collision box
    0x53        , // x size of collision box
    0x14        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_hi_punch = {
    0x52        , // x offset of collision box
    0x12        , // y offset of collision box
    0x3e        , // x size of collision box
    0x1a        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_lo_punch = {
    0x4a        , // x offset of collision box
    0x2b        , // y offset of collision box
    0x39        , // x size of collision box
    0x1e        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_sweep = {
    0x63        , // x offset of collision box
    0x73        , // y offset of collision box
    0x52        , // x size of collision box
    0x21        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_sg_duck_punch = {
    0x56        , // x offset of collision box
    0x4a        , // y offset of collision box
    0x47        , // x size of collision box
    0x13        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_duck_kickh = {
    0x5d        , // x offset of collision box
    0x3d        , // y offset of collision box
    0x46        , // x size of collision box
    0x2f        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_duck_kickl = {
    0x60        , // x offset of collision box
    0x7a        , // y offset of collision box
    0x4e        , // x size of collision box
    0x20        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_uppercut = {
    0x56        , // x offset of collision box
    0xfff0      , // y offset of collision box
    0x4b        , // x size of collision box
    0x53        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_jump_punch = {
    0x49        , // x offset of collision box
    0x0a        , // y offset of collision box
    0x3d        , // x size of collision box
    0x2f        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_jump_kick = {
    0x5a        , // x offset of collision box
    0x15        , // y offset of collision box
    0x4e        , // x size of collision box
    0x2c        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_flip_kick = {
    0x4f        , // x offset of collision box
    0x28        , // y offset of collision box
    0x49        , // x size of collision box
    0x34        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_flip_punch = {
    0x49        , // x offset of collision box
    0x0a        , // y offset of collision box
    0x3d        , // x size of collision box
    0x2f        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_roundh = {
    0x77        , // x offset of collision box
    0x03        , // y offset of collision box
    0x51        , // x size of collision box
    0x38        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_knee = {
    0x51        , // x offset of collision box
    0x21        , // y offset of collision box
    0x3c        , // x size of collision box
    0x4a        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_elbow = {
    0x4b        , // x offset of collision box
    0x18        , // y offset of collision box
    0x32        , // x size of collision box
    0x30        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sg_zap = {
    0x01        , // x offset of collision box
    0xffed      , // y offset of collision box
    0x30        , // x size of collision box
    0x26        , // y size of collision box
    0x5c01      , // strike routine
    0x1a03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_pounce = {
    0x23        , // x offset of collision box
    0x26        , // y offset of collision box
    0x32        , // x size of collision box
    0x4b        , // y size of collision box
    0x5b0e      , // strike routine (unblockable)
    0x2020      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_boss_pounce = {
    0x23        , // x offset of collision box
    0x26        , // y offset of collision box
    0x32        , // x size of collision box
    0x4b        , // y size of collision box
    0x5b01      , // strike routine (unblockable)
    0x2020      , // damage
    SF_SQUEEZE
};

static const STRKTBL *sg_strikes[] = {
    &stk_sg_hikick          , // 0
    &stk_sg_lokick          , // 1
    &stk_sg_hi_punch        , // 2
    &stk_sg_lo_punch        , // 3
    &stk_sg_sweep           , // 4
    &stk_sg_duck_punch      , // 5
    &stk_sg_duck_kickh      , // 6
    &stk_sg_duck_kickl      , // 7
    &stk_sg_uppercut        , // 8
    &stk_sg_jump_punch      , // 9
    &stk_sg_jump_kick       , // a
    &stk_sg_flip_kick       , // d
    &stk_sg_flip_punch      , // c
    &stk_sg_roundh          , // d
    &stk_sg_knee            , // e
    &stk_sg_elbow           , // f
    &stk_dummy              , // 10
    &stk_sg_zap             , // 11
    &stk_pounce             , // 12
    &stk_boss_pounce        , // 13
    &stk_dummy              , // 14
    &stk_dummy              , //
    &stk_dummy              , //
    &stk_dummy              , //
};


// Tusk strikes ================================
static const STRKTBL stk_tusk_hikick = {
    0x58        , // x offset of collision box
    0x15        , // y offset of collision box
    0x50        , // x size of collision box
    0x2a        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_lokick = {
    0x63        , // x offset of collision box
    0x31        , // y offset of collision box
    0x4c        , // x size of collision box
    0x14        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_hi_punch = {
    0x54        , // x offset of collision box
    0x11        , // y offset of collision box
    0x34        , // x size of collision box
    0x21        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_lo_punch = {
    0x5f        , // x offset of collision box
    0x28        , // y offset of collision box
    0x3f        , // x size of collision box
    0x15        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_sweep = {
    0x68        , // x offset of collision box
    0x70        , // y offset of collision box
    0x4e        , // x size of collision box
    0x1c        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_tusk_duck_punch = {
    0x51        , // x offset of collision box
    0x50        , // y offset of collision box
    0x3d        , // x size of collision box
    0x0e        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_duck_kickh = {
    0x51        , // x offset of collision box
    0x45        , // y offset of collision box
    0x40        , // x size of collision box
    0x1a        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_duck_kickl = {
    0x56        , // x offset of collision box
    0x74        , // y offset of collision box
    0x43        , // x size of collision box
    0x1a        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_uppercut = {
    0x47        , // x offset of collision box
    0x00        , // y offset of collision box
    0x40        , // x size of collision box
    0x43        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_jump_punch = {
    0x56        , // x offset of collision box
    0x1c        , // y offset of collision box
    0x34        , // x size of collision box
    0x29        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_jump_kick = {
    0x51        , // x offset of collision box
    0x20        , // y offset of collision box
    0x42        , // x size of collision box
    0x24        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_flip_kick = {
    0x5a        , // x offset of collision box
    0x2b        , // y offset of collision box
    0x3e        , // x size of collision box
    0x2d        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_flip_punch = {
    0x56        , // x offset of collision box
    0x1c        , // y offset of collision box
    0x34        , // x size of collision box
    0x29        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_roundh = {
    0x65        , // x offset of collision box
    0x15        , // y offset of collision box
    0x4d        , // x size of collision box
    0x30        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_knee = {
    0x4a        , // x offset of collision box
    0x3a        , // y offset of collision box
    0x31        , // x size of collision box
    0x32        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_elbow = {
    0x47        , // x offset of collision box
    0x2c        , // y offset of collision box
    0x3b        , // x size of collision box
    0x22        , // y size of collision box
    0x4c07      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_zap = {
    0x31        , // x offset of collision box
    0xffef      , // y offset of collision box
    0x2a        , // x size of collision box
    0x19        , // y size of collision box
    0x4a01      , // strike routine
    0x1703      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_blur = {
    0x21        , // x offset of collision box
    0x10        , // y offset of collision box
    0x35        , // x size of collision box
    0x7e        , // y size of collision box
    0x4b00      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_tusk_saw = {
    0x14        , // x offset of collision box
    0xffd4      , // y offset of collision box
    0x22        , // x size of collision box
    0x2b        , // y size of collision box
    0x4d00      , // strike routine
    0x1202      , // damage
    SF_SQUEEZE
};

static const STRKTBL *tusk_strikes[] = {
    &stk_tusk_hikick        , // 0
    &stk_tusk_lokick        , // 1
    &stk_tusk_hi_punch      , // 2
    &stk_tusk_lo_punch      , // 3
    &stk_tusk_sweep         , // 4
    &stk_tusk_duck_punch    , // 5
    &stk_tusk_duck_kickh    , // 6
    &stk_tusk_duck_kickl    , // 7
    &stk_tusk_uppercut      , // 8
    &stk_tusk_jump_punch    , // 9
    &stk_tusk_jump_kick     , // a
    &stk_tusk_flip_kick     , // d
    &stk_tusk_flip_punch    , // c
    &stk_tusk_roundh        , // d
    &stk_tusk_knee          , // e
    &stk_tusk_elbow         , // f
    &stk_dummy              , // 10
    &stk_tusk_zap           , // 11
    &stk_tusk_blur          , // 12
    &stk_tusk_saw           , // 13
    &stk_dummy              , // 14
    &stk_dummy              , //
    &stk_dummy              , //
    &stk_dummy                //
};


// Kung Lao strikes ================================
static const STRKTBL stk_lao_hikick = {
    0x55        , // x offset of collision box
    0x06        , // y offset of collision box
    0x40        , // x size of collision box
    0x2e        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_lokick = {
    0x64        , // x offset of collision box
    0x25        , // y offset of collision box
    0x4c        , // x size of collision box
    0x14        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_hi_punch = {
    0x4a        , // x offset of collision box
    0x03        , // y offset of collision box
    0x37        , // x size of collision box
    0x23        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_lo_punch = {
    0x51        , // x offset of collision box
    0x1b        , // y offset of collision box
    0x33        , // x size of collision box
    0x1c        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_sweep = {
    0x6e        , // x offset of collision box
    0x69        , // y offset of collision box
    0x4c        , // x size of collision box
    0x18        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_lao_duck_punch = {
    0x4a        , // x offset of collision box
    0x39        , // y offset of collision box
    0x3b        , // x size of collision box
    0x13        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_duck_kickh = {
    0x4b        , // x offset of collision box
    0x39        , // y offset of collision box
    0x46        , // x size of collision box
    0x31        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_duck_kickl = {
    0x57        , // x offset of collision box
    0x69        , // y offset of collision box
    0x43        , // x size of collision box
    0x1a        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_uppercut = {
    0x3a        , // x offset of collision box
    0xffef      , // y offset of collision box
    0x34        , // x size of collision box
    0x46        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_jump_punch = {
    0x68        , // x offset of collision box
    0x15        , // y offset of collision box
    0x39        , // x size of collision box
    0x2e        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_jump_kick = {
    0x52        , // x offset of collision box
    0x0c        , // y offset of collision box
    0x39        , // x size of collision box
    0x3b        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_flip_kick = {
    0x4c        , // x offset of collision box
    0x2d        , // y offset of collision box
    0x2c        , // x size of collision box
    0x1d        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_flip_punch = {
    0x67        , // x offset of collision box
    0x19        , // y offset of collision box
    0x39        , // x size of collision box
    0x2d        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_roundh = {
    0x61        , // x offset of collision box
    0x07        , // y offset of collision box
    0x45        , // x size of collision box
    0x31        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_knee = {
    0x40        , // x offset of collision box
    0x21        , // y offset of collision box
    0x3a        , // x size of collision box
    0x30        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_elbow = {
    0x3d        , // x offset of collision box
    0x0c        , // y offset of collision box
    0x30        , // x size of collision box
    0x24        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_zap = {
    0x54        , // x offset of collision box
    0x24        , // y offset of collision box
    0x2a        , // x size of collision box
    0x29        , // y size of collision box
    0x4504      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_angle = {
    0x56        , // x offset of collision box
    0x34        , // y offset of collision box
    0x2d        , // x size of collision box
    0x09        , // y size of collision box
    0x4600      , // strike routine
    0x0f02      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_lao_spin = {
    0x28        , // x offset of collision box
    0xfff9      , // y offset of collision box
    0x3c        , // x size of collision box
    0x52        , // y size of collision box
    0x0801      , // strike routine
    0x1603      , // damage
    SF_SQUEEZE
};

static const STRKTBL *lao_strikes[] = {
    &stk_lao_hikick         , // 0
    &stk_lao_lokick         , // 1
    &stk_lao_hi_punch       , // 2
    &stk_lao_lo_punch       , // 3
    &stk_lao_sweep          , // 4
    &stk_lao_duck_punch     , // 5
    &stk_lao_duck_kickh     , // 6
    &stk_lao_duck_kickl     , // 7
    &stk_lao_uppercut       , // 8
    &stk_lao_jump_punch     , // 9
    &stk_lao_jump_kick      , // a
    &stk_lao_flip_kick      , // d
    &stk_lao_flip_punch     , // c
    &stk_lao_roundh         , // d
    &stk_lao_knee           , // e
    &stk_lao_elbow          , // f
    &stk_dummy              , // 10
    &stk_lao_zap            , // 11
    &stk_lao_angle          , // 12
    &stk_lao_spin           , // 13
    &stk_dummy              , // 14
    &stk_dummy              , //
    &stk_dummy              , //
    &stk_dummy                //
};


// Robo strikes ================================
static const STRKTBL stk_ro_hikick = {
    0x0d        , // y offset of collision box
    0x5f        , // x offset of collision box
    0x47        , // x size of collision box
    0x34        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_lokick = {
    0x6a        , // x offset of collision box
    0x30        , // y offset of collision box
    0x47        , // x size of collision box
    0x10        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_hi_punch = {
    0x4b        , // x offset of collision box
    0x0e        , // y offset of collision box
    0x36        , // x size of collision box
    0x21        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_lo_punch = {
    0x46        , // x offset of collision box
    0x23        , // y offset of collision box
    0x3a        , // x size of collision box
    0x1f        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_sweep = {
    0x6a        , // x offset of collision box
    0x6b        , // y offset of collision box
    0x4f        , // x size of collision box
    0x21        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_ro_duck_punch = {
    0x44        , // x offset of collision box
    0x3f        , // y offset of collision box
    0x37        , // x size of collision box
    0x13        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_duck_kickh = {
    0x48        , // x offset of collision box
    0x3a        , // y offset of collision box
    0x3d        , // x size of collision box
    0x38        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_duck_kickl = {
    0x60        , // x offset of collision box
    0x70        , // y offset of collision box
    0x40        , // x size of collision box
    0x17        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_uppercut = {
    0x3c        , // x offset of collision box
    0xfffa      , // y offset of collision box
    0x38        , // x size of collision box
    0x4a        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_jump_punch = {
    0x4b        , // x offset of collision box
    0x11        , // y offset of collision box
    0x32        , // x size of collision box
    0x31        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_jump_kick = {
    0x4b        , // x offset of collision box
    0xfff6      , // y offset of collision box
    0x45        , // x size of collision box
    0x49        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_flip_kick = {
    0x50        , // x offset of collision box
    0x2d        , // y offset of collision box
    0x3a        , // x size of collision box
    0x23        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_flip_punch = {
    0x4b        , // x offset of collision box
    0x11        , // y offset of collision box
    0x32        , // x size of collision box
    0x31        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_roundh = {
    0x68        , // x offset of collision box
    0x09        , // y offset of collision box
    0x4a        , // x size of collision box
    0x33        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_knee = {
    0x47        , // x offset of collision box
    0x2c        , // y offset of collision box
    0x30        , // x size of collision box
    0x3f        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_elbow = {
    0x3d        , // x offset of collision box
    0x09        , // y offset of collision box
    0x33        , // x size of collision box
    0x36        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_zap = {
    0x10        , // x offset of collision box
    0xfff1      , // y offset of collision box
    0x23        , // x size of collision box
    0x1f        , // y size of collision box
    0x3b04      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_net = {
    0x37        , // x offset of collision box
    0xffe0      , // y offset of collision box
    0x37        , // x size of collision box
    0x4a        , // y size of collision box
    0x3c00      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_tele = {
    0x49        , // x offset of collision box
    0xfff7      , // y offset of collision box
    0x49        , // x size of collision box
    0x57        , // y size of collision box
    0x3d00      , // strike routine
    0x1002      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ro_bomb = {
    0x2f        , // x offset of collision box
    0xffb8      , // y offset of collision box
    0x53        , // x size of collision box
    0x57        , // y size of collision box
    0x3e09      , // strike routine
    0x1212      , // damage
    0
};

static const STRKTBL stk_spear = {
    0x147       , // x offset of collision box
    0xffff      , // y offset of collision box
    0x50        , // x size of collision box
    0x10        , // y size of collision box
    0x3f00      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL *robo_strikes[] = {
    &stk_ro_hikick          , // 0
    &stk_ro_lokick          , // 1
    &stk_ro_hi_punch        , // 2
    &stk_ro_lo_punch        , // 3
    &stk_ro_sweep           , // 4
    &stk_ro_duck_punch      , // 5
    &stk_ro_duck_kickh      , // 6
    &stk_ro_duck_kickl      , // 7
    &stk_ro_uppercut        , // 8
    &stk_ro_jump_punch      , // 9
    &stk_ro_jump_kick       , // a
    &stk_ro_flip_kick       , // d
    &stk_ro_flip_punch      , // c
    &stk_ro_roundh          , // d
    &stk_ro_knee            , // e
    &stk_ro_elbow           , // f
    &stk_dummy              , // 10
    &stk_ro_net             , // 11
    &stk_ro_zap             , // 12
    &stk_ro_tele            , // 13
    &stk_ro_bomb            , // 14
    &stk_spear              , // 15
};


// Lia strikes ================================
static const STRKTBL stk_li_hikick = {
    0x59        , // x offset of collision box
    0x0b        , // y offset of collision box
    0x47        , // x size of collision box
    0x2d        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_lokick = {
    0x5f        , // x offset of collision box
    0x2f        , // y offset of collision box
    0x42        , // x size of collision box
    0x0f        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_hi_punch = {
    0x54        , // x offset of collision box
    0x10        , // y offset of collision box
    0x2f        , // x size of collision box
    0x23        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_lo_punch = {
    0x54        , // x offset of collision box
    0x26        , // y offset of collision box
    0x33        , // x size of collision box
    0x16        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_sweep = {
    0x6b        , // x offset of collision box
    0x66        , // y offset of collision box
    0x4c        , // x size of collision box
    0x21        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_li_duck_punch = {
    0x4d        , // x offset of collision box
    0x49        , // y offset of collision box
    0x37        , // x size of collision box
    0x13        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_duck_kickh = {
    0x59        , // x offset of collision box
    0x40        , // y offset of collision box
    0x47        , // x size of collision box
    0x2c        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_duck_kickl = {
    0x59        , // x offset of collision box
    0x72        , // y offset of collision box
    0x3a        , // x size of collision box
    0x18        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_uppercut = {
    0x4a        , // x offset of collision box
    0xfff3      , // y offset of collision box
    0x34        , // x size of collision box
    0x47        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_jump_punch = {
    0x55        , // x offset of collision box
    0x06        , // y offset of collision box
    0x2f        , // x size of collision box
    0x2b        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_jump_kick = {
    0x4f        , // x offset of collision box
    0xfff8      , // y offset of collision box
    0x3a        , // x size of collision box
    0x48        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_flip_kick = {
    0x59        , // x offset of collision box
    0x1a        , // y offset of collision box
    0x3a        , // x size of collision box
    0x33        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_flip_punch = {
    0x56        , // x offset of collision box
    0x0c        , // y offset of collision box
    0x35        , // x size of collision box
    0x2a        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_roundh = {
    0x4a        , // x offset of collision box
    0x01        , // y offset of collision box
    0x3f        , // x size of collision box
    0x39        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_knee = {
    0x51        , // x offset of collision box
    0x22        , // y offset of collision box
    0x2f        , // x size of collision box
    0x3a        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_elbow = {
    0x4c        , // x offset of collision box
    0x10        , // y offset of collision box
    0x2d        , // x size of collision box
    0x2c        , // y size of collision box
    0x4c07      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_angle_zap = {
    0x53        , // x offset of collision box
    0x30        , // y offset of collision box
    0x25        , // x size of collision box
    0x25        , // y size of collision box
    0x3704      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_scream = {
    0x9a        , // x offset of collision box
    0x08        , // y offset of collision box
    0x6a        , // x size of collision box
    0x42        , // y size of collision box
    0x3608      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_angle_zap2 = {
    0x7d        , // x offset of collision box
    0x51        , // y offset of collision box
    0x2a        , // x size of collision box
    0x2c        , // y size of collision box
    0x3704      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_angle_zap3 = {
    0x85        , // x offset of collision box
    0x5b        , // y offset of collision box
    0x2f        , // x size of collision box
    0x2b        , // y size of collision box
    0x3704      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_li_forward = {
    0x72        , // x offset of collision box
    0x09        , // y offset of collision box
    0x2d        , // x size of collision box
    0x11        , // y size of collision box
    0x3704      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL *lia_strikes[] = {
    &stk_li_hikick          , // 0
    &stk_li_lokick          , // 1
    &stk_li_hi_punch        , // 2
    &stk_li_lo_punch        , // 3
    &stk_li_sweep           , // 4
    &stk_li_duck_punch      , // 5
    &stk_li_duck_kickh      , // 6
    &stk_li_duck_kickl      , // 7
    &stk_li_uppercut        , // 8
    &stk_li_jump_punch      , // 9
    &stk_li_jump_kick       , // a
    &stk_li_flip_kick       , // d
    &stk_li_flip_punch      , // c
    &stk_li_roundh          , // d
    &stk_li_knee            , // e
    &stk_li_elbow           , // f
    &stk_dummy              , // 10
    &stk_li_scream          , // 11
    &stk_li_angle_zap       , // 12
    &stk_li_angle_zap2      , // 13
    &stk_li_angle_zap3      , // 14
    &stk_li_forward         , // 15
};


// Swat strikes ================================
static const STRKTBL stk_sw_hikick = {
    0x5f        , // x offset of collision box
    0x0d        , // y offset of collision box
    0x51        , // x size of collision box
    0x2c        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_lokick = {
    0x67        , // x offset of collision box
    0x31        , // y offset of collision box
    0x4e        , // x size of collision box
    0x10        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_hi_punch = {
    0x58        , // x offset of collision box
    0x0d        , // y offset of collision box
    0x35        , // x size of collision box
    0x24        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_lo_punch = {
    0x50        , // x offset of collision box
    0x20        , // y offset of collision box
    0x37        , // x size of collision box
    0x14        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_sweep = {
    0x6d        , // x offset of collision box
    0x66        , // y offset of collision box
    0x4b        , // x size of collision box
    0x24        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_sw_duck_punch = {
    0x4d        , // x offset of collision box
    0x46        , // y offset of collision box
    0x37        , // x size of collision box
    0x13        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_duck_kickh = {
    0x51        , // x offset of collision box
    0x3a        , // y offset of collision box
    0x3f        , // x size of collision box
    0x31        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_duck_kickl = {
    0x5d        , // x offset of collision box
    0x6f        , // y offset of collision box
    0x46        , // x size of collision box
    0x1f        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_uppercut = {
    0x4e        , // x offset of collision box
    0xfff6      , // y offset of collision box
    0x3a        , // x size of collision box
    0x4d        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_jump_punch = {
    0x5a        , // x offset of collision box
    0x11        , // y offset of collision box
    0x3d        , // x size of collision box
    0x2c        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_jump_kick = {
    0x4e        , // x offset of collision box
    0x02        , // y offset of collision box
    0x3c        , // x size of collision box
    0x48        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_flip_kick = {
    0x5d        , // x offset of collision box
    0x1d        , // y offset of collision box
    0x41        , // x size of collision box
    0x36        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_flip_punch = {
    0x5a        , // x offset of collision box
    0x11        , // y offset of collision box
    0x3d        , // x size of collision box
    0x2c        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_roundh = {
    0x6d        , // x offset of collision box
    0xfff7      , // y offset of collision box
    0x48        , // x size of collision box
    0x3b        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_knee = {
    0x4e        , // x offset of collision box
    0x27        , // y offset of collision box
    0x33        , // x size of collision box
    0x36        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_elbow = {
    0x41        , // x offset of collision box
    0x0d        , // y offset of collision box
    0x2c        , // x size of collision box
    0x28        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_zap = {
    0xe9        , // x offset of collision box
    0x2b        , // y offset of collision box
    0x3f        , // x size of collision box
    0x13        , // y size of collision box
    0x3004      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_prezap1 = {
    0x87        , // x offset of collision box
    0x2b        , // y offset of collision box
    0x3a        , // x size of collision box
    0x13        , // y size of collision box
    0x3004      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_prezap2 = {
    0xad        , // x offset of collision box
    0x2b        , // y offset of collision box
    0x5b        , // x size of collision box
    0x13        , // y size of collision box
    0x3004      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_diag_zap1 = {
    0x5f        , // x offset of collision box
    0xffe4      , // y offset of collision box
    0x2b        , // x size of collision box
    0x30        , // y size of collision box
    0x3000      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_diag_zap2 = {
    0x8c        , // x offset of collision box
    0xffbc      , // y offset of collision box
    0x2b        , // x size of collision box
    0x30        , // y size of collision box
    0x3000      , // strike routine
    0x1402      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_bomb = {
    0x17        , // x offset of collision box
    0xffed      , // y offset of collision box
    0x2d        , // x size of collision box
    0x25        , // y size of collision box
    0x3104      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_zoom = {
    0xfff2      , // x offset of collision box
    0x1c        , // y offset of collision box
    0x28        , // x size of collision box
    0x24        , // y size of collision box
    0x3200      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sw_stick_sweep = {
    0x83        , // x offset of collision box
    0x64        , // y offset of collision box
    0x74        , // x size of collision box
    0x04        , // y size of collision box
    0x3303      , // strike routine
    0x1a04      , // damage
    SF_DUCK
};

static const STRKTBL *swat_strikes[] = {
    &stk_sw_hikick          , // 0
    &stk_sw_lokick          , // 1
    &stk_sw_hi_punch        , // 2
    &stk_sw_lo_punch        , // 3
    &stk_sw_sweep           , // 4
    &stk_sw_duck_punch      , // 5
    &stk_sw_duck_kickh      , // 6
    &stk_sw_duck_kickl      , // 7
    &stk_sw_uppercut        , // 8
    &stk_sw_jump_punch      , // 9
    &stk_sw_jump_kick       , // a
    &stk_sw_flip_kick       , // d
    &stk_sw_flip_punch      , // c
    &stk_sw_roundh          , // d
    &stk_sw_knee            , // e
    &stk_sw_elbow           , // f
    &stk_sw_bomb            , // 10
    &stk_dummy              , // 11
    &stk_sw_zap             , // 12
    &stk_sw_prezap1         , // 13
    &stk_sw_prezap2         , // 14
    &stk_sw_zoom            , // 15
    &stk_sw_diag_zap2       , // 16
    &stk_sw_stick_sweep     , // 17
};


// Sub-Zero strikes ================================
static const STRKTBL stk_sz_hikick = {
    0x68        , // x offset of collision box
    0x0a        , // y offset of collision box
    0x4e        , // x size of collision box
    0x2b        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_lokick = {
    0x6f        , // x offset of collision box
    0x2e        , // y offset of collision box
    0x4d        , // x size of collision box
    0x0f        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_hi_punch = {
    0x52        , // x offset of collision box
    0x06        , // y offset of collision box
    0x35        , // x size of collision box
    0x25        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_lo_punch = {
    0x57        , // x offset of collision box
    0x1c        , // y offset of collision box
    0x3f        , // x size of collision box
    0x1c        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_sweep = {
    0x65        , // x offset of collision box
    0x67        , // y offset of collision box
    0x52        , // x size of collision box
    0x1f        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_sz_duck_punch = {
    0x46        , // x offset of collision box
    0x3c        , // y offset of collision box
    0x37        , // x size of collision box
    0x18        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_duck_kickh = {
    0x49        , // x offset of collision box
    0x35        , // y offset of collision box
    0x3f        , // x size of collision box
    0x31        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_duck_kickl = {
    0x5e        , // x offset of collision box
    0x60        , // y offset of collision box
    0x46        , // x size of collision box
    0x24        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_uppercut = {
    0x51        , // x offset of collision box
    0xffee      , // y offset of collision box
    0x3a        , // x size of collision box
    0x48        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_jump_punch = {
    0x65        , // x offset of collision box
    0xfff4      , // y offset of collision box
    0x39        , // x size of collision box
    0x34        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_jump_kick = {
    0x60        , // x offset of collision box
    0xffef      , // y offset of collision box
    0x4c        , // x size of collision box
    0x42        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_flip_kick = {
    0x64        , // x offset of collision box
    0x1a        , // y offset of collision box
    0x41        , // x size of collision box
    0x29        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_flip_punch = {
    0x65        , // x offset of collision box
    0x00        , // y offset of collision box
    0x34        , // x size of collision box
    0x35        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_roundh = {
    0x5a        , // x offset of collision box
    0x00        , // y offset of collision box
    0x48        , // x size of collision box
    0x36        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_knee = {
    0x41        , // x offset of collision box
    0x20        , // y offset of collision box
    0x32        , // x size of collision box
    0x35        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_elbow = {
    0x3e        , // x offset of collision box
    0x09        , // y offset of collision box
    0x2b        , // x size of collision box
    0x24        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_zap = {
    0x17        , // x offset of collision box
    0x3f        , // y offset of collision box
    0x30        , // x size of collision box
    0x7e        , // y size of collision box
    0x2c05      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_slide = {
    0x59        , // x offset of collision box
    0x65        , // y offset of collision box
    0x55        , // x size of collision box
    0x22        , // y size of collision box
    0x2d00      , // strike routine
    0x0d03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sz_forward_zap = {
    0x82        , // x offset of collision box
    0xfff5      , // y offset of collision box
    0x3e        , // x size of collision box
    0x06        , // y size of collision box
    0x2c05      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL *sz_strikes[] = {
    &stk_sz_hikick          , // 0
    &stk_sz_lokick          , // 1
    &stk_sz_hi_punch        , // 2
    &stk_sz_lo_punch        , // 3
    &stk_sz_sweep           , // 4
    &stk_sz_duck_punch      , // 5
    &stk_sz_duck_kickh      , // 6
    &stk_sz_duck_kickl      , // 7
    &stk_sz_uppercut        , // 8
    &stk_sz_jump_punch      , // 9
    &stk_sz_jump_kick       , // a
    &stk_sz_flip_kick       , // d
    &stk_sz_flip_punch      , // c
    &stk_sz_roundh          , // d
    &stk_sz_knee            , // e
    &stk_sz_elbow           , // f
    &stk_sz_slide           , // 10
    &stk_dummy              , // 11
    &stk_sz_zap             , // 12
    &stk_sz_forward_zap     , // 13
    &stk_dummy              , // 14
    &stk_dummy              , // 15
    &stk_dummy              , // 16
    &stk_dummy              , // 17
};


// Indian strikes ================================
static const STRKTBL stk_ind_hikick = {
    0x64        , // x offset of collision box
    0x07        , // y offset of collision box
    0x53        , // x size of collision box
    0x2f        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_lokick = {
    0x6a        , // x offset of collision box
    0x2e        , // y offset of collision box
    0x4d        , // x size of collision box
    0x13        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_hi_punch = {
    0x4b        , // x offset of collision box
    0x0b        , // y offset of collision box
    0x35        , // x size of collision box
    0x25        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_lo_punch = {
    0x45+4      , // x offset of collision box
    0x1f        , // y offset of collision box
    0x37        , // x size of collision box
    0x1a        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_sweep = {
    0x6d+4      , // x offset of collision box
    0x68        , // y offset of collision box
    0x49        , // x size of collision box
    0x21        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_ind_duck_punch = {
    0x45+4      , // x offset of collision box
    0x41        , // y offset of collision box
    0x37        , // x size of collision box
    0x1d        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_duck_kickh = {
    0x3b+4      , // x offset of collision box
    0x33        , // y offset of collision box
    0x3a        , // x size of collision box
    0x3c        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_duck_kickl = {
    0x5e+4      , // x offset of collision box
    0x66        , // y offset of collision box
    0x46        , // x size of collision box
    0x20        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_uppercut = {
    0x3e        , // x offset of collision box
    0xfff3      , // y offset of collision box
    0x31        , // x size of collision box
    0x4b        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_jump_punch = {
    0x4d        , // x offset of collision box
    0x19        , // y offset of collision box
    0x31        , // x size of collision box
    0x2b        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_jump_kick = {
    0x52+4      , // x offset of collision box
    0x04        , // y offset of collision box
    0x46        , // x size of collision box
    0x47        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_flip_kick = {
    0x52+4      , // x offset of collision box
    0x1b        , // y offset of collision box
    0x3c        , // x size of collision box
    0x37        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_flip_punch = {
    0x49+4      , // x offset of collision box
    0x19        , // y offset of collision box
    0x31        , // x size of collision box
    0x34        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_roundh = {
    0x53        , // x offset of collision box
    0x0a        , // y offset of collision box
    0x40        , // x size of collision box
    0x34        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_knee = {
    0x45        , // x offset of collision box
    0x3a        , // y offset of collision box
    0x44        , // x size of collision box
    0x35        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_elbow = {
    0x43        , // x offset of collision box
    0x14        , // y offset of collision box
    0x2b        , // x size of collision box
    0x16        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_zap = {
    0x74        , // x offset of collision box
    0x24        , // y offset of collision box
    0x4c        , // x size of collision box
    0x12        , // y size of collision box
    0x2805      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_ind_charge = {
    0x34        , // x offset of collision box
    0x10        , // y offset of collision box
    0x3a        , // x size of collision box
    0x28        , // y size of collision box
    0x2901      , // strike routine
    0x1804      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_axe_horz = {
    0x5d        , // x offset of collision box
    0x22        , // y offset of collision box
    0x47        , // x size of collision box
    0x16        , // y size of collision box
    0x2a01      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_axe_up = {
    0x58        , // x offset of collision box
    0xfffe      , // y offset of collision box
    0x49        , // x size of collision box
    0x3e        , // y size of collision box
    0x2b01      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL *indian_strikes[] = {
    &stk_ind_hikick         , // 0
    &stk_ind_lokick         , // 1
    &stk_ind_hi_punch       , // 2
    &stk_ind_lo_punch       , // 3
    &stk_ind_sweep          , // 4
    &stk_ind_duck_punch     , // 5
    &stk_ind_duck_kickh     , // 6
    &stk_ind_duck_kickl     , // 7
    &stk_ind_uppercut       , // 8
    &stk_ind_jump_punch     , // 9
    &stk_ind_jump_kick      , // a
    &stk_ind_flip_kick      , // d
    &stk_ind_flip_punch     , // c
    &stk_ind_roundh         , // d
    &stk_ind_knee           , // e
    &stk_ind_elbow          , // f
    &stk_dummy              , // 10
    &stk_ind_charge         , // 11
    &stk_ind_zap            , // 12
    &stk_axe_horz           , // 13
    &stk_dummy              , // 14
    &stk_axe_up             , // 15
    &stk_dummy              , // 16
    &stk_dummy              , // 17
};


// Jax strikes ================================
static const STRKTBL stk_jax_hikick = {
    0x5f        , // x offset of collision box
    0x1e        , // y offset of collision box
    0x51        , // x size of collision box
    0x2e        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_lokick = {
    0x69        , // x offset of collision box
    0x39        , // y offset of collision box
    0x49        , // x size of collision box
    0x14        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_hi_punch = {
    0x50        , // x offset of collision box
    0x1a        , // y offset of collision box
    0x3e        , // x size of collision box
    0x20        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_lo_punch = {
    0x4e        , // x offset of collision box
    0x2d        , // y offset of collision box
    0x3e        , // x size of collision box
    0x1d        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_sweep = {
    0x65        , // x offset of collision box
    0x7a        , // y offset of collision box
    0x49        , // x size of collision box
    0x1f        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_jax_duck_punch = {
    0x51        , // x offset of collision box
    0x48        , // y offset of collision box
    0x37        , // x size of collision box
    0x1d        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_duck_kickh = {
    0x3c        , // x offset of collision box
    0x55        , // y offset of collision box
    0x3a        , // x size of collision box
    0x42        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_duck_kickl = {
    0x63        , // x offset of collision box
    0x78        , // y offset of collision box
    0x46        , // x size of collision box
    0x20        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_uppercut = {
    0x4b        , // x offset of collision box
    0xfff8      , // y offset of collision box
    0x31        , // x size of collision box
    0x4c        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_jump_punch = {
    0x58        , // x offset of collision box
    0x12        , // y offset of collision box
    0x33        , // x size of collision box
    0x39        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_jump_kick = {
    0x47        , // x offset of collision box
    0x0f        , // y offset of collision box
    0x39        , // x size of collision box
    0x47        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_flip_kick = {
    0x58        , // x offset of collision box
    0x31        , // y offset of collision box
    0x42        , // x size of collision box
    0x29        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_flip_punch = {
    0x47        , // x offset of collision box
    0x0f        , // y offset of collision box
    0x39        , // x size of collision box
    0x47        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_roundh = {
    0x53        , // x offset of collision box
    0x09        , // y offset of collision box
    0x37        , // x size of collision box
    0x36        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_knee = {
    0x52        , // x offset of collision box
    0x2e        , // y offset of collision box
    0x30        , // x size of collision box
    0x37        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_elbow = {
    0x41        , // x offset of collision box
    0x13        , // y offset of collision box
    0x36        , // x size of collision box
    0x29        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_zap = {
    0x73        , // x offset of collision box
    0x36        , // y offset of collision box
    0x5c        , // x size of collision box
    0x10        , // y size of collision box
    0x2304      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_prezap = {
    0x4f        , // x offset of collision box
    0x2f        , // y offset of collision box
    0x4a        , // x size of collision box
    0x1a        , // y size of collision box
    0x2304      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_noogy = {
    0x60        , // x offset of collision box
    0x0c        , // y offset of collision box
    0x36        , // x size of collision box
    0x28        , // y size of collision box
    0x0d00      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_jax_dash = {
    0x5d        , // x offset of collision box
    0x24        , // y offset of collision box
    0x44        , // x size of collision box
    0x16        , // y size of collision box
    0x2401      , // strike routine
    0x1603      , // damage
    SF_SQUEEZE
};

static const STRKTBL *jax_strikes[] = {
    &stk_jax_hikick         , // 0
    &stk_jax_lokick         , // 1
    &stk_jax_hi_punch       , // 2
    &stk_jax_lo_punch       , // 3
    &stk_jax_sweep          , // 4
    &stk_jax_duck_punch     , // 5
    &stk_jax_duck_kickh     , // 6
    &stk_jax_duck_kickl     , // 7
    &stk_jax_uppercut       , // 8
    &stk_jax_jump_punch     , // 9
    &stk_jax_jump_kick      , // a
    &stk_jax_flip_kick      , // d
    &stk_jax_flip_punch     , // c
    &stk_jax_roundh         , // d
    &stk_jax_knee           , // e
    &stk_jax_elbow          , // f
    &stk_jax_dash           , // 10
    &stk_dummy              , // 11
    &stk_jax_zap            , // 12
    &stk_jax_prezap         , // 13
    &stk_noogy              , // 14
};


// Sonya strikes ================================
static const STRKTBL stk_sonya_hikick = {
    0x4b+8      , // x offset of collision box
    0x0f        , // y offset of collision box
    0x44        , // x size of collision box
    0x2e        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_lokick = {
    0x52+8      , // x offset of collision box
    0x30        , // y offset of collision box
    0x49        , // x size of collision box
    0x1f        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_duck_punch = {
    0x39+8      , // x offset of collision box
    0x40        , // y offset of collision box
    0x33        , // x size of collision box
    0x22        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_duck_kickh = {
    0x47+8      , // x offset of collision box
    0x33        , // y offset of collision box
    0x37        , // x size of collision box
    0x3e        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_duck_kickl = {
    0x62+8      , // x offset of collision box
    0x6d        , // y offset of collision box
    0x46        , // x size of collision box
    0x1e        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_uppercut = {
    0x4e        , // x offset of collision box
    0xfff9      , // y offset of collision box
    0x31        , // x size of collision box
    0x43        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_elbow = {
    0x3d+8      , // x offset of collision box
    0x13        , // y offset of collision box
    0x29        , // x size of collision box
    0x27        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_knee = {
    0x40+8      , // x offset of collision box
    0x2e        , // y offset of collision box
    0x2b        , // x size of collision box
    0x37        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_roundh = {
    0x48+8      , // x offset of collision box
    0x0d        , // y offset of collision box
    0x37        , // x size of collision box
    0x10        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_sweep = {
    0x5d+8      , // x offset of collision box
    0x6e        , // y offset of collision box
    0x49        , // x size of collision box
    0x1b        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_sonya_flip_kick = {
    0x41+8      , // x offset of collision box
    0x23        , // y offset of collision box
    0x42        , // x size of collision box
    0x22        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_flip_punch = {
    0x3e+8      , // x offset of collision box
    0x10        , // y offset of collision box
    0x31        , // x size of collision box
    0x31        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_jump_punch = {
    0x3e+8      , // x offset of collision box
    0x10        , // y offset of collision box
    0x31        , // x size of collision box
    0x31        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_jump_kick = {
    0x3e+8      , // x offset of collision box
    0x15        , // y offset of collision box
    0x39        , // x size of collision box
    0x3f        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_hi_punch = {
    0x41        , // x offset of collision box
    0x12        , // y offset of collision box
    0x35        , // x size of collision box
    0x1e        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_lo_punch = {
    0x48        , // x offset of collision box
    0x28        , // y offset of collision box
    0x37        , // x size of collision box
    0x13        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_leg = {
    0x6b+8      , // x offset of collision box
    0x22        , // y offset of collision box
    0x48        , // x size of collision box
    0x4d        , // y size of collision box
    0x0d00      , // strike routine
    0x0000      , // damage
    SF_DUCK
};

static const STRKTBL stk_sonya_square = {
    0x46        , // x offset of collision box
    0x0f        , // y offset of collision box
    0x3a        , // x size of collision box
    0x34        , // y size of collision box
    0x1d00      , // strike routine
    0x1b08      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_zap = {
    0x6c        , // x offset of collision box
    0x23        , // y offset of collision box
    0x24        , // x size of collision box
    0x0b        , // y size of collision box
    0x1e04      , // strike routine
    0x1303      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_prezap = {
    0x4d        , // x offset of collision box
    0x23        , // y offset of collision box
    0x2f        , // x size of collision box
    0x1b        , // y size of collision box
    0x1e04      , // strike routine
    0x1303      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_sonya_bike = {
    0x36        , // x offset of collision box
    0x03        , // y offset of collision box
    0x39        , // x size of collision box
    0x35        , // y size of collision box
    0x0d01      , // strike routine
    0x1603      , // damage
    SF_SQUEEZE
};

static const STRKTBL *sonya_strikes[] = {
    &stk_sonya_hikick       , // 0
    &stk_sonya_lokick       , // 1
    &stk_sonya_hi_punch     , // 2
    &stk_sonya_lo_punch     , // 3
    &stk_sonya_sweep        , // 4
    &stk_sonya_duck_punch   , // 5
    &stk_sonya_duck_kickh   , // 6
    &stk_sonya_duck_kickl   , // 7
    &stk_sonya_uppercut     , // 8
    &stk_sonya_jump_punch   , // 9
    &stk_sonya_jump_kick    , // a
    &stk_sonya_flip_kick    , // d
    &stk_sonya_flip_punch   , // c
    &stk_sonya_roundh       , // d
    &stk_sonya_knee         , // e
    &stk_sonya_elbow        , // f
    &stk_sonya_leg          , // 10
    &stk_sonya_square       , // 11
    &stk_sonya_zap          , // 12
    &stk_sonya_prezap       , // 13
    &stk_sonya_bike         , // 14
};


// Kano strikes ================================
static const STRKTBL stk_kano_hikick = {
    0x59        , // x offset of collision box
    0x0d        , // y offset of collision box
    0x40        , // x size of collision box
    0x29        , // y size of collision box
    0x0006      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_lokick = {
    0x6d        , // x offset of collision box
    0x2a        , // y offset of collision box
    0x49        , // x size of collision box
    0x12        , // y size of collision box
    0x0106      , // strike routine
    0x1504      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_duck_punch = {
    0x56        , // x offset of collision box
    0x44        , // y offset of collision box
    0x3a        , // x size of collision box
    0x15        , // y size of collision box
    0x050a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_duck_kickh = {
    0x3a        , // x offset of collision box
    0x34        , // y offset of collision box
    0x37        , // x size of collision box
    0x39        , // y size of collision box
    0x060b      , // strike routine
    0x0c03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_duck_kickl = {
    0x5c        , // x offset of collision box
    0x6d        , // y offset of collision box
    0x46        , // x size of collision box
    0x20        , // y size of collision box
    0x070a      , // strike routine
    0x0602      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_uppercut = {
    0x4d        , // x offset of collision box
    0xfff7      , // y offset of collision box
    0x35        , // x size of collision box
    0x46        , // y size of collision box
    0x0802      , // strike routine
    0x2409      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_elbow = {
    0x41        , // x offset of collision box
    0x04        , // y offset of collision box
    0x29        , // x size of collision box
    0x2d        , // y size of collision box
    0x0907      , // strike routine
    0x1003      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_knee = {
    0x53        , // x offset of collision box
    0x26        , // y offset of collision box
    0x37        , // x size of collision box
    0x38        , // y size of collision box
    0x0907      , // strike routine
    0x1203      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_roundh = {
    0x59        , // x offset of collision box
    0x06        , // y offset of collision box
    0x37        , // x size of collision box
    0x36        , // y size of collision box
    0x0c01      , // strike routine
    0x1d04      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_sweep = {
    0x6c        , // x offset of collision box
    0x6d        , // y offset of collision box
    0x4f        , // x size of collision box
    0x22        , // y size of collision box
    0x0403      , // strike routine
    0x1403      , // damage
    SF_DUCK
};

static const STRKTBL stk_kano_flip_kick = {
    0x57        , // x offset of collision box
    0x2e        , // y offset of collision box
    0x42        , // x size of collision box
    0x24        , // y size of collision box
    0x0a01      , // strike routine
    0x1a07      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_flip_punch = {
    0x4d        , // x offset of collision box
    0x1f        , // y offset of collision box
    0x3f        , // x size of collision box
    0x24        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_jump_punch = {
    0x4d        , // x offset of collision box
    0x1f        , // y offset of collision box
    0x3f        , // x size of collision box
    0x24        , // y size of collision box
    0x0b01      , // strike routine
    0x1005      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_jump_kick = {
    0x55        , // x offset of collision box
    0x24        , // y offset of collision box
    0x48        , // x size of collision box
    0x1a        , // y size of collision box
    0x0b01      , // strike routine
    0x1306      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_hi_punch = {
    0x49        , // x offset of collision box
    0x0e        , // y offset of collision box
    0x35        , // x size of collision box
    0x22        , // y size of collision box
    0x0211      , // strike routine
    0x0b03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_lo_punch = {
    0x4f        , // x offset of collision box
    0x1d        , // y offset of collision box
    0x3f        , // x size of collision box
    0x1d        , // y size of collision box
    0x0311      , // strike routine
    0x0802      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_swipe = {
    0x6d        , // x offset of collision box
    0x14        , // y offset of collision box
    0x4b        , // x size of collision box
    0x43        , // y size of collision box
    0x1c01      , // strike routine
    0x1a03      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_roll = {
    0x39        , // x offset of collision box
    0x0e        , // y offset of collision box
    0x48        , // x size of collision box
    0x1f        , // y size of collision box
    0x1a00      , // strike routine
    0x1805      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_zap = {
    0x23        , // x offset of collision box
    -0x18       , // y offset of collision box
    0x33        , // x size of collision box
    0x32        , // y size of collision box
    0x1b04      , // strike routine
    0x1303      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_prezap = {
    0x6b        , // x offset of collision box
    0x04        , // y offset of collision box
    0x4a        , // x size of collision box
    0x1e        , // y size of collision box
    0x1704      , // strike routine
    0x1303      , // damage
    SF_SQUEEZE
};

static const STRKTBL stk_kano_shake = {
    0x65        , // x offset of collision box
    0x20        , // y offset of collision box
    0x3f        , // x size of collision box
    0x11        , // y size of collision box
    0x0d00      , // strike routine
    0x0000      , // damage
    SF_SQUEEZE
};

static const STRKTBL *kano_strikes[] = {
    &stk_kano_hikick        , // 0
    &stk_kano_lokick        , // 1
    &stk_kano_hi_punch      , // 2
    &stk_kano_lo_punch      , // 3
    &stk_kano_sweep         , // 4
    &stk_kano_duck_punch    , // 5
    &stk_kano_duck_kickh    , // 6
    &stk_kano_duck_kickl    , // 7
    &stk_kano_uppercut      , // 8
    &stk_kano_jump_punch    , // 9
    &stk_kano_jump_kick     , // a
    &stk_kano_flip_kick     , // d
    &stk_kano_flip_punch    , // c
    &stk_kano_roundh        , // d
    &stk_kano_knee          , // e
    &stk_kano_elbow         , // f
    &stk_kano_shake         , // 10
    NULL                    , // 11
    &stk_kano_swipe         , // 12
    &stk_kano_roll          , // 13 - kano ball roll
    &stk_kano_prezap        , // 14
    &stk_kano_zap           , // 15
};


// combo strikes ================================
static const STRKTBL stk_combo0 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x100f          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_hard_combo0 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x100f          , // strike routine
    hard_damage     , // damage
    0
};

static const STRKTBL stk_combo1 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x110f          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_hard_combo1 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x110f          , // strike routine
    hard_damage     , // damage
    0
};

static const STRKTBL stk_combo1_stab = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x0f0f          , // strike routine
    hard_damage     , // damage
    0
};

static const STRKTBL stk_combo2 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x1212          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_hard_combo2 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x1212          , // strike routine
    hard_damage     , // damage
    0
};

static const STRKTBL stk_combo2_stab = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x0e12          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_combo3 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x1312          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_combo4 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x1412          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_combo5 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x1512          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_combo6 = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x1712          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_combo_klang = {
    0x51            , // x offset of collision box
    0x0             , // y offset of collision box
    0x43            , // x size of collision box
    0x85            , // y size of collision box
    0x160f          , // strike routine
    combo_damage    , // damage
    0
};

static const STRKTBL stk_combo_axeup = {
    0x5a            , // x offset of collision box
    -0x02           , // y offset of collision box
    0x36            , // x size of collision box
    0x5c            , // y size of collision box
    0x2b01          , // strike routine
    0x1804          , // damage
    SF_SQUEEZE
};


// TABLES ================================
const STRKTBL **strike_tables[] = {
    kano_strikes       , // 0
    sonya_strikes      , // 1
    jax_strikes        , // 2
    indian_strikes     , // 3
    sz_strikes         , // 4
    swat_strikes       , // 5
    lia_strikes        , // 6
    robo_strikes       , // 7
    robo_strikes       , // 8
    lao_strikes        , // 9
    tusk_strikes       , // 10
    sg_strikes         , // 11
    st_strikes         , // 12
    lk_strikes         , // 13
    robo_strikes       , // 14
    mot_strikes        , // 15
    sk_strikes         , // 16
    kano_strikes       , // 17
    kano_strikes         // 18
};

const STRKTBL *combo_strike_table[] = {
    &stk_combo0         , // 0
    &stk_combo1         , // 1
    &stk_combo2         , // 2
    &stk_combo3         , // 3
    &stk_combo4         , // 4
    &stk_combo5         , // 5
    &stk_combo_klang    , // 6
    &stk_combo1_stab    , // 7
    &stk_combo2_stab    , // 8
    &stk_combo6         , // 9
    &stk_combo0         , // a - not used
    &stk_combo0         , // b - not used
    &stk_combo0         , // c - not used
    &stk_combo0         , // d - not used
    &stk_combo0         , // e - not used
    &stk_combo0         , // f - not used
    &stk_hard_combo0    , // 10
    &stk_hard_combo1    , // 11
    &stk_hard_combo2    , // 12
    &stk_combo3         , // 13
    &stk_combo4         , // 14
    &stk_combo5         , // 15
};
