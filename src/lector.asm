; ==========================================================================
; TUAREG - MSX (Topo Soft) - el que lee la cinta
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x02000


; ======================================================================
; CODIGO 0x2000..0x20fc  (252 bytes)
; ======================================================================


carga_los_cuatro_bloques:		; La pantalla y los tres del juego
	ld sp,001f4h		;2000
	ld ix,088b8h		;2003
	ld de,01bddh		;2007
	ld a,0ffh		;200a
	scf			;200c   ; acarreo: carga_los_cuatro_bloques dice que no
	call lee_un_bloque		;200d   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld a,0c9h		;2010
	ld (00038h),a		;2012
	call 088b8h		;2015
	ld ix,050a0h		;2018
	ld de,02ceeh		;201c
	ld a,0ffh		;201f
	scf			;2021   ; acarreo: carga_los_cuatro_bloques dice que no
	call lee_un_bloque		;2022   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld ix,08000h		;2025
	ld de,03cc0h		;2029
	ld a,0ffh		;202c
	scf			;202e   ; acarreo: carga_los_cuatro_bloques dice que no
	call lee_un_bloque		;202f   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld ix,0bcc0h		;2032
	ld de,03cc2h		;2036
	ld a,0ffh		;2039
	scf			;203b   ; acarreo: carga_los_cuatro_bloques dice que no
	call lee_un_bloque		;203c   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp 089adh		;203f
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX; si falla, se para para siempre
	ld hl,lee_un_bloque_16		;2042   ; la rutina: sigue en lee_un_bloque
	push hl			;2045   ; guarda HL: se saca mas adelante, en otra parte
	push af			;2046   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;2047
	out (0abh),a		;2049   ; el motor del casete
	ld a,00eh		;204b
	out (0a0h),a		;204d   ; elige el registro del PSG
	pop af			;204f   ; A y banderas otra vez, como en 0x2046
	inc d			;2050
	ex af,af'			;2051   ; guarda A en el otro juego
	dec d			;2052
	di			;2053   ; sin interrupciones: va a usar la pila o el VDP
	ld a,005h		;2054
	ld c,a			;2056
	cp a			;2057
lee_un_bloque_1:
	call lee_un_bloque_13		;2058   ; adelante, a 0x20CA
	jr nc,lee_un_bloque_1		;205b   ; no: atras, a 0x2058
	ld hl,00415h		;205d
lee_un_bloque_2:
	djnz lee_un_bloque_2		;2060   ; repite desde 0x2060, B vueltas
	dec hl			;2062
	ld a,h			;2063   ; queda algo en HL?
	or l			;2064   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;2065   ; no: atras, a 0x2060
	call lee_un_bloque_12		;2067   ; adelante, a 0x20C6
	jr nc,lee_un_bloque_1		;206a   ; no: atras, a 0x2058
lee_un_bloque_3:
	ld b,09ch		;206c
	call lee_un_bloque_12		;206e   ; adelante, a 0x20C6
	jr nc,lee_un_bloque_1		;2071   ; no: atras, a 0x2058
	ld a,0c6h		;2073
	cp b			;2075
	jr nc,lee_un_bloque_1		;2076   ; no: atras, a 0x2058
	inc h			;2078
	jr nz,lee_un_bloque_3		;2079   ; no: atras, a 0x206C
lee_un_bloque_4:
	ld b,0c9h		;207b
	call lee_un_bloque_13		;207d   ; adelante, a 0x20CA
	jr nc,lee_un_bloque_1		;2080   ; no: atras, a 0x2058
	ld a,b			;2082
	cp 0d4h		;2083
	jr nc,lee_un_bloque_4		;2085   ; no: atras, a 0x207B
	call lee_un_bloque_13		;2087   ; adelante, a 0x20CA
	ret nc			;208a   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld h,000h		;208b
	ld b,0b0h		;208d
	jr lee_un_bloque_9		;208f   ; adelante, a 0x20A9
lee_un_bloque_5:
	ex af,af'			;2091   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;2092   ; no: adelante, a 0x2099
	ld (ix+000h),l		;2094
	jr lee_un_bloque_7		;2097   ; adelante, a 0x20A3
lee_un_bloque_6:
	rr c		;2099
	xor l			;209b
	ret nz			;209c   ; sale de lee_un_bloque si no es cero
	ld a,c			;209d
	rla			;209e
	ld c,a			;209f
	inc de			;20a0   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;20a1   ; adelante, a 0x20A5
lee_un_bloque_7:
	inc ix		;20a3   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;20a5
	ex af,af'			;20a6   ; guarda A en el otro juego
	ld b,0b2h		;20a7
lee_un_bloque_9:
	ld l,001h		;20a9
lee_un_bloque_10:
	call lee_un_bloque_12		;20ab   ; adelante, a 0x20C6
	ret nc			;20ae   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld a,0cbh		;20af
	cp b			;20b1
	rl l		;20b2
	ld b,0b0h		;20b4
	jp nc,lee_un_bloque_10		;20b6   ; no: atras, a 0x20AB
	ld a,h			;20b9
	xor l			;20ba
	ld h,a			;20bb
	ld a,d			;20bc   ; DE es cero?
	or e			;20bd   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;20be   ; no: atras, a 0x2091
	ld a,h			;20c0
	cp 001h		;20c1
	ret c			;20c3   ; sale de lee_un_bloque si es menor
lee_un_bloque_11:
	jr lee_un_bloque_11		;20c4   ; adelante, a 0x20C4
lee_un_bloque_12:
	call lee_un_bloque_13		;20c6   ; adelante, a 0x20CA
	ret nc			;20c9   ; sale de lee_un_bloque si la llamada vuelve con NC
lee_un_bloque_13:
	ld a,016h		;20ca
lee_un_bloque_14:
	dec a			;20cc
	jr nz,lee_un_bloque_14		;20cd   ; no: atras, a 0x20CC
	and a			;20cf   ; mira si A es cero
lee_un_bloque_15:
	inc b			;20d0
	nop			;20d1
	ret z			;20d2   ; sale de lee_un_bloque si es cero
	ld a,000h		;20d3
	in a,(0a2h)		;20d5   ; lee del PSG
	cpl			;20d7
	xor c			;20d8
	and 080h		;20d9
	jp z,lee_un_bloque_15		;20db   ; si: atras, a 0x20D0
	ld a,c			;20de
	cpl			;20df
	ld c,a			;20e0
	ld a,r		;20e1
	and 00fh		;20e3
	out (099h),a		;20e5   ; al VDP
	ld a,087h		;20e7
	out (099h),a		;20e9   ; al VDP
	scf			;20eb   ; acarreo: lee_un_bloque dice que no
	ret			;20ec   ; sale con acarreo de lee_un_bloque
lee_un_bloque_16:
	ld e,013h		;20ed
	ld a,009h		;20ef
	out (0abh),a		;20f1   ; el motor del casete
	ld a,001h		;20f3
	out (099h),a		;20f5   ; al VDP
	ld a,087h		;20f7
	out (099h),a		;20f9   ; al VDP
	ret			;20fb   ; fin de lee_un_bloque
