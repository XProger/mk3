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
sint32 wnd_active;

STICKYKEYS sticky_old, sticky_off;

BOOL(WINAPI* _SetProcessDpiAwarenessContext)(HANDLE);  // Win 10
BOOL(WINAPI* _SetProcessDpiAwareness)(int);            // Win 8.1
BOOL(WINAPI* _SetProcessDPIAware)();                   // Win Vista
BOOL(WINAPI* _EnableNonClientDpiScaling)(HWND);        // Win 10

#define GetProcAddr(lib, x) (x = (void*)GetProcAddress(lib, #x + 1))

void enable_hdpi(void)
{
    HMODULE hUser32 = NULL, hShcore = NULL;

    hUser32 = LoadLibrary("User32.dll");
    hShcore = LoadLibrary("Shcore.dll");

    if (hUser32)
    {
        GetProcAddr(hUser32, _SetProcessDpiAwarenessContext);
    }
    
    GetProcAddr(hShcore, _SetProcessDpiAwareness);
    GetProcAddr(hUser32, _SetProcessDPIAware);
    GetProcAddr(hUser32, _EnableNonClientDpiScaling);

    if (_SetProcessDpiAwarenessContext) {
        _SetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE);
    }
    else if (_SetProcessDpiAwareness) {
        _SetProcessDpiAwareness(DPI_AWARENESS_PER_MONITOR_AWARE);
    }
    else if (_SetProcessDPIAware) {
        _SetProcessDPIAware();
    }
}

void sticky_keys(sint32 enable)
{
    if (enable)
    {
        SystemParametersInfo(SPI_SETSTICKYKEYS, sizeof(sticky_old), &sticky_old, 0);
    }
    else
    {
        sticky_old.cbSize = sizeof(sticky_old);
        SystemParametersInfo(SPI_GETSTICKYKEYS, sizeof(sticky_old), &sticky_old, 0);

        sticky_off = sticky_old;
        sticky_off.dwFlags &= ~(SKF_STICKYKEYSON | SKF_HOTKEYACTIVE | SKF_CONFIRMHOTKEY);
        SystemParametersInfo(SPI_SETSTICKYKEYS, sizeof(sticky_off), &sticky_off, 0);
    }
}

void switch_wnd_mode(void)
{
    static WINDOWPLACEMENT pLast;
    DWORD style = GetWindowLong(hWnd, GWL_STYLE);

    if (style & WS_OVERLAPPEDWINDOW)
    {
        MONITORINFO mInfo;
        mInfo.cbSize = sizeof(mInfo);
        if (GetWindowPlacement(hWnd, &pLast) && GetMonitorInfo(MonitorFromWindow(hWnd, MONITOR_DEFAULTTOPRIMARY), &mInfo))
        {
            const RECT* r = &mInfo.rcMonitor;
            SetWindowLong(hWnd, GWL_STYLE, style & ~WS_OVERLAPPEDWINDOW);
            MoveWindow(hWnd, r->left, r->top, r->right - r->left, r->bottom - r->top, FALSE);
        }
    }
    else
    {
        SetWindowLong(hWnd, GWL_STYLE, style | WS_OVERLAPPEDWINDOW);
        SetWindowPlacement(hWnd, &pLast);
    }
}

sint32 app_time(void)
{
    return GetTickCount();
}

LRESULT CALLBACK app_proc(HWND hWnd, uint32 msg, WPARAM wParam, LPARAM lParam)
{
    switch (msg)
    {
        case WM_ACTIVATE:
        {
            input_reset();
            wnd_active = (wParam != WA_INACTIVE);
            return 0;
        }

        case WM_DESTROY:
        {
            PostQuitMessage(0);
            is_quit = 1;
            return 0;
        }

        case WM_SIZE:
        {
            wnd_width = LOWORD(lParam);
            wnd_height = HIWORD(lParam);
            return 0;
        }

        case WM_KEYDOWN:
        case WM_KEYUP:
        case WM_SYSKEYUP:
        case WM_SYSKEYDOWN:
        {
            uint32 btn = 0;

            // Alt + Enter
            if (msg == WM_SYSKEYDOWN && wParam == VK_RETURN)
            {
                switch_wnd_mode();
                return 0;
            }

            // Keyboard input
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
                case 'E'       : btn = PAD1_R1; break; // block
                case 'R'       : btn = PAD1_R2; break; // run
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
            return 0;
        }

        case WM_DEVICECHANGE:
            input_free();
            input_init();
            return 1;

        case MM_WOM_DONE:
            sound_fill();
            return 0;

        case WM_SETCURSOR:
        {
            if (wnd_active && (LOWORD(lParam) == HTCLIENT))
            {
                SetCursor(NULL);
                return TRUE;
            }
            break; // DefWindowProc
        }

        case WM_NCCREATE:
        {
            if (_EnableNonClientDpiScaling) {
                _EnableNonClientDpiScaling(hWnd);
            }
            break; // DefWindowProc
        }

        case WM_SYSCOMMAND:
        {
            switch (wParam)
            {
                case SC_SCREENSAVE:
                case SC_MONITORPOWER:
                case SC_KEYMENU:
                    return 0;
            }
            break; // DefWindowProc
        }
    }

    return DefWindowProc(hWnd, msg, wParam, lParam);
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
void test(){}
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

    sticky_keys(0);
    enable_hdpi();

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

    sticky_keys(1);

    return 0;
}