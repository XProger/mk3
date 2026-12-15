#include "system.h"
#include "mkbkgd.h"
#include "mkopt.h"
#include "mkfile.h"
#include "mkos.h"
#include "mkgame.h"
#include "mkinit.h"

sint32 frame, last_frame;

typedef struct {
    uint32 ccb_Flags;
    void *ccb_NextPtr;
    void *ccb_SourcePtr;
    uint16 *ccb_PLUTPtr;
    sint32 ccb_XPos;
    sint32 ccb_YPos;
    sint32 ccb_HDX;
    sint32 ccb_HDY;
    sint32 ccb_VDX;
    sint32 ccb_VDY;
    sint32 ccb_HDDX;
    sint32 ccb_HDDY;
    uint32 ccb_PIXC;
    uint32 ccb_PRE0;
    uint32 ccb_PRE1;
} Sprite;

void sound_init(void) {}
void input_init(void) {}

ScreenContext context;

Item irqVBL;
Item irqVRAM;
Item irqTimer;

sint32 fps_frame;
sint32 fps_time;
sint32 fps;

IOInfo clearInfo = {
    FLASHWRITE_CMD, IO_QUICK, 0, 0, -1, 0, 0,
    { NULL, 0 },
    { NULL, 320 * 240 * 2 }
};

#define MAX_SPRITES 128
Sprite sprites[MAX_SPRITES];
Sprite *sprite_last;
uint16 *plut_prev;

sint32 frame_index;

uint8 *DRAM, *VRAM;

void mem_init(void)
{
    MemInfo memInfoVRAM;
    AvailMem(&memInfoVRAM, MEMTYPE_DRAM);
    printf("DRAM: %dk\n", (int)memInfoVRAM.minfo_SysFree / 1024);
    AvailMem(&memInfoVRAM, MEMTYPE_VRAM);
    printf("VRAM: %dk\n", ((int)memInfoVRAM.minfo_SysFree - VRAM_HEAP_SIZE) / 1024);

    if (VRAM_HEAP_SIZE > memInfoVRAM.minfo_SysFree)
    {
        printf("! OUT OF VRAM !");
    }

    //DRAM = (uint8*)AllocMem(16 * 1024, MEMTYPE_DRAM);
    VRAM = (uint8*)AllocMem(memInfoVRAM.minfo_SysFree, MEMTYPE_VRAM); // reserve all VRAM just in case

    printf("VRAM addr: %p\n", (uint32)VRAM);
}

sint32 app_time(void)
{
    return GetMSecTime(irqTimer);
}

void app_init(void)
{
    sint32 i;

    OpenGraphicsFolio();
    InitEventUtility(2, 0, LC_Observer);
    CreateBasicDisplay(&context, DI_TYPE_DEFAULT, 2);

    for (i = 0; i < 2; i++)
    {
        SetCEControl(context.sc_BitmapItems[i], 0xFFFFFFFF, ASCALL);
        DisableHAVG(context.sc_BitmapItems[i]);
        DisableVAVG(context.sc_BitmapItems[i]);
    }

    irqVBL = GetVBLIOReq();
    irqVRAM = GetVRAMIOReq();
    irqTimer = GetTimerIOReq();

    mem_init();

    sprite_last = sprites;
}

void app_fread(const char *name, sint32 sync, void *buf)
{
    Stream* fs;
    sint32 size;

    printf("Load: %s\n", name);

    fs = OpenDiskStream((char*)name, 2048);
    if (!fs)
    {
        printf("failed to open file %s\n", name);
        return;
    }
    size = fs->st_FileLength;

    // TODO (sync & ASYNC_LOAD) process_sleep(1)
    // TODO FATAL_LOAD

    if (ReadDiskStream(fs, buf, size) < 0)
    {
        printf("failed to read file %s\n", name);
        return;
    }

    CloseDiskStream(fs);

    ovl_last = (OVL_HEADER*)((uint8*)buf + size - sizeof(OVL_HEADER));
    ovl_last_start = buf;
    //printf("done fread %d\n", size);
}

void app_messages(void)
{
    // nothing to do
}

