#include "system.h"

uint16 EMU_VRAM[1024 * 512];
uint32 SCREEN[BUFFER_WIDTH * BUFFER_HEIGHT];

void draw_clear(void)
{
    memset(SCREEN, 0, sizeof(SCREEN));
}

void draw_box(sint32 minX, sint32 minY, sint32 maxX, sint32 maxY, uint32 color)
{
    sint32 i;

    if (minX > maxX)
    {
        i = maxX;
        maxX = minX;
        minX = i;
    }

    if (minY > maxY)
    {
        i = maxY;
        maxY = minY;
        minY = i;
    }

    if (minX < 0)
    {
        minX = 0;
    }

    if (minY < 0)
    {
        minY = 0;
    }

    if (maxX > BUFFER_WIDTH)
    {
        maxX = BUFFER_WIDTH;
    }

    if (maxY > BUFFER_HEIGHT)
    {
        maxY = BUFFER_HEIGHT;
    }

    if (maxX <= minX || maxY <= minY)
        return;

    for (i = minX; i < maxX; i++)
    {
        SCREEN[i + minY * BUFFER_WIDTH] =
        SCREEN[i + (maxY - 1) * BUFFER_WIDTH] = color;
    }

    for (i = minY; i < maxY; i++)
    {
        SCREEN[minX + i * BUFFER_WIDTH] =
        SCREEN[(maxX - 1) + i * BUFFER_WIDTH] = color;
    }
}

void DrawPrim(PRIM *p)
{
    sint32 x = p->x;
    sint32 y = p->y;
    sint32 w = p->w;
    sint32 h = p->h;
    sint32 u = p->u;
    sint32 v = p->v;
    sint32 du = p->du;
    sint32 dv = p->dv;
    uint32 tpage = p->tpage;
    uint32 clut = p->clut;
    uint32 trans = p->trans;

    uint8 index;
    uint16 clut_color;
    uint32 r, g, b;
    uint16 *clut_ptr = EMU_VRAM + (((clut & 0x3F) << 4) + (clut >> 6) * 1024);
    sint32 ix, iy;
    sint32 iu, iv;

    sint32 x0, y0;
    sint32 x1, y1;

    // TODO fix PSX specific
    if (w < 0) {                /* if flipped to X, move u0 */
        if (--u < 0)            /* if u0 < 0, move w instead of u0 */
            u = 0, w--;
    }
    if (h < 0) {                /* if flipped to Y, move v0 */
        if (--v < 0)            /* if v0 < 0, move h instead of v0 */
            v = 0, h--;
    }

    if (u + w > 255) w--;	/* correct W, H */
    if (v + h > 255) h--;

    x0 = x_min(BUFFER_WIDTH  - 1, x_max(0, x_min(x, x + w)));
    y0 = x_min(BUFFER_HEIGHT - 1, x_max(0, x_min(y, y + h)));
    x1 = x_min(BUFFER_WIDTH  - 1, x_max(0, x_max(x, x + w)));
    y1 = x_min(BUFFER_HEIGHT - 1, x_max(0, x_max(y, y + h)));

    if (x0 == x1 || y0 == y1)
        return;

    du <<= 16;
    dv <<= 16;

    du /= w;
    dv /= h;

    for (iy = y0; iy < y1; iy++)
    {
        for (ix = x0; ix < x1; ix++)
        {
            iu = u + (du * (ix - x) >> 16);
            iv = v + (dv * (iy - y) >> 16);

            iu += (tpage & 15) << (6 + 1);
            iv += (tpage & 16) << 4;

            index = ((uint8*)EMU_VRAM)[iu + iv * (1024 * 2)];

            if (index == 0)
                continue;

            clut_color = clut_ptr[index];

            r = (0x1F & clut_color) << 3;
            g = (0x1F & (clut_color >> 5)) << 3;
            b = (0x1F & (clut_color >> 10)) << 3;

            if (trans)
            {
                uint32 scr = SCREEN[ix + iy * BUFFER_WIDTH];
                r += 0xFF & (scr >> 16);
                g += 0xFF & (scr >> 8);
                b += 0xFF & scr;
                
                r >>= 1;
                g >>= 1;
                b >>= 1;
            }

            SCREEN[ix + iy * BUFFER_WIDTH] = b | (g << 8) | (r << 16) | 0xFF000000;// 0xFFFFFFFF;
        }
    }

    //draw_box(x0, y0, x1, y1, 0xFF00FF00);
}

int LoadImagePSX(RECT_PSX *rect, uint32 *p)
{
    uint16 *src = (uint16*)p;
    uint16 *dst = EMU_VRAM + 1024 * rect->y + rect->x;
    sint32 w = rect->w;
    sint32 h = rect->h;
    sint32 y;

    ASSERT(rect->x <= 1024 && rect->x + rect->w <= 1024);
    ASSERT(rect->y <= 512 && rect->y + rect->h <= 512);

    for (y = 0; y < h; y++)
    {
        memcpy(dst, src, w * sizeof(uint16));
        src += w;
        dst += 1024;
    }

#if 0
    {
        FILE *f = fopen("test.raw", "wb");
        fwrite(EMU_VRAM, 1, 1024 * 512 * 2, f);
        fclose(f);
    }
#endif

    return 1;
}