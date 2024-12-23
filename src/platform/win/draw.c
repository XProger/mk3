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

    minX += cdb->draw.ofs[0];
    maxX += cdb->draw.ofs[0];
    minY += cdb->draw.ofs[1];
    maxY += cdb->draw.ofs[1];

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

void draw_sprite_slow(sint32 x0, sint32 y0, sint32 x1, sint32 y1, sint32 u0, sint32 v0, sint32 u1, sint32 v1, uint32 color, uint32 tpage, uint32 clut)
{
    sint32 x, y;
    uint8 index;
    uint16 clut_color;
    uint8 r, g, b;
    sint32 u, v;
    uint16 *clut_ptr = EMU_VRAM + (((clut & 0x3F) << 4) + (clut >> 6) * 1024);

    for (y = y0; y < y1; y++)
    {
        for (x = x0; x < x1; x++)
        {
            if (x >= 0 && y >= 0 && x < BUFFER_WIDTH && y < BUFFER_HEIGHT)
            {
                u = u0 + (u1 - u0) * (x - x0) / (x1 - x0);
                v = v0 + (v1 - v0) * (y - y0) / (y1 - y0);

                u += (tpage & 15) << (6 + 1);
                v += (tpage & 16) << 4;

                index = ((uint8*)EMU_VRAM)[u + v * (1024 * 2)];

                if (index == 0)
                    continue;

                clut_color = clut_ptr[index];

                r = (0x1F & clut_color) << 3;
                g = (0x1F & (clut_color >> 5)) << 3;
                b = (0x1F & (clut_color >> 10)) << 3;

                //SCREEN[x + y * BUFFER_WIDTH] = index | (index << 8) | (index << 16) | 0xFF000000;// 0xFFFFFFFF;
                SCREEN[x + y * BUFFER_WIDTH] = b | (g << 8) | (r << 16) | 0xFF000000;// 0xFFFFFFFF;
            }
        }
    }
}

void draw_sprite_fast(sint32 x0, sint32 y0, sint32 x1, sint32 y1, sint32 u0, sint32 v0, sint32 u1, sint32 v1, uint32 color, uint32 tpage, uint32 clut)
{
    // TODO optimize
    draw_sprite_slow(x0, y0, x1, y1, u0, v0, u1, v1, color, tpage, clut);
}

void draw_sprite(sint32 x0, sint32 y0, sint32 x1, sint32 y1, sint32 u0, sint32 v0, sint32 u1, sint32 v1, uint32 color, uint32 tpage, uint32 clut)
{
    if (x1 - x0 == abs(u1 - u0) && y1 - y0 == abs(v1 - v0))
    {
        draw_sprite_fast(x0, y0, x1, y1, u0, v0, u1, v1, color, tpage, clut);
    }
    else
    {
        draw_sprite_slow(x0, y0, x1, y1, u0, v0, u1, v1, color, tpage, clut);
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