void app_blit(void)
{
    static sint32 last_time = 0;
    sint32 time;

    time = app_time();

    // clear
    WaitIO(irqVBL);
    clearInfo.ioi_Recv.iob_Buffer = context.sc_Bitmaps[context.sc_CurrentScreen]->bm_Buffer;
    SendIO(irqVRAM, &clearInfo);

    PROFILE_BEGIN(dbg_draw);
    if (sprite_last != sprites)
    {
        sprite_last[-1].ccb_Flags |= CCB_LAST;
        sprite_last[-1].ccb_NextPtr = NULL;
        DrawScreenCels(context.sc_ScreenItems[context.sc_CurrentScreen], (CCB*)sprites);
        sprite_last = sprites;
        plut_prev = NULL;
    }
    PROFILE_END(dbg_draw);

    #if 1
    {
        #define PRINT(n,x)\
            sprintf(buf, "%s %d", n, (int)x);\
            con.gc_PenX = 32;\
            con.gc_PenY += 12;\
            DrawText8(&con, context.sc_BitmapItems[context.sc_CurrentScreen], (uint8*)buf)

        char buf[64];
        sint32 stat;
        GrafCon con;
        con.gc_PenX = 32;
        con.gc_PenY = 32;
        //PROFILE_BEGIN(stat);
        //PRINT("fps ", fps);
        //PRINT("time", time - last_time);
        //PRINT("proc", dbg_proc);
        //PRINT("ctrl", dbg_ctrl);
        PRINT("prim", dbg_prim);
        //PRINT("sort", dbg_sort);
        PRINT("draw", dbg_draw);
        //PRINT("wait", dbg_wait);
        //PRINT("full", dbg_full);
        //PROFILE_END(stat);
        //PRINT("stat", stat);
    }
    #endif

    last_time = time;

    DisplayScreen(context.sc_ScreenItems[context.sc_CurrentScreen], NULL);
    context.sc_CurrentScreen ^= 1;

    WaitVBLDefer(irqVBL, 1);

    {
        sint32 time = GetMSecTime(irqTimer);
        fps_frame++;
        if (time >= fps_time)
        {
            fps = fps_frame;
            fps_frame = 0;
            fps_time = time + 1000;
        }
    }
}

void app_sync(void)
{
    // no need?
    //while ((frame = timer_get_frame()) == last_frame) // wait for the next frame
    //{
    //    WaitVBL(irqVBL, 1);
    //}
    //last_frame = frame;
}

int main(int argc, char **argv)
{
    app_init();

    while (VRAM != vram_heap)
    {
        char buf[128];
        GrafCon con;
        con.gc_PenX = 32;
        con.gc_PenY = 32;
        sprintf(buf, "Bad VRAM address (0x%p)\n", VRAM);
        DrawText8(&con, context.sc_BitmapItems[context.sc_CurrentScreen], (uint8*)buf);
        DisplayScreen(context.sc_ScreenItems[context.sc_CurrentScreen], NULL);
        context.sc_CurrentScreen ^= 1;
        WaitVBL(irqVBL, 1);
        clearInfo.ioi_Recv.iob_Buffer = context.sc_Bitmaps[context.sc_CurrentScreen]->bm_Buffer;
        SendIO(irqVRAM, &clearInfo);
    }

    sound_init();
    input_init();

    //frame = timer_get_frame();
    //last_frame = frame - 1;

    mkinit();

    return 0;
}

#define MAX_PLAYERS 2

uint32 joy_state[MAX_PLAYERS];

uint32 input_get_state(void)
{
    uint32 i, mask, state;
    ControlPadEventData event;

    pad_hit_state = 0;

    for (i = 0; i < 2; i++)
    {
        if (!GetControlPad(i + 1, 0, &event))
            continue;

        state = 0;
        mask = event.cped_ButtonBits;

        if (mask & ControlDown)
        {
            state |= PAD1_DOWN;
        }

        if (mask & ControlUp)
        {
            state |= PAD1_UP;
        }

        if (mask & ControlRight)
        {
            state |= PAD1_RIGHT;
        }

        if (mask & ControlLeft)
        {
            state |= PAD1_LEFT;
        }

        if (mask & ControlA)
        {
            state |= PAD1_CROSS;    // LP
        }

        if (mask & ControlB)
        {
            if (mask & ControlA)
            {
                state |= PAD1_SQUARE;   // HP
            }
            else if (mask & ControlC)
            {
                state |= PAD1_TRIANGLE; // HK
            }
            else
            {
                state |= PAD1_R1;       // BLOCK
            }
        }

        if (mask & ControlC)
        {
            state |= PAD1_CIRCLE; // LK
        }

        if (mask & ControlX)
        {
            state |= PAD1_START;  // START
        }

        if (mask & ControlStart)
        {
            state |= PAD1_R2; // RUN
        }

        if (mask & ControlRightShift)
        {
            state |= PAD1_TRIANGLE; // HK
        }

        if (mask & ControlLeftShift)
        {
            state |= PAD1_SQUARE;   // HP
        }

        pad_hit_state |= (state & ~joy_state[i]) << (i * 16);
        joy_state[i] = state;
    }

	return joy_state[0] | (joy_state[1] << 16);
}

void sample_play(void *data, sint32 pitch, sint32 volume, sint32 pan)
{
	//
}

void sample_stopall(void)
{
	//
}

