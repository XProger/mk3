#include "system.h"
#include "mkbkgd.h"
#include "mkopt.h"
#include "mkfile.h"
#include "mkos.h"
#include "mkgame.h"
#include "mkinit.h"

#include <windows.h>

//********************
HWND hWnd;
HDC hDC;

sint32 frame, last_frame;

extern sint32 is_quit;
extern uint32 SCREEN[BUFFER_WIDTH * BUFFER_HEIGHT];

// app
#define WND_SCALE 3
#define WND_WIDTH (BUFFER_WIDTH * WND_SCALE)
#define WND_HEIGHT (BUFFER_HEIGHT * WND_SCALE)

sint32 wnd_width = WND_WIDTH;
sint32 wnd_height = WND_HEIGHT;

LRESULT CALLBACK app_proc(HWND hWnd, uint32 msg, WPARAM wParam, LPARAM lParam)
{
    switch (msg)
    {
        case WM_ACTIVATE:
        {
            input_reset();
            break;
        }

        case WM_DESTROY:
        {
            PostQuitMessage(0);
            is_quit = 1;
            break;
        }

        case WM_SIZE:
        {
            wnd_width = LOWORD(lParam);
            wnd_height = HIWORD(lParam);
            break;
        }

        case WM_KEYDOWN:
        case WM_KEYUP:
        case WM_SYSKEYUP:
        case WM_SYSKEYDOWN:
        {
            uint32 btn = 0;
            switch (wParam)
            {
                case VK_RIGHT  : btn = PAD1_RIGHT; break;
                case VK_LEFT   : btn = PAD1_LEFT; break;
                case VK_DOWN   : btn = PAD1_DOWN; break;
                case VK_UP     : btn = PAD1_UP; break;
                case VK_RETURN : btn = PAD1_START; break; 
                case VK_SPACE  : btn = PAD1_SELECT; break;
                case 'X'       : btn = PAD1_CIRCLE; break; // lp
                case 'A'       : btn = PAD1_SQUARE; break; // hp
                case 'Z'       : btn = PAD1_CROSS; break; // lk
                case 'S'       : btn = PAD1_TRIANGLE; break; // hk
                case 'Q'       : btn = PAD1_L1; break; // block
                case 'W'       : btn = PAD1_L2; break; // run
            // TODO player 2 keys
                case VK_BACK   : btn = PAD2_START; break;
                case 'P'       : btn = PAD2_CROSS; break;
                case 'H'       : btn = PAD2_LEFT; break;
                case 'L'       : btn = PAD2_RIGHT; break;
                case 'K'       : btn = PAD2_UP; break;
                case 'J'       : btn = PAD2_DOWN; break;


            // cheats
                case VK_F1:
                    p1_bar = 0;
                    break;
                case VK_F2:
                    p2_bar = 0;
                    break;
            }

            if (msg != WM_KEYUP && msg != WM_SYSKEYUP) {
                pad_state |= btn;
            } else {
                pad_state &= ~btn;
            }

            break;
        }

        case WM_DEVICECHANGE:
            input_free();
            input_init();
            return 1;

        case MM_WOM_DONE:
            sound_fill();
            break;

        default :
            return DefWindowProc(hWnd, msg, wParam, lParam);
    }
    return 0;
}

void app_fread(const char *name, sint32 sync, void *buf)
{
    sint32 size;
    FILE *f;

    Log("Load: %s\n", name);

    f = fopen(name, "rb");
    ASSERT(f);
    fseek(f, 0, SEEK_END);
    size = (sint32)ftell(f);
    fseek(f, 0, SEEK_SET);

    // TODO (sync & ASYNC_LOAD) process_sleep(1)

    if (sync & FATAL_LOAD)
    {
        buf = COMPUTE_ADDR(buf, -size);                         // set dest ptr back length
        buf = (void*)((intptr_t)buf - ((intptr_t)buf & 0x3));   // make sure we are uint32 aligned
        finish_heap_ptr = buf;                                  // set finish to correct position
    }

    fread(buf, 1, size, f);
    fclose(f);

    ovl_last = (OVL_HEADER*)((uint8*)buf + size - sizeof(OVL_HEADER));
    ovl_last_start = buf;
}

void app_messages(void)
{
    MSG msg;
    while (PeekMessage(&msg, 0, 0, 0, PM_REMOVE))
    {
        TranslateMessage(&msg);
        DispatchMessage(&msg);
    }
}

void app_blit(void)
{
    static const BITMAPINFO bmi = { sizeof(BITMAPINFOHEADER), BUFFER_WIDTH, -BUFFER_HEIGHT, 1, 32, BI_RGB, 0, 0, 0, 0, 0 };
    sint32 x, w, h;

    h = wnd_height;
    w = h * BUFFER_WIDTH / BUFFER_HEIGHT;
    x = (wnd_width - w) / 2;

    StretchDIBits(hDC, x, 0, w, h, 0, 0, BUFFER_WIDTH, BUFFER_HEIGHT, SCREEN, &bmi, DIB_RGB_COLORS, SRCCOPY);
}

void app_sync(void)
{
    while ((frame = timer_get_frame()) == last_frame) // wait for the next frame
    {
        Sleep(1);
    }
    last_frame = frame;
}

int main(int argc, char **argv)
{
    int wx, wy;
    WNDCLASSEX wcex;
    RECT r = { 0, 0, wnd_width, wnd_height };

    AdjustWindowRect(&r, WS_OVERLAPPEDWINDOW, 0);
    wx = (GetSystemMetrics(SM_CXSCREEN) - (r.right - r.left)) / 2;
    wy = (GetSystemMetrics(SM_CYSCREEN) - (r.bottom - r.top)) / 2;

    memset(&wcex, 0, sizeof(wcex));
    wcex.cbSize         = sizeof(WNDCLASSEX);
    wcex.style          = CS_HREDRAW | CS_VREDRAW;
    wcex.hInstance      = GetModuleHandle(NULL);
    wcex.hIcon          = LoadIcon(wcex.hInstance, "MAINICON");
    wcex.hCursor        = LoadCursor(NULL, IDC_ARROW);
    wcex.hbrBackground  = (HBRUSH)GetStockObject(BLACK_BRUSH);
    wcex.lpszClassName  = "MK3";
    wcex.hIconSm        = wcex.hIcon;
    wcex.lpfnWndProc    = &app_proc;
    RegisterClassEx(&wcex);

    hWnd = CreateWindow("MK3", "Mortal Kombat 3", WS_OVERLAPPEDWINDOW, wx + r.left, wy + r.top, r.right - r.left, r.bottom - r.top, 0, 0, wcex.hInstance, 0);
    hDC = GetDC(hWnd);

    ShowWindow(hWnd, SW_SHOWDEFAULT);

    sound_init();
    input_init();
    timer_init();

    frame = timer_get_frame();
    last_frame = frame - 1;

    mkinit();

    return 0;
}