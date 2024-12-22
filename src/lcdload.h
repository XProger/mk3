    /*------------------------------------------------------------------*/
    /*
                      Williams Entertainment Sound System
                             by Scott Patterson

                   Application Programming Interface Routines:

                   - digital (in linear .LCD file) load functions
    */
    /*------------------------------------------------------------------*/

#define SAMPLE_RECORD_SIZE 100

typedef struct SampleBlock {
    uint16 numsamps;
    uint16 sampindx[SAMPLE_RECORD_SIZE];
    uint16 samppos[SAMPLE_RECORD_SIZE];
}SampleBlock;

extern int wess_dig_lcd_loader_init(void *input_pm_stat);

extern void wess_dig_set_sample_position(int samplenum, char *samplepos);