void draw_clear(uint16 color)
{
    uint32 value;
    uint8 r, g, b;

    r = 0x1F & (color);
    g = 0x1F & (color >> 5);
    b = 0x1F & (color >> 10);
    value = b | (g << 5) | (r << 10);

    clearInfo.ioi_Offset = value | (value << 16);
}

void draw_box(sint32 minX, sint32 minY, sint32 maxX, sint32 maxY, uint32 color)
{
	//
}

void test(void)
{
    return;
    while (1)
    {
        sprite_last = sprites;





        app_blit();
    }
}

void DrawGlyph(PRIM *p)
{
    Sprite *sprite;
    uint32 w, h;
    uint8 *src = p->image;
    uint16 *plut = p->clut;
    uint32 woffset, skipx, scale_x;
    uint32 flags;
    if (f_pause) return;
    woffset = ((uint16*)src)[0] >> 3; // bitmap pitch in 32-bit words
    skipx = p->sx & 7;

    w = p->flags & 0xFF;
    h = (p->flags >> 8) & 0xFF;

    if (p->flags & PRIM_FLAG_BAR)
    {
        scale_x = w;
        w = 1;
    }
    else
    {
        scale_x = 1;
    }

    flags =
        CCB_NPABS |
        CCB_SPABS |
        CCB_PPABS |
        CCB_LDSIZE |
        CCB_LDPRS |
        CCB_LDPPMP |
        CCB_CCBPRE |
        CCB_YOXY |
        CCB_ACSC |
        CCB_ALSC |
        CCB_ACW |
        CCB_ACCW |
        CCB_ACE;

    sprite = sprite_last++;

    if (plut_prev != plut)
    {
        plut_prev = plut;
        flags |= CCB_LDPLUT;
        sprite->ccb_PLUTPtr = plut;
    }

    sprite->ccb_Flags = flags;
    sprite->ccb_SourcePtr = (uint32*)src + 1 + (p->sx >> 3) + p->sy * woffset;
    sprite->ccb_NextPtr = sprite + 1;
    sprite->ccb_XPos = p->x << 16;
    sprite->ccb_YPos = p->y << 16;
    sprite->ccb_HDX = scale_x << 20;
    sprite->ccb_HDY = 0;
    sprite->ccb_VDX = 0;
    sprite->ccb_VDY = 1 << 16;
    sprite->ccb_HDDX = 0;
    sprite->ccb_HDDY = 0;
    sprite->ccb_PIXC = PPMPC_MF_8 | PPMPC_SF_8;
    sprite->ccb_PRE0 = ((h - PRE0_VCNT_PREFETCH) << PRE0_VCNT_SHIFT) | PRE0_BPP_4 | (skipx << PRE0_SKIPX_SHIFT);
    sprite->ccb_PRE1 = ((w + skipx - PRE1_TLHPCNT_PREFETCH) << PRE1_TLHPCNT_SHIFT) | PRE1_TLLSB_PDC0 | ((woffset - PRE1_WOFFSET_PREFETCH) << PRE1_WOFFSET8_SHIFT);
}

