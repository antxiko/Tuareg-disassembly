; ==========================================================================
; TUAREG - MSX (Topo Soft) - el que cambia las paginas
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dbd6


; ----------------------------------------------------------------------
; DATOS suelto_DBD6: Las otras tres entradas de lo que sigue, para las ranuras
;   de antes
;   0xdbd6..0xdbe5  (15 bytes)
DATA_suelto_DBD6:
	defb 021h,091h,0e2h,018h,019h,021h,091h,0e2h,018h,01ah,021h,091h,0e2h,018h,01bh	; dbd6  !....!....!....

; ======================================================================
; CODIGO 0xdbe5..0xdc1c  (55 bytes)
; ======================================================================


ram_en_la_pagina_0:		; La que encontro ranuras.asm
	ld hl,0e293h		;dbe5
	jr ram_en_la_pagina_2_1		;dbe8   ; adelante, a 0xDBF4: los bits de la pagina 0
ram_en_la_pagina_1:		; La que encontro ranuras.asm
	ld hl,0e293h		;dbea
	jr ram_en_la_pagina_2_2		;dbed   ; adelante, a 0xDBFA: los de la pagina 1
ram_en_la_pagina_2:		; La que encontro ranuras.asm
	ld hl,0e293h		;dbef
	jr ram_en_la_pagina_2_3		;dbf2   ; adelante, a 0xDC00: los de la pagina 2
ram_en_la_pagina_2_1:
	ld d,003h		;dbf4   ; los bits de la pagina 0
	ld e,0fch		;dbf6   ; y los de las otras tres
	jr cambia_de_ranura		;dbf8   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_2:
	ld d,00ch		;dbfa   ; los de la pagina 1
	ld e,0f3h		;dbfc   ; y los de las otras tres
	jr cambia_de_ranura		;dbfe   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_3:
	ld d,030h		;dc00   ; los de la pagina 2
	ld e,0cfh		;dc02   ; y los de las otras tres
cambia_de_ranura:		; La secundaria y la primaria, solo los bits de esa pagina
	di			;dc04   ; sin interrupciones mientras: la subranura que se encontro
	ld a,(hl)			;dc05   ; la subranura que se encontro
	and d			;dc06   ; solo la de esta pagina
	ld b,a			;dc07
	ld a,(0ffffh)		;dc08   ; el registro de subranuras
	cpl			;dc0b   ; que se lee del reves
	and e			;dc0c   ; deja como estaban las otras tres paginas
	or b			;dc0d
	ld (0ffffh),a		;dc0e
	dec hl			;dc11
	ld a,(hl)			;dc12   ; y ahora la ranura
	and d			;dc13
	ld b,a			;dc14
	in a,(0a8h)		;dc15   ; las ranuras de las cuatro paginas
	and e			;dc17   ; las otras paginas, como estaban
	or b			;dc18
	out (0a8h),a		;dc19   ; las ranuras de las cuatro paginas
	ret			;dc1b   ; fin de cambia_de_ranura
