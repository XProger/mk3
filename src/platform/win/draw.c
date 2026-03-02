#include "system.h"

uint32 SCREEN[BUFFER_WIDTH * BUFFER_HEIGHT];

void draw_clear(uint16 color)
{
    uint32 i, color32;
    uint8 r, g, b;

    if (color == 0)
    {
        memset(SCREEN, 0, sizeof(SCREEN));
    }
    else
    {
        r = 0x1F & (color);
        g = 0x1F & (color >> 5);
        b = 0x1F & (color >> 10);

        r <<= 3;
        g <<= 3;
        b <<= 3;

        color32 = b | (g << 8) | (r << 16) | 0xFF000000;

        for (i = 0; i < BUFFER_WIDTH * BUFFER_HEIGHT; i++)
        {
            SCREEN[i] = color32;
        }
    }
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

#define PACK_EOL            0
#define PACK_LITERAL        1
#define PACK_TRANSPARENT    2
#define PACK_REPEAT         3

#define GET_PLUT4(value, result) {\
    uint16 plut_color = plut[(value)];\
    uint8 r = 0x1F & (plut_color);\
    uint8 g = 0x1F & (plut_color >> 5);\
    uint8 b = 0x1F & (plut_color >> 10);\
    r <<= 3;\
    g <<= 3;\
    b <<= 3;\
    result = r | (g << 8) | (b << 16) | 0xFF000000;\
}

#define GET_PLUT_COLOR(value, plut, result) {\
    uint8 index = (value) & 31;\
    uint8 shade = ((value) >> 5) + 1;\
    uint16 plut_color = plut[index];\
    uint8 r = 0x1F & (plut_color);\
    uint8 g = 0x1F & (plut_color >> 5);\
    uint8 b = 0x1F & (plut_color >> 10);\
    r = (r * shade / 8) << 3;\
    g = (g * shade / 8) << 3;\
    b = (b * shade / 8) << 3;\
    result = r | (g << 8) | (b << 16) | 0xFF000000;\
}

#define SET_PIXEL(x, y, color)\
    if ((x) >= 0 && (x) < BUFFER_WIDTH && (y) >= 0 && (y) < BUFFER_HEIGHT) { \
        SCREEN[(x) + (y) * BUFFER_WIDTH] = color;                            \
    }

#define PUT_PIXEL(x, y, ix, iy, w, h, sx, sy, flags, rot, color) {          \
    sint32 px, py;                                                          \
    switch (rot) {                                                          \
        case 1:  px = iy;           py = (w - 1 - ix);  break; /* 90  */    \
        case 2:  px = (w - 1 - ix); py = (h - 1 - iy);  break; /* 180 */    \
        case 3:  px = (h - 1 - iy); py = ix;            break; /* 270 */    \
        default: px = ix;           py = iy;            break; /* 0   */    \
    }                                                                       \
    if (flags & PRIM_FLAG_FLIPH) px = -px;                                  \
    if (flags & PRIM_FLAG_FLIPV) py = -py;                                  \
    px = px * sx >> 8;                                                      \
    py = py * sy >> 8;                                                      \
    px += x;                                                                \
    py += y;                                                                \
    SET_PIXEL(px, py, color);                                               \
}