void DrawPrim(PRIM *p)
{
    Sprite *sprite;
    uint32 w, h, pre0, rot, sx, sy, skew;
    uint32 flags;
    uint8 *src = p->image;
    uint16 *plut = p->clut;
    if (f_pause) return;
    if (!src)
        return;

    sx = p->sx;
    sy = p->sy;

    w = ((uint16*)src)[0];
    h = ((uint16*)src)[1];
    //cw = (w >> 10) & 0x0F;
    //ch = (h >> 10) & 0x0F;
    rot = h >> 14;
    w &= 0x3FF;
    h &= 0x3FF;
    pre0 = ((h - PRE0_VCNT_PREFETCH) << PRE0_VCNT_SHIFT) | PRE0_BPP_8 | PRE0_BGND;
    src += 4;

    if (p->flags & PRIM_FLAG_FLOOR)
    {
        skew = sx;
        sx = sy;
    }
    else
    {
        skew = 0;
    }

    flags =
        CCB_NPABS |
        CCB_SPABS |
        CCB_PPABS |
        CCB_LDSIZE |
        CCB_LDPRS |
        CCB_LDPPMP |
        CCB_CCBPRE |
        CCB_PACKED |
        CCB_YOXY |
        CCB_ACSC |
        CCB_ALSC |
        CCB_ACW |
        CCB_ACCW |
        CCB_ACE;

    sprite = sprite_last++;

    if (plut_prev != plut)
    {
        plut_prev = plut;
        flags |= CCB_LDPLUT;
        sprite->ccb_PLUTPtr = plut;
    }

    sprite->ccb_Flags = flags;
    sprite->ccb_SourcePtr = src;
    sprite->ccb_NextPtr = sprite + 1;

    if (sx != 0x100 || sy != 0x100)
    {
        if (rot & 1)
        {
            w = w * sy >> 8;
            h = h * sx >> 8;
        }
        else
        {
            w = w * sx >> 8;
            h = h * sy >> 8;
        }
    }

    switch (rot)
    {
        case 0:
            if (p->flags & PRIM_FLAG_FLIPH)
            {
                sprite->ccb_XPos = (p->x + 1) << 16; // diff
                sprite->ccb_YPos = p->y << 16;
                sprite->ccb_HDX = -(1 << 20); // diff
                sprite->ccb_HDY = 0;
                sprite->ccb_VDX = skew; // << 16 already
                sprite->ccb_VDY = 1 << 16;
            }
            else
            {
                sprite->ccb_XPos = p->x << 16;
                sprite->ccb_YPos = p->y << 16;
                sprite->ccb_HDX = 1 << 20;
                sprite->ccb_HDY = 0;
                sprite->ccb_VDX = skew; // << 16 already
                sprite->ccb_VDY = 1 << 16;
            }
            break;
        case 1:
            if (p->flags & PRIM_FLAG_FLIPH)
            {
                sprite->ccb_XPos = (p->x + 1) << 16; // diff
                sprite->ccb_YPos = (p->y + w) << 16;
                sprite->ccb_HDX = 0;
                sprite->ccb_HDY = -(1 << 20);
                sprite->ccb_VDX = -(1 << 16); // diff
                sprite->ccb_VDY = 0;
            }
            else
            {
                sprite->ccb_XPos = p->x << 16;
                sprite->ccb_YPos = (p->y + w) << 16;
                sprite->ccb_HDX = 0;
                sprite->ccb_HDY = -(1 << 20);
                sprite->ccb_VDX = 1 << 16;
                sprite->ccb_VDY = 0;
            }
            break;
        case 2:
            if (p->flags & PRIM_FLAG_FLIPH)
            {
                sprite->ccb_XPos = (p->x - w + 1) << 16; // diff
                sprite->ccb_YPos = (p->y + h) << 16;
                sprite->ccb_HDX = (1 << 20); // diff
                sprite->ccb_HDY = 0;
                sprite->ccb_VDX = 0;
                sprite->ccb_VDY = -(1 << 16);
            }
            else
            {
                sprite->ccb_XPos = (p->x + w) << 16;
                sprite->ccb_YPos = (p->y + h) << 16;
                sprite->ccb_HDX = -(1 << 20);
                sprite->ccb_HDY = 0;
                sprite->ccb_VDX = 0;
                sprite->ccb_VDY = -(1 << 16);
            }
            break;
        case 3:
            if (p->flags & PRIM_FLAG_FLIPH)
            {
                sprite->ccb_XPos = (p->x - h + 1) << 16; // diff
                sprite->ccb_YPos = p->y << 16;
                sprite->ccb_HDX = 0;
                sprite->ccb_HDY = 1 << 20;
                sprite->ccb_VDX = (1 << 16); // diff
                sprite->ccb_VDY = 0;
            }
            else
            {
                sprite->ccb_XPos = (p->x + h) << 16;
                sprite->ccb_YPos = p->y << 16;
                sprite->ccb_HDX = 0;
                sprite->ccb_HDY = 1 << 20;
                sprite->ccb_VDX = -(1 << 16);
                sprite->ccb_VDY = 0;
            }
            break;
    }

    if (sx != 0x100 || sy != 0x100)
    {
        if (rot & 1)
        {
            sprite->ccb_HDY = (sprite->ccb_HDY >> 8) * sy;
            sprite->ccb_VDX = (sprite->ccb_VDX >> 8) * sx;
        }
        else
        {
            sprite->ccb_HDX = (sprite->ccb_HDX >> 8) * sx;
            sprite->ccb_VDY = (sprite->ccb_VDY >> 8) * sy;
        }
    }

    sprite->ccb_HDDX = 0;
    sprite->ccb_HDDY = 0;
    if (p->flags & PRIM_FLAG_TRANS) // shadow blending
    {
        sprite->ccb_PIXC = PPMPC_1S_CFBD | PPMPC_SF_8 | PPMPC_2S_PDC | (3 << PPMPC_MF_SHIFT);
    }
    else
    {
        sprite->ccb_PIXC = (PPMPC_MF_8 | PPMPC_SF_8 | PPMPC_MS_PIN) | ((PPMPC_1S_CFBD | PPMPC_SF_8 | PPMPC_2S_PDC | (7 << PPMPC_MF_SHIFT)) << 16);
    }
    sprite->ccb_PRE0 = pre0;
    sprite->ccb_PRE1 = 0;
}
