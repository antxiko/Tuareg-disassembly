; ==========================================================================
; TUAREG - MSX (Topo Soft) - lo primero del cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dac0


; ======================================================================
; CODIGO 0xdac0..0xdada  (26 bytes)
; ======================================================================


empieza_la_carga:		; Busca la RAM, se muda a 0x2000 y sigue alli
	call 0c350h		;dac0   ; donde hay RAM en cada pagina
	call 0dbe5h		;dac3   ; RAM tambien donde estaba la BIOS
	call 0dbeah		;dac6   ; RAM donde estaba el BASIC
	call 0dbefh		;dac9   ; y en la tercera pagina
	ld hl,0dadah		;dacc   ; el lector, que ha venido detras de este trozo
	ld de,02000h		;dacf   ; se copia abajo, fuera de lo que se va a cargar
	ld bc,000fch		;dad2   ; 252 bytes
	ldir		;dad5   ; copia el lector en: se copia abajo
	jp 02000h		;dad7   ; y desde alli se lee el resto
