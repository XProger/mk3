#include <windows.h>
#include "system.h"

#define SND_SAMPLES     (2352 * 2)
#define SND_OUTPUT_FREQ 44100
#define SND_CHANNELS    2

extern HWND hWnd;

sint16 sound_buffer[2 * SND_CHANNELS * SND_SAMPLES];
HWAVEOUT wout;
WAVEHDR wbuf[2];
uint32 cur_wbuf = 0;

static const WAVEFORMATEX wfmt = {
    WAVE_FORMAT_PCM,
    SND_CHANNELS,
    SND_OUTPUT_FREQ,
    sizeof(sound_buffer[0]) * SND_OUTPUT_FREQ * SND_CHANNELS,
    sizeof(sound_buffer[0]) * SND_CHANNELS,
    sizeof(sound_buffer[0]) * 8,
    sizeof(wfmt)
};

#define MAX_CHANNELS    24
#define PITCH_SHIFT     16
#define VOLUME_SHIFT    7
#define PAN_SHIFT       6
#define VAG_BLOCK_END   (28 << PITCH_SHIFT)

typedef struct
{
    sint32 pos;
    uint8 *data;
    sint32 end;
    sint32 pitch;
    sint32 volL, volR;
    sint32 s1, s2;
    sint32 blockPos;
    sint16 block[VAG_BLOCK_END >> PITCH_SHIFT];
} CHANNEL;

CHANNEL channels[MAX_CHANNELS];

void sample_play(void *data, sint32 pitch, sint32 volume, sint32 pan)
{
    sint32 i;
    CHANNEL *ch = channels;

    for (i = 0; i < MAX_CHANNELS; i++, ch++)
    {
        if (ch->data)
            continue;

        ch->pos = 0;
        ch->data = (uint8*)data;
        ch->pitch = pitch;
        ch->volL = (volume + 1);// * (64 - pan);
        ch->volR = (volume + 1);// * (64 + pan);
        ch->s1 = ch->s2 = ch->end = 0;
        ch->blockPos = VAG_BLOCK_END;
        return;
    }

    Log("out of channels");
}

void sample_stopall(void)
{
    sint32 i;
    CHANNEL *ch = channels;

    for (i = 0; i < MAX_CHANNELS; i++, ch++)
    {
        ch->data = NULL;
    }
}

const sint8 SPU_POS[] = { 0, 60, 115,  98, 122 };
const sint8 SPU_NEG[] = { 0,  0, -52, -55, -60 };

sint32 clamp(sint32 value)
{
    if (value < -32768)
        return -32768;
    if (value > 32767)
        return 32767;
    return value;
}

sint16 vag_predicate(sint16 value, uint8 pred, uint8 shift, sint32* s1, sint32* s2)
{
    sint32 s = ((*s1) * SPU_POS[pred] + (*s2) * SPU_NEG[pred]) >> 6;
    s += (value >> shift);
    s = clamp(s);

    *s2 = *s1;
    *s1 = s;

    return s;
}

void vag_process_block(CHANNEL* ch, sint16* dst)
{
    sint32 i;
    uint8 d;
    uint8* src = ch->data + ch->pos;
    sint32 s1 = ch->s1;
    sint32 s2 = ch->s2;

    uint8 pred = *src++;
    uint8 shift = pred & 0x0F;
    uint8 flags = *src++;
    
    if (flags & 1)
    {
        ch->end = 1;
    }

    pred >>= 4;

    for (i = 0; i < 14; i++)
    {
        d = *src++;
        *dst++ = vag_predicate((d & 0x0F) << 12, pred, shift, &s1, &s2);
        *dst++ = vag_predicate((d & 0xF0) <<  8, pred, shift, &s1, &s2);
    }

    ch->pos += 16;
    ch->s1 = s1;
    ch->s2 = s2;
}

void vag_decode(sint32* dst, CHANNEL* ch, sint32 count, sint32 volume)
{
    sint32 i, value;

    sint32 volL = ch->volL;
    sint32 volR = ch->volR;
    sint32 blockPos = ch->blockPos;
    sint32 pitch = ch->pitch;

    for (i = 0; i < count; i++)
    {
        if (blockPos >= VAG_BLOCK_END)
        {
            blockPos -= VAG_BLOCK_END;

            vag_process_block(ch, ch->block);

            if (ch->end)
            {
                ch->data = NULL;
                break;
            }
        }

        value = ch->block[blockPos >> PITCH_SHIFT];

        *dst++ += value * volL >> VOLUME_SHIFT;
        *dst++ += value * volR >> VOLUME_SHIFT;

        blockPos += pitch;
    }

    ch->blockPos = blockPos;
}

static sint32 samples32[SND_CHANNELS * SND_SAMPLES];

void sound_render(sint16 *samples, sint32 count)
{
    sint32 i;
    CHANNEL *ch = channels;

    memset(samples32, 0, sizeof(samples32));

    for (i = 0; i < MAX_CHANNELS; i++, ch++)
    {
        if (!ch->data)
            continue;

        vag_decode(samples32, ch, count, 128);
    }

    for (i = 0; i < count * SND_CHANNELS; i++)
    {
        *samples++ = clamp(samples32[i]);
    }
}

void sound_init(void)
{
    sint32 i;

    if (waveOutOpen(&wout, WAVE_MAPPER, &wfmt, (INT_PTR)hWnd, 0, CALLBACK_WINDOW) != MMSYSERR_NOERROR)
        return;

    for (i = 0; i < 2; i++)
    {
        WAVEHDR *whdr = wbuf + i;
        whdr->dwBufferLength = SND_SAMPLES * SND_CHANNELS * sizeof(sint16);
        whdr->lpData = (LPSTR)(sound_buffer + i * SND_SAMPLES * SND_CHANNELS);
        waveOutPrepareHeader(wout, whdr, sizeof(WAVEHDR));
        waveOutWrite(wout, whdr, sizeof(WAVEHDR));
    }
}

void sound_fill(void)
{
    WAVEHDR *whdr = wbuf + cur_wbuf;
    waveOutUnprepareHeader(wout, whdr, sizeof(WAVEHDR));
    sound_render((sint16*)whdr->lpData, SND_SAMPLES);
    waveOutPrepareHeader(wout, whdr, sizeof(WAVEHDR));
    waveOutWrite(wout, whdr, sizeof(WAVEHDR));
    cur_wbuf ^= 1;
}
