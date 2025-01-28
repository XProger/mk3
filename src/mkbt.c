//******************************************************************************
// File: mkbt.s
//
// Date: August 1994
//
// (C) Williams Entertainment
//
// Mortal Kombat III Background Module Composition Tables
//******************************************************************************

#include "system.h"
#include "mkbkgd.h"

void *table_o_mods[] = {
	&subway_module,		//subway_module			; 0
	&street_module,		//street_module			; 1
	&bank_module,			//bank_module				; 2
	&roof_module,			//roof_module				; 3
	&tower_module,			//tower_module				; 4
	&bridge_module,		//bridge_module 			; 5
	&soul_module,			//soul_module				; 6
	&bell_module,			//bell_module				; 7
	&temple_module,		//temple_module 			; 8
	&grave_module,			//grave_module				; 9
	&pit_module,			//pit_module				; a
	&portal_module,		//portal_module			; b
	&buyin_module,			//buyin_module				; c
	&hscore_module,		//hscore_module			; d
	&ladder_module,		//ladder_module 			; e
	&vs_module,				//vs_module					; f
	&coin_module,			//coin_module				; 10
	0,							//0							; 11, not used
	&nowall_module,		//nowall_module			; 12
	&redgrad_module,		//redgrad_module			; 13
	&greengrad_module, 	//greengrad_module		; 14
	&bluegrad_module,		//bluegrad_module			; 15
	&raidfly_module,		//raidfly_module			; 16
	&title_module,			//title_module				; 17
	&psel_module,			//psel_module				; 18
	&kanobio_module,		//kanobio_module			; 19, start of bios
	&sonyabio_module,		//sonyabio_module			; 1a
	&jaxbio_module,		//jaxbio_module			; 1b
	&indbio_module,		//indbio_module			; 1c
	&subbio_module,		//subbio_module			; 1d
	&swatbio_module,		//swatbio_module			; 1e
	&liabio_module,		//liabio_module			; 1f
	&robo1bio_module,		//robo1bio_module			; 20
	&robo2bio_module,		//robo2bio_module			; 21
	&laobio_module,		//laobio_module			; 22
	&tuskbio_module,		//tuskbio_module			; 23
	&sgbio_module,			//sgbio_module				; 24
	&stbio_module,			//stbio_module				; 25
	&lkbio_module,			//lkbio_module				; 26
	&options_module,		//options_module			; 27
	&optcoin_module,		//optcoin_module			; 28,
	0,//&legal_module,			//legal_module				; 29, legals
	&story2a_module,		//story2a_module			; 2a, grnkahn
	&story2b_module,		//story2b_module			; 2b, lia
	&story2c_module,		//story2c_module			; 2c, earth
	&story3a_module,		//story3a_module			; 2d, city
	&story3b_module,		//story3b_module			; 2e, souls
	&story3c_module,		//story3c_module			; 2f, heroes
	&story3d_module,		//story3d_module			; 30, centaurs
	&storykn_module,		//storykn_module			; 31, kano story
	&storysz_module,		//storysz_module			; 32, subzero story
	&storylk_module,		//storylk_module			; 33, liu kang story
	&kanoend_module,		//kanoend_module			; 34, start of endings
	&sonyaend_module,		//sonyaend_module			; 35
	&jaxend_module,		//jaxend_module			; 36
	&indianend_module,	//indianend_module		; 37
	&subzeroend_module,	//subzeroend_module		; 38
	&swatend_module,		//swatend_module			; 39
	&liaend_module,		//liaend_module			; 3a
	&robo1end_module,		//robo1end_module			; 3b
	&robo2end_module,		//robo2end_module			; 3c
	&laoend_module,		//laoend_module			; 3d
	&tuskend_module,		//tuskend_module			; 3e
	&sheevaend_module,	//sheevaend_module		; 3f
	&shangend_module,		//shangend_module			; 40
	&lkangend_module,		//lkangend_module			; 41
	&smokeend_module,		//smokeend_module			; 42
	&godsend_module,		//godsend_module			; 43
	&skdie1_module,		//skdie1_module			; 44
	&skdie2_module,		//skdie2_module			; 45
	&skdiepit_module,		//skdiepit_module			; 46
	&mockpit_module		//mockpit_module			; 47
};