void DrawGlyph(PRIM *p)
{
    sint32 x = p->x;        // glyph screen x
    sint32 y = p->y;        // glyph screen y
    sint32 ox = p->sx;      // glyph x offset
    sint32 oy = p->sy;      // glyph y offset
    uint8 *src = p->image;  // 4bpp non-compressed
    uint16 *plut = p->clut; // 16 colors
    uint8 n1, n2;

    sint32 ix, iy;
    sint32 src_w, w, h, scale_x, scale_n;
    uint32 color;
    uint8 *ptr;

    // goto glyph xy
    src_w = ((uint16*)src)[0] / 2; // width in bytes
    src += 4 + oy * src_w + ox / 2;

    // get glyph wh
    w = p->flags & 0xFF;
    h = (p->flags >> 8) & 0xFF;

    if (p->flags & PRIM_FLAG_BAR)
    {
        scale_x = w;
    }
    else
    {
        scale_x = 0;
    }

    for (iy = y; iy < y + h; iy++)
    {
        if (iy >= 0)
        {
            if (iy >= BUFFER_HEIGHT)
                break;

            ix = 0;
            ptr = src;
            if (ox & 1) // odd x offset
            {
                n2 = (*ptr++) & 0xF;
                if (n2)
                {
                    GET_PLUT4(n2, color);
                    SET_PIXEL(x + 0, iy, color);
                }
                ix += 1;
            }

            scale_n = 0;
            while (ix < w)
            {
                if (scale_n == 0)
                {
                    scale_n = scale_x;
                    n1 = *ptr++;
                    n2 = n1 & 0xF;
                    n1 = n1 >> 4;
                }
                else
                {
                    scale_n--;
                }

                if (n1)
                {
                    GET_PLUT4(n1, color);
                    SET_PIXEL(x + ix, iy, color);
                }
                ix++;

                if (ix < w)
                {
                    if (n2)
                    {
                        GET_PLUT4(n2, color);
                        SET_PIXEL(x + ix, iy, color);
                    }
                    ix++;
                }
            }
        }
        src += src_w;
    }
}

void DrawPrim(PRIM *p)
{
    sint32 x = p->x;
    sint32 y = p->y;
    sint32 sx = p->sx;
    sint32 sy = p->sy;
    uint8 *src = p->image;
    uint16 *plut = p->clut;
    uint32 flags = p->flags;
    sint32 ix, iy, skew;

    sint32 w, h, cw, ch, rot;
    sint32 code;
    sint32 count;
    uint32 color;

    if (!src)
        return;

    ASSERT((flags & PRIM_FLAG_FLIPV) == 0); // Now you must implement it :)

    w = ((uint16*)src)[0];
    h = ((uint16*)src)[1];
    cw = (w >> 10) & 0x0F;
    ch = (h >> 10) & 0x0F;
    rot = h >> 14;
    w &= 0x3FF;
    h &= 0x3FF;
    src += 4;

    if (flags & PRIM_FLAG_FLOOR)
    {
        skew = sx;
        sx = sy;
    }
    else
    {
        skew = 0;
    }

    if (w <= 0 || w > 960 || h <= 0 || h > 512)
    {
        printf("bad image\n");
        return;
    }

    iy = 0;
    while (iy < h)
    {
        uint8 *next = src + (((src[0] << 8) | src[1]) + 2) * 4;
        src += 2;

        ix = 0;
        while (1)
        {
            code = (*src >> 6);
            count = (*src & 63) + 1;
            src++;

            if (code == PACK_EOL)
            {
                src = next;
                iy++;
                break;
            }
            else if (code == PACK_LITERAL)
            {
                while (count--)
                {
                    GET_PLUT_COLOR(*src, plut, color);
                    PUT_PIXEL(x, y, ix + (skew * iy >> 16), iy, w, h, sx, sy, flags, rot, color);
                    src++;
                    ix++;
                }
            }
            else if (code == PACK_TRANSPARENT)
            {
                ix += count;
            }
            else if (code == PACK_REPEAT)
            {
                GET_PLUT_COLOR(*src, plut, color);
                src++;

                while (count--)
                {
                    PUT_PIXEL(x, y, ix + (skew * iy >> 16), iy, w, h, sx, sy, flags, rot, color);
                    ix++;
                }
            }
        }
    }

    {
        //sint32 x0 = x_min(BUFFER_WIDTH  - 1, x_max(0, x_min(x, x + w)));
        //sint32 y0 = x_min(BUFFER_HEIGHT - 1, x_max(0, x_min(y, y + h)));
        //sint32 x1 = x_min(BUFFER_WIDTH  - 1, x_max(0, x_max(x, x + w)));
        //sint32 y1 = x_min(BUFFER_HEIGHT - 1, x_max(0, x_max(y, y + h)));
        //draw_box(x0, y0, x1, y1, 0xFF00FF00);
    }
}
