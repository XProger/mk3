#include <windows.h>
#include "system.h"
#include "mkbkgd.h"
#include "mkopt.h"

// input
#define MAX_PLAYERS 2

typedef struct _XINPUT_GAMEPAD
{
    uint16 wButtons;
    uint8 bLeftTrigger;
    uint8 bRightTrigger;
    sint16 sThumbLX;
    sint16 sThumbLY;
    sint16 sThumbRX;
    sint16 sThumbRY;
} XINPUT_GAMEPAD;

typedef struct _XINPUT_STATE
{
    DWORD dwPacketNumber;
    XINPUT_GAMEPAD Gamepad;
} XINPUT_STATE;

typedef struct _XINPUT_VIBRATION
{
    uint16 wLeftMotorSpeed;
    uint16 wRightMotorSpeed;
} XINPUT_VIBRATION;

#define XINPUT_GAMEPAD_LEFT_THUMB_DEADZONE 7849
#define XINPUT_GAMEPAD_RIGHT_THUMB_DEADZONE 8689
#define XINPUT_GAMEPAD_TRIGGER_THRESHOLD 30

DWORD(WINAPI* _XInputGetState)(DWORD dwUserIndex, XINPUT_STATE* pState);
DWORD(WINAPI* _XInputSetState)(DWORD dwUserIndex, XINPUT_VIBRATION* pVibration);

#define GetProcAddr(lib, x) ((FARPROC)x = (lib ? GetProcAddress(lib, #x + 1) : NULL))

typedef struct
{
    sint32 ready;
    uint32 mask;
} JOY_DEV;

JOY_DEV joy_dev[MAX_PLAYERS];

void input_init(void)
{
    HMODULE h;
    sint32 i;
    memset(joy_dev, 0, sizeof(joy_dev));

    h = LoadLibrary("xinput1_3.dll");
    if (h == NULL)
    {
        h = LoadLibrary("xinput9_1_0.dll");
    }

    if (!h)
        return;

    GetProcAddr(h, _XInputGetState);
    GetProcAddr(h, _XInputSetState);

    if (_XInputGetState)
    {
        for (i = 0; i < MAX_PLAYERS; i++)
        {
            XINPUT_STATE state;
            joy_dev[i].ready = (_XInputGetState(i, &state) == ERROR_SUCCESS);
        }
    }
}

void input_free(void)
{
    memset(joy_dev, 0, sizeof(joy_dev));
}

void input_reset(void)
{
    sint32 i;
    for (i = 0; i < MAX_PLAYERS; i++)
    {
        joy_dev[0].mask = 0;
    }
    pad_state = 0;
}

void input_update(void)
{
    sint32 i, j;
    XINPUT_STATE state;
    uint32 mask;
    
    static const int buttons[] = {
        PAD1_UP, PAD1_DOWN, PAD1_LEFT, PAD1_RIGHT,
        PAD1_START, PAD1_SELECT, 0, 0, PAD1_L1, PAD1_R1, 0, 0,
        PAD1_CROSS, PAD1_CIRCLE, PAD1_SQUARE, PAD1_TRIANGLE, PAD1_L2, PAD1_R2 };

    for (i = 0; i < MAX_PLAYERS; i++)
    {
        mask = 0;

        if (joy_dev[i].ready && _XInputGetState && _XInputGetState(i, &state) == ERROR_SUCCESS)
        {
            for (j = 0; j < sizeof(buttons) / sizeof(buttons[0]); j++)
            {
                if (state.Gamepad.wButtons & (1 << j))
                {
                    mask |= buttons[j];
                }
            }

            if (state.Gamepad.bLeftTrigger > XINPUT_GAMEPAD_TRIGGER_THRESHOLD)
            {
                mask |= PAD1_L2;
            }

            if (state.Gamepad.bRightTrigger > XINPUT_GAMEPAD_TRIGGER_THRESHOLD)
            {
                mask |= PAD1_R2;
            }
        }

        joy_dev[i].mask = mask;
    }
}

void app_messages(void);

uint32 input_get_state(void)
{
    uint32 old_state;
    uint32 new_state;

    old_state = pad_state | joy_dev[0].mask | (joy_dev[1].mask << 16);
    
    app_messages();
    input_update();

    new_state = pad_state | joy_dev[0].mask | (joy_dev[1].mask << 16);
    pad_hit_state = new_state & ~old_state;

    return new_state;
}