; ==========================================================================
; TUAREG - MSX (Topo Soft) - el programa
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l82e5h:	equ 0x082e5
la957h:	equ 0x0a957

; ----------------------------------------------------------------------
; DATOS resto_8000: Lo que hubiera en la memoria al grabar la cinta: nadie lo
;   lee como dibujo
;   0x8000..0x8019  (25 bytes)
DATA_resto_8000:
	defb 000h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 8000  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 8010  .........

; ----------------------------------------------------------------------
; DATOS colores_de_noche: El que toca de noche, segun el papel de dia
;   0x8019..0x8029  (16 bytes)
DATA_colores_de_noche:
	defb 011h,011h,014h,014h,01ch,012h,015h,017h,011h,011h,014h,014h,01ch,012h,017h,017h	; 8019  ................

; ======================================================================
; CODIGO 0x8029..0x804f  (38 bytes)
; ======================================================================


color_de_noche:		; De dia lo deja como esta; de noche, otro segun el papel
	bit 3,c		;8029   ; bit 3 de C?
	ret z			;802b   ; sale de color_de_noche si es cero
	push bc			;802c   ; guarda BC: hace falta para otra cosa (el que toca de noche)
	push hl			;802d   ; guarda HL: hace falta para otra cosa (el que toca de noche)
	and 00fh		;802e   ; A: solo los bits de 0x0F
	ld c,a			;8030
	ld hl,08019h		;8031   ; el que toca de noche, segun el papel de dia
	add hl,bc			;8034   ; el que toca de noche + BC
	ld a,(hl)			;8035   ; lee el que toca de noche, segun el papel de dia
	pop hl			;8036   ; HL otra vez, como en 0x802D
	pop bc			;8037   ; BC otra vez, como en 0x802C
	ret			;8038   ; fin de color_de_noche
linea_del_bufer:		; HL, los puntos de la casilla B, C
	ld l,b			;8039
	ld h,000h		;803a   ; H a cero, para multiplicar solo L
	add hl,hl			;803c   ; HL x 2, y quedan 4
	add hl,hl			;803d   ; HL x 2, y quedan 3
	add hl,hl			;803e   ; HL x 2, y quedan 2
	add hl,hl			;803f   ; HL x 2, y quedan 1
	add hl,hl			;8040   ; HL x 2, y ya esta
	ld de,03a20h		;8041   ; los puntos de la calle, en la memoria
	add hl,de			;8044   ; HL + los puntos de la calle, en la memoria
	ld b,000h		;8045   ; B a cero: solo cuenta C
	srl c		;8047   ; entre 8: los puntos de la calle, en la memoria
	srl c		;8049   ; entre 8: los puntos de la calle, en la memoria
	srl c		;804b   ; entre 8: los puntos de la calle, en la memoria
	add hl,bc			;804d   ; los puntos de la calle, en la memoria + BC
	ret			;804e   ; fin de linea_del_bufer

; ----------------------------------------------------------------------
; DATOS resto_804F: Un trozo de programa que nadie ejecuta
;   0x804f..0x8060  (17 bytes)
DATA_resto_804F:
	defb 068h,026h,000h,029h,029h,029h,029h,029h,011h,020h,04eh,019h,059h,016h,000h,019h	; 804f  h&.))))). N.Y...
	defb 0c9h	; 805f

; ======================================================================
; CODIGO 0x8060..0x811b  (187 bytes)
; ======================================================================


ensenia_los_puntos:		; Los tres tercios del dibujo de la memoria
	di			;8060   ; sin interrupciones mientras: los puntos de la calle, en la memoria
	ld hl,03a20h		;8061   ; los puntos de la calle, en la memoria
	ld de,00000h		;8064
	ld b,040h		;8067   ; 64 vueltas
	call sube_puntos_por_columnas		;8069   ; B lineas de 32 bytes
	ld hl,04220h		;806c
	ld de,00800h		;806f
	ld b,040h		;8072   ; 64 vueltas
	call sube_puntos_por_columnas		;8074   ; B lineas de 32 bytes
	ld hl,04a20h		;8077
	ld de,01000h		;807a
	ld b,020h		;807d   ; 32 vueltas
	call sube_puntos_por_columnas		;807f   ; B lineas de 32 bytes
	ei			;8082   ; vuelven las interrupciones, y con ellas la musica
	ret			;8083   ; fin de ensenia_los_puntos
ensenia_los_colores:		; Los tres tercios
	di			;8084   ; sin interrupciones mientras: los colores de la calle, en la memoria
	ld hl,04e20h		;8085   ; los colores de la calle, en la memoria
	ld de,02000h		;8088
	ld a,008h		;808b
	call sube_colores_por_columnas		;808d   ; cada color, ocho veces
	ld hl,04f20h		;8090
	ld de,02800h		;8093
	ld a,008h		;8096
	call sube_colores_por_columnas		;8098   ; cada color, ocho veces
	ld hl,05020h		;809b
	ld de,03000h		;809e
	ld a,004h		;80a1
	call sube_colores_por_columnas		;80a3   ; cada color, ocho veces
	ei			;80a6   ; vuelven las interrupciones, y con ellas la musica
	ret			;80a7   ; fin de ensenia_los_colores
sube_puntos_por_columnas:		; B lineas de 32 bytes
	ld c,020h		;80a8
sube_puntos_por_columnas_1:
	push hl			;80aa   ; guarda HL mientras llama a apunta_para_escribir
	ex de,hl			;80ab   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;80ac   ; HL, la direccion de la VRAM
	ex de,hl			;80af   ; HL pasa a DE: HL, la direccion de la VRAM
	push bc			;80b0   ; guarda BC: el bucle lo gasta
	push de			;80b1   ; guarda DE, que saldra en HL
	ld de,00020h		;80b2   ; 32: para sumarlo
	ld c,098h		;80b5
sube_puntos_por_columnas_2:
	ld a,(hl)			;80b7   ; lee el byte que toca
	out (c),a		;80b8
	add hl,de			;80ba   ; HL + 32: para sumarlo
	djnz sube_puntos_por_columnas_2		;80bb   ; repite desde 0x80B7, B vueltas
	pop hl			;80bd   ; HL, con lo que habia en DE
	ld bc,00040h		;80be   ; 64: para sumarlo
	add hl,bc			;80c1   ; HL + 64: para sumarlo
	ex de,hl			;80c2   ; HL pasa a DE, y al reves
	pop bc			;80c3   ; BC otra vez, como en 0x80B0
	pop hl			;80c4   ; HL otra vez, como en 0x80AA
	inc hl			;80c5   ; HL al byte siguiente, para la proxima
	dec c			;80c6
	jr nz,sube_puntos_por_columnas_1		;80c7   ; no: atras, a 0x80AA: HL, la direccion de la VRAM
	ret			;80c9   ; fin de sube_puntos_por_columnas
sube_colores_por_columnas:		; Cada color, ocho veces
	ld (080d8h),a		;80ca   ; guarda el color, dentro del OR
	ld b,020h		;80cd   ; 32 vueltas
sube_colores_por_columnas_1:
	push hl			;80cf   ; guarda HL mientras llama a apunta_para_escribir
	ex de,hl			;80d0   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;80d1   ; HL, la direccion de la VRAM
	ex de,hl			;80d4   ; HL pasa a DE: HL, la direccion de la VRAM
	push bc			;80d5   ; guarda BC: el bucle lo gasta
	push de			;80d6   ; guarda DE, que saldra en HL
	ld b,000h		;80d7   ; el numero se escribe aqui desde 0x80CA
	ld de,00020h		;80d9   ; 32: para sumarlo
sube_colores_por_columnas_2:
	ld c,008h		;80dc
sube_colores_por_columnas_3:
	ld a,(hl)			;80de   ; lee el byte que toca: a la VRAM
	out (098h),a		;80df   ; a la VRAM
	dec c			;80e1
	jr nz,sube_colores_por_columnas_3		;80e2   ; no: atras, a 0x80DE: a la VRAM
	add hl,de			;80e4   ; HL + 32: para sumarlo
	djnz sube_colores_por_columnas_2		;80e5   ; repite desde 0x80DC, 256 vueltas: a la VRAM
	pop hl			;80e7   ; HL, con lo que habia en DE
	ld bc,00040h		;80e8   ; 64: para sumarlo
	add hl,bc			;80eb   ; HL + 64: para sumarlo
	ex de,hl			;80ec   ; HL pasa a DE, y al reves
	pop bc			;80ed   ; BC otra vez, como en 0x80D5
	pop hl			;80ee   ; HL otra vez, como en 0x80CF
	inc hl			;80ef   ; HL al byte siguiente, para la proxima
	djnz sube_colores_por_columnas_1		;80f0   ; repite desde 0x80CF, 32 vueltas: HL, la direccion de la VRAM
	ret			;80f2   ; fin de sube_colores_por_columnas
lee_el_teclado:		; E, las cinco teclas
	ld ix,0811bh		;80f3   ; fila y bit de espacio, Q, A, O y P
	ld e,000h		;80f7
	ld b,005h		;80f9   ; 5 vueltas
una_del_mando:		; De cinco
	call mira_una_tecla		;80fb   ; Z si esta pulsada
	jr nz,una_del_mando_1		;80fe   ; no: adelante, a 0x8106
	scf			;8100   ; acarreo: una_del_mando dice que no
	rl e		;8101   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;8103   ; adelante, a 0x8109
una_del_mando_1:
	and a			;8106   ; mira si A es cero
	rl e		;8107   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;8109   ; IX al byte siguiente
	inc ix		;810b   ; IX al byte siguiente
	djnz una_del_mando		;810d   ; repite desde 0x80FB, 5 vueltas: Z si esta pulsada
	ret			;810f   ; fin de una_del_mando
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;8110   ; la fila de la tecla
	out (0aah),a		;8113   ; que fila del teclado
	in a,(0a9h)		;8115   ; la fila del teclado
	and (ix+001h)		;8117   ; el bit de la tecla
	ret			;811a   ; fin de mira_una_tecla

; ----------------------------------------------------------------------
; DATOS teclas_del_juego: Fila y bit de espacio, Q, A, O y P
;   0x811b..0x8125  (10 bytes)
DATA_teclas_del_juego:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h	; 811b  ...@.@... 

; ----------------------------------------------------------------------
; DATOS suelto_8125: Una sexta que no se mira
;   0x8125..0x8127  (2 bytes)
DATA_suelto_8125:
	defb 0f3h,020h	; 8125

; ======================================================================
; CODIGO 0x8127..0x8312  (491 bytes)
; ======================================================================


lee_el_joystick:		; E, igual que lee_el_teclado
	ld a,007h		;8127
	out (0a0h),a		;8129   ; elige el registro del PSG
	in a,(0a2h)		;812b   ; lee del PSG
	or 0c0h		;812d   ; A, con los bits de 0xC0 puestos
	push af			;812f   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;8130
	out (0a0h),a		;8132   ; elige el registro del PSG
	pop af			;8134   ; A y banderas otra vez: su valor
	out (0a1h),a		;8135   ; su valor
	ld a,00eh		;8137
	out (0a0h),a		;8139   ; elige el registro del PSG
	in a,(0a2h)		;813b   ; lee del PSG
	ld e,000h		;813d
	rra			;813f   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_el_joystick_1		;8140   ; si: adelante, a 0x8144
	set 3,e		;8142   ; pone el bit 3 de E
lee_el_joystick_1:
	rra			;8144   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_el_joystick_2		;8145   ; si: adelante, a 0x8149
	set 2,e		;8147   ; pone el bit 2 de E
lee_el_joystick_2:
	rra			;8149   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_el_joystick_3		;814a   ; si: adelante, a 0x814E
	set 1,e		;814c   ; pone el bit 1 de E
lee_el_joystick_3:
	rra			;814e   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_el_joystick_4		;814f   ; si: adelante, a 0x8153
	set 0,e		;8151   ; pone el bit 0 de E
lee_el_joystick_4:
	rra			;8153   ; A: a la derecha: el bit 0 sale al acarreo
	ret c			;8154   ; sale de lee_el_joystick si hay acarreo
	set 4,e		;8155   ; pone el bit 4 de E
	ret			;8157   ; fin de lee_el_joystick
colores_del_bloque_grande:		; Cuatro por cuatro, al bufer
	push hl			;8158   ; guarda HL: hace falta para otra cosa
	exx			;8159   ; cambia al otro juego de registros
	pop hl			;815a   ; HL otra vez: si es de noche
	ld b,000h		;815b
	ld a,004h		;815d
colores_del_bloque_grande_1:
	ex af,af'			;815f   ; guarda A en el otro juego: si es de noche
	ld a,(088bdh)		;8160   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld c,a			;8163   ; si es de noche, a C
	ld a,(hl)			;8164   ; lee el byte que toca: de dia lo deja como esta
	call color_de_noche		;8165   ; de dia lo deja como esta
	ld (de),a			;8168   ; lo guarda donde apunta DE: de dia lo deja como esta
	inc hl			;8169   ; HL al byte siguiente, para la proxima
	inc de			;816a   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;816b   ; lee el byte que toca: de dia lo deja como esta
	call color_de_noche		;816c   ; de dia lo deja como esta
	ld (de),a			;816f   ; lo guarda donde apunta DE: de dia lo deja como esta
	inc hl			;8170   ; HL al byte siguiente, para la proxima
	inc de			;8171   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;8172   ; lee el byte que toca: de dia lo deja como esta
	call color_de_noche		;8173   ; de dia lo deja como esta
	ld (de),a			;8176   ; lo guarda donde apunta DE: de dia lo deja como esta
	inc hl			;8177   ; HL al byte siguiente, para la proxima
	inc de			;8178   ; DE al byte siguiente, que es el que toca
	ld a,(hl)			;8179   ; lee el byte que toca: de dia lo deja como esta
	call color_de_noche		;817a   ; de dia lo deja como esta
	ld (de),a			;817d   ; lo guarda donde apunta DE: de dia lo deja como esta
	inc hl			;817e   ; HL al byte siguiente, para la proxima
	inc de			;817f   ; DE al byte siguiente, para la proxima
	ex af,af'			;8180   ; recupera el A guardado
	ld c,01ch		;8181
	ex de,hl			;8183   ; HL pasa a DE, y al reves
	add hl,bc			;8184   ; HL + BC
	ex de,hl			;8185   ; HL pasa a DE, y al reves
	dec a			;8186
	jr nz,colores_del_bloque_grande_1		;8187   ; no: atras, a 0x815F: si es de noche
	exx			;8189   ; vuelve a los de antes
	ret			;818a   ; fin de colores_del_bloque_grande
colores_del_bloque_chico:		; Dos por dos, al bufer
	push hl			;818b   ; guarda HL: hace falta para otra cosa (si es de noche)
	exx			;818c   ; cambia al otro juego de registros: si es de noche
	pop hl			;818d   ; HL otra vez: si es de noche
	ld a,002h		;818e
colores_del_bloque_chico_1:
	push af			;8190   ; guarda A y banderas mientras llama a color_de_noche
	ld a,(088bdh)		;8191   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld c,a			;8194   ; si es de noche, a C
	ld a,(hl)			;8195   ; lee el byte que toca: de dia lo deja como esta
	call color_de_noche		;8196   ; de dia lo deja como esta
	ld (de),a			;8199   ; lo guarda donde apunta DE: de dia lo deja como esta
	inc de			;819a   ; DE al byte siguiente, para la proxima
	inc hl			;819b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;819c   ; lee el byte que toca: de dia lo deja como esta
	call color_de_noche		;819d   ; de dia lo deja como esta
	ld (de),a			;81a0   ; lo guarda donde apunta DE: de dia lo deja como esta
	inc de			;81a1   ; DE al byte siguiente, para la proxima
	inc hl			;81a2   ; HL al byte siguiente, para la proxima
	ld bc,0001eh		;81a3   ; 30: para sumarlo
	ex de,hl			;81a6   ; HL pasa a DE, y al reves
	add hl,bc			;81a7   ; HL + 30: para sumarlo
	ex de,hl			;81a8   ; HL pasa a DE, y al reves
	pop af			;81a9   ; A y banderas otra vez, como en 0x8190
	dec a			;81aa
	jr nz,colores_del_bloque_chico_1		;81ab   ; no: atras, a 0x8190: si es de noche
	exx			;81ad   ; vuelve a los de antes
	ret			;81ae   ; fin de colores_del_bloque_chico
pinta_por_lineas:		; B casillas de ancho y C lineas de DE, en HL de la VRAM
	di			;81af   ; sin interrupciones: va a usar la pila o el VDP
pinta_por_lineas_1:
	push bc			;81b0   ; guarda BC: el bucle lo gasta
pinta_por_lineas_2:
	inc de			;81b1   ; DE al byte siguiente, para la proxima
	djnz pinta_por_lineas_2		;81b2   ; repite desde 0x81B1, B vueltas
	pop bc			;81b4   ; BC otra vez: HL, la direccion de la VRAM
	push bc			;81b5   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;81b6   ; guarda HL mientras llama a apunta_para_escribir
pinta_por_lineas_3:
	call apunta_para_escribir		;81b7   ; HL, la direccion de la VRAM
	ld a,(de)			;81ba   ; lee el byte que toca: a la VRAM
	out (098h),a		;81bb   ; a la VRAM
	inc de			;81bd   ; DE al byte siguiente, para la proxima
	ld a,l			;81be
	add a,040h		;81bf   ; A + 0x40
	ld l,a			;81c1
	jr nc,pinta_por_lineas_4		;81c2   ; no: adelante, a 0x81C5: al acabar una casilla pasa a la de al lado
	inc h			;81c4
pinta_por_lineas_4:
	djnz pinta_por_lineas_3		;81c5   ; repite desde 0x81B7, B vueltas: HL, la direccion de la VRAM
	pop hl			;81c7   ; HL otra vez: al acabar una casilla pasa a la de al lado
	call linea_siguiente_en_la_vram		;81c8   ; al acabar una casilla pasa a la de al lado
	pop bc			;81cb   ; BC otra vez, como en 0x81B5
	dec c			;81cc
	jr nz,pinta_por_lineas_1		;81cd   ; no: atras, a 0x81B0
	ei			;81cf   ; vuelven las interrupciones, y con ellas la musica
	ret			;81d0   ; fin de pinta_por_lineas
borra_el_arma:		; Del marcador
	ld hl,01628h		;81d1
	ld bc,01002h		;81d4
	ld e,000h		;81d7
	jp rellena_un_rectangulo		;81d9   ; B columnas y C lineas con el valor E
pinta_un_dibujo:		; B columnas y C lineas de DE, en HL de la VRAM
	push bc			;81dc   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;81dd   ; guarda HL mientras llama a apunta_para_escribir
	di			;81de   ; sin interrupciones mientras: HL, la direccion de la VRAM
pinta_un_dibujo_1:
	call apunta_para_escribir		;81df   ; HL, la direccion de la VRAM
	ld a,(de)			;81e2   ; lee el byte que toca: a la VRAM
	out (098h),a		;81e3   ; a la VRAM
	inc de			;81e5   ; DE al byte siguiente, para la proxima
	ld a,l			;81e6
	add a,040h		;81e7   ; A + 0x40
	ld l,a			;81e9
	ld a,h			;81ea
	adc a,000h		;81eb   ; A + 0, con el acarreo
	ld h,a			;81ed
	dec c			;81ee
	jr nz,pinta_un_dibujo_1		;81ef   ; no: atras, a 0x81DF: HL, la direccion de la VRAM
	pop hl			;81f1   ; HL otra vez: al acabar una casilla pasa a la de al lado
	call linea_siguiente_en_la_vram		;81f2   ; al acabar una casilla pasa a la de al lado
	pop bc			;81f5   ; BC otra vez, como en 0x81DC
	djnz pinta_un_dibujo		;81f6   ; repite desde 0x81DC, B vueltas: HL, la direccion de la VRAM
	ei			;81f8   ; vuelven las interrupciones, y con ellas la musica
	ret			;81f9   ; fin de pinta_un_dibujo
rellena_un_rectangulo:		; B columnas y C lineas con el valor E
	push bc			;81fa   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;81fb   ; guarda HL mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	di			;81fc   ; sin interrupciones mientras: HL, la direccion de la VRAM
rellena_un_rectangulo_1:
	call apunta_para_escribir		;81fd   ; HL, la direccion de la VRAM
	ld a,e			;8200
	out (098h),a		;8201   ; a la VRAM
	call linea_siguiente_en_la_vram		;8203   ; al acabar una casilla pasa a la de al lado
	djnz rellena_un_rectangulo_1		;8206   ; repite desde 0x81FD, B vueltas: HL, la direccion de la VRAM
	pop hl			;8208   ; HL otra vez, como en 0x81FB
	ld bc,00040h		;8209   ; 64: para sumarlo
	add hl,bc			;820c   ; HL + 64: para sumarlo
	pop bc			;820d   ; BC otra vez, como en 0x81FA
	dec c			;820e
	jr nz,rellena_un_rectangulo		;820f   ; no: B columnas y C lineas con el valor E
	ei			;8211   ; vuelven las interrupciones, y con ellas la musica
	ret			;8212   ; fin de rellena_un_rectangulo
oscurece_la_calle:		; Los colores a negro
	di			;8213   ; sin interrupciones mientras: BC veces E
	ld bc,01000h		;8214
	ld hl,02000h		;8217
	ld e,011h		;821a
	call llena_la_vram		;821c   ; BC veces E
	ld hl,03000h		;821f
	ld c,020h		;8222
oscurece_la_calle_1:
	ld b,020h		;8224   ; 32 vueltas
	call apunta_para_escribir		;8226   ; HL, la direccion de la VRAM
	ld a,011h		;8229
oscurece_la_calle_2:
	out (098h),a		;822b   ; a la VRAM
	ex (sp),hl			;822d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;822e   ; tiempo muerto: el VDP no va mas deprisa
	djnz oscurece_la_calle_2		;822f   ; repite desde 0x822B, 32 vueltas: a la VRAM
	ld de,00040h		;8231   ; 64: para sumarlo
	add hl,de			;8234   ; HL + 64: para sumarlo
	dec c			;8235
	jr nz,oscurece_la_calle_1		;8236   ; no: atras, a 0x8224: 32 vueltas
	ei			;8238   ; vuelven las interrupciones, y con ellas la musica
	ret			;8239   ; fin de oscurece_la_calle
linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de al lado
	inc l			;823a
	ld a,l			;823b
	and 03fh		;823c   ; A: solo los bits de 0x3F
	ret nz			;823e   ; sale de linea_siguiente_en_la_vram si no es cero
	ld a,l			;823f
	sub 040h		;8240   ; A - 0x40
	ld l,a			;8242
	ld a,008h		;8243
	add a,h			;8245
	ld h,a			;8246
	ret			;8247   ; fin de linea_siguiente_en_la_vram
linea_anterior_en_la_vram:		; Al reves
	ld a,l			;8248
	and 03fh		;8249   ; A: solo los bits de 0x3F
	jr z,linea_anterior_en_la_vram_1		;824b   ; si: adelante, a 0x824F
	dec l			;824d
	ret			;824e   ; fin de linea_anterior_en_la_vram
linea_anterior_en_la_vram_1:
	add a,03fh		;824f   ; A + 0x3F
	ld l,a			;8251
	ld a,h			;8252
	sub 008h		;8253   ; A - 8
	ld h,a			;8255
	ret			;8256   ; fin de linea_anterior_en_la_vram
pinta_colores:		; Cada byte de DE, ocho veces
	di			;8257   ; sin interrupciones mientras: HL, la direccion de la VRAM
	push bc			;8258   ; guarda BC mientras llama a apunta_para_escribir
	push hl			;8259   ; guarda HL mientras llama a apunta_para_escribir
pinta_colores_1:
	call apunta_para_escribir		;825a   ; HL, la direccion de la VRAM
	ld b,008h		;825d   ; 8 vueltas
pinta_colores_2:
	ld a,(de)			;825f   ; lee el byte que toca: a la VRAM
	out (098h),a		;8260   ; a la VRAM
	ex (sp),hl			;8262   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8263   ; tiempo muerto: el VDP no va mas deprisa
	djnz pinta_colores_2		;8264   ; repite desde 0x825F, 8 vueltas: a la VRAM
	inc de			;8266   ; DE al byte siguiente, para la proxima
	ld a,l			;8267
	add a,040h		;8268   ; A + 0x40
	ld l,a			;826a
	ld a,h			;826b
	adc a,000h		;826c   ; A + 0, con el acarreo
	ld h,a			;826e
	dec c			;826f
	jr nz,pinta_colores_1		;8270   ; no: atras, a 0x825A: HL, la direccion de la VRAM
	pop hl			;8272   ; HL otra vez, como en 0x8259
	ld a,008h		;8273
	add a,l			;8275
	ld l,a			;8276
	pop bc			;8277   ; BC otra vez, como en 0x8258
	djnz pinta_colores		;8278   ; repite desde 0x8257, B vueltas: HL, la direccion de la VRAM
	ei			;827a   ; vuelven las interrupciones, y con ellas la musica
	ret			;827b   ; fin de pinta_colores
espera_un_rato:		; A veces 16 KB
	ld hl,08000h		;827c   ; lo que hubiera en la memoria al grabar la cinta
	ld de,08000h		;827f   ; lo que hubiera en la memoria al grabar la cinta
	ld bc,04000h		;8282   ; 16384 bytes
	ldir		;8285   ; copia lo que hubiera en la memoria al grabar en: lo que hubiera en la memoria
	dec a			;8287
	jr nz,espera_un_rato		;8288   ; no: A veces 16 KB
	ret			;828a   ; fin de espera_un_rato
numero_al_azar:		; Con la ROM como dado
	push hl			;828b   ; guarda HL: hace falta para otra cosa (el dado)
	ld hl,(088efh)		;828c   ; el dado
	ld a,h			;828f   ; el dado, byte alto, a A
	and 01fh		;8290   ; el dado, byte alto: solo los bits de 0x1F
	or 020h		;8292   ; el dado, byte alto, con los bits de 0x20 puestos
	ld h,a			;8294   ; el dado, byte alto, a H
	ld a,000h		;8295
	xor (hl)			;8297
	inc hl			;8298   ; HL al byte siguiente, que es el que toca
	xor (hl)			;8299
	inc hl			;829a   ; HL al byte siguiente, que es el que toca
	xor (hl)			;829b
	inc hl			;829c   ; HL al byte siguiente, para la proxima
	add a,h			;829d   ; A + el dado, byte alto
	sub l			;829e
	ld (088efh),hl		;829f   ; guarda el dado
	pop hl			;82a2   ; HL otra vez, como en 0x828B
	ret			;82a3   ; fin de numero_al_azar
creditos_y_menu:		; Se turnan mientras nadie juega
	call escribe_los_creditos		;82a4   ; once lineas
	ld b,064h		;82a7   ; 100 vueltas
creditos_y_menu_1:
	push bc			;82a9   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;82aa
	ld de,00000h		;82ad
	ld bc,04000h		;82b0   ; 16384 bytes
	ldir		;82b3   ; copia BC bytes de HL a DE
	pop bc			;82b5   ; BC otra vez: las nueve filas
	call hay_alguna_tecla		;82b6   ; las nueve filas
	jr nz,creditos_y_menu_2		;82b9   ; no: adelante, a 0x82BD: hasta que no haya ninguna
	djnz creditos_y_menu_1		;82bb   ; repite desde 0x82A9, 100 vueltas
creditos_y_menu_2:
	call espera_que_suelten		;82bd   ; hasta que no haya ninguna
menu:		; Teclado, joystick y jugar
	call borra_la_pantalla		;82c0   ; los colores a negro
menu_1:
	call escribe_el_menu		;82c3   ; tres lineas
	ld bc,07530h		;82c6
vuelta_del_menu:		; Si nadie toca nada, a los creditos
	ld (085b3h),bc		;82c9   ; lo que falta para los creditos
	call lee_las_opciones		;82cd   ; el 0, el 1 y el 2
	ld a,e			;82d0
	push af			;82d1   ; guarda A y banderas: hace falta para otra cosa
	ld hl,l82e5h		;82d2
	push hl			;82d5   ; guarda HL: hace falta para otra cosa
	bit 0,a		;82d6   ; bit 0 de A?
	jr nz,vuelta_del_menu_1		;82d8   ; si: adelante, a 0x82F4
	bit 2,a		;82da   ; bit 2 de A?
	jp nz,elige_el_joystick		;82dc   ; si: cambia de donde se lee
	bit 3,a		;82df   ; bit 3 de A?
	jp nz,elige_el_teclado		;82e1   ; si: cambia de donde se lee
	pop hl			;82e4   ; HL otra vez: lo que falta para los creditos
L_82E5:
	pop af			;82e5   ; A y banderas otra vez: lo que falta para los creditos
	and a			;82e6   ; mira si A es cero
	jr nz,menu_1		;82e7   ; no: atras, a 0x82C3: tres lineas
	ld bc,(085b3h)		;82e9   ; lo que falta para los creditos
	dec bc			;82ed   ; BC, una vuelta menos
	ld a,b			;82ee   ; queda algo en BC?
	or c			;82ef   ; cero si los dos bytes de BC lo son
	jr z,creditos_y_menu		;82f0   ; si: se turnan mientras nadie juega
	jr vuelta_del_menu		;82f2   ; si nadie toca nada, a los creditos
vuelta_del_menu_1:
	pop hl			;82f4   ; saca HL, que se guardo antes de llegar aqui
	pop af			;82f5   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;82f6   ; fin de vuelta_del_menu
escribe_el_menu:		; Tres lineas
	ld hl,001e0h		;82f7
	ld de,08312h		;82fa   ; 1
	call escribe		;82fd   ; un texto
	ld hl,001f0h		;8300
	ld de,0831fh		;8303   ; 2
	call escribe		;8306   ; un texto
	ld hl,009f0h		;8309
	ld de,0832dh		;830c   ; 0
	jp escribe		;830f   ; un texto

; ----------------------------------------------------------------------
; DATOS texto_teclado: 1.- TECLADO
;   0x8312..0x831f  (13 bytes)
DATA_texto_teclado:
	defb 00bh,081h,031h,02eh,02dh,020h,054h,045h,043h,04ch,041h,044h,04fh	; 8312  ..1.- TECLADO

; ----------------------------------------------------------------------
; DATOS texto_joystick: 2.- JOYSTICK
;   0x831f..0x832d  (14 bytes)
DATA_texto_joystick:
	defb 00ch,0a1h,032h,02eh,02dh,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh	; 831f  ..2.- JOYSTICK

; ----------------------------------------------------------------------
; DATOS texto_jugar: 0.- JUGAR
;   0x832d..0x8338  (11 bytes)
DATA_texto_jugar:
	defb 009h,021h,030h,02eh,02dh,020h,04ah,055h,047h,041h,052h	; 832d  .!0.- JUGAR

; ======================================================================
; CODIGO 0x8338..0x8365  (45 bytes)
; ======================================================================


elige_el_joystick:		; Cambia de donde se lee
	ld hl,08127h		;8338   ; la rutina: E, igual que lee_el_teclado
	ld (08c63h),hl		;833b   ; guarda de donde se lee el mando
	ld a,081h		;833e
	ld (08320h),a		;8340
	ld a,0a1h		;8343
	ld (08313h),a		;8345
	ret			;8348   ; fin de elige_el_joystick
elige_el_teclado:		; Cambia de donde se lee
	ld hl,080f3h		;8349   ; la rutina: E, las cinco teclas
	ld (08c63h),hl		;834c   ; guarda de donde se lee el mando
	ld a,081h		;834f
	ld (08313h),a		;8351
	ld a,0a1h		;8354
	ld (08320h),a		;8356
	ret			;8359   ; fin de elige_el_teclado
lee_las_opciones:		; El 0, el 1 y el 2
	ld ix,08365h		;835a   ; fila y bit de cuatro
	ld e,000h		;835e
	ld b,004h		;8360
	jp una_del_mando		;8362   ; de cinco

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: Fila y bit de cuatro
;   0x8365..0x836d  (8 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,008h,0f0h,001h	; 8365  ........

; ----------------------------------------------------------------------
; DATOS texto_intentalo: INTENTALO DE NUEVO
;   0x836d..0x8381  (20 bytes)
DATA_texto_intentalo:
	defb 012h,0f1h,049h,04eh,054h,045h,04eh,054h,041h,04ch,04fh,020h,044h,045h,020h,04eh	; 836d  ..INTENTALO DE N
	defb 055h,045h,056h,04fh	; 837d

; ----------------------------------------------------------------------
; DATOS texto_pulsa_una_tecla: PULSA UNA TECLA
;   0x8381..0x8392  (17 bytes)
DATA_texto_pulsa_una_tecla:
	defb 00fh,0f1h,050h,055h,04ch,053h,041h,020h,055h,04eh,041h,020h,054h,045h,043h,04ch	; 8381  ..PULSA UNA TECL
	defb 041h	; 8391

; ----------------------------------------------------------------------
; DATOS barrios: Doce nombres de cinco letras
;   0x8392..0x83e6  (84 bytes)
DATA_barrios:
	defb 005h,071h,044h,041h,053h,041h,048h,005h,071h,042h,041h,052h,049h,04eh,005h,071h	; 8392  .qDASAH.qBARIN.q
	defb 041h,04ch,04fh,048h,045h,005h,071h,042h,041h,04ch,041h,042h,005h,071h,041h,04ch	; 83a2  ALOHE.qBALAB.qAL
	defb 04eh,041h,043h,005h,071h,054h,045h,053h,041h,046h,005h,071h,046h,041h,04ch,04fh	; 83b2  NAC.qTESAF.qFALO
	defb 04bh,005h,071h,044h,041h,04eh,045h,04bh,005h,071h,04bh,041h,04ch,045h,046h,005h	; 83c2  K.qDANEK.qKALEF.
	defb 071h,048h,041h,052h,049h,04eh,005h,071h,052h,045h,04ch,044h,04fh,005h,071h,053h	; 83d2  qHARIN.qRELDO.qS
	defb 041h,04ch,045h,041h	; 83e2

; ======================================================================
; CODIGO 0x83e6..0x8513  (301 bytes)
; ======================================================================


borra_la_pantalla:		; Los colores a negro
	ld hl,06000h		;83e6
	call apunta_para_escribir		;83e9   ; HL, la direccion de la VRAM
	ld bc,01800h		;83ec
borra_la_pantalla_1:
	ld a,011h		;83ef
	out (098h),a		;83f1   ; a la VRAM
	ex (sp),hl			;83f3   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;83f4   ; tiempo muerto: el VDP no va mas deprisa
	dec bc			;83f5   ; BC, una vuelta menos
	ld a,b			;83f6   ; queda algo en BC?
	or c			;83f7   ; cero si los dos bytes de BC lo son
	jr nz,borra_la_pantalla_1		;83f8   ; no: atras, a 0x83EF: a la VRAM
	ret			;83fa   ; fin de borra_la_pantalla
borra_el_bufer:		; Puntos y colores
	ld hl,03a20h		;83fb   ; los puntos de la calle, en la memoria
	ld de,03a21h		;83fe
	ld bc,01400h		;8401   ; 5120 bytes
	ld (hl),000h		;8404   ; 0, en los puntos de la calle, en la memoria
	ldir		;8406   ; copia los puntos de la calle, en la memoria
	ld hl,04e20h		;8408   ; los colores de la calle, en la memoria
	ld de,04e21h		;840b
	ld (hl),047h		;840e   ; 0x47, en los colores de la calle, en la memoria
	ld bc,0027fh		;8410   ; 639 bytes
	ldir		;8413   ; copia los colores de la calle, en la memoria
	ret			;8415   ; fin de borra_el_bufer
pinta_una_letra:		; Ocho lineas y su color
	push hl			;8416   ; guarda HL: hace falta para otra cosa
	ld l,a			;8417
	ld h,000h		;8418   ; H a cero, para multiplicar solo L
	add hl,hl			;841a   ; HL x 2, y quedan 2
	add hl,hl			;841b   ; HL x 2, y quedan 1
	add hl,hl			;841c   ; HL x 2, y ya esta
	ld de,05ca5h		;841d   ; 23717: para sumarlo
	add hl,de			;8420   ; HL + 23717: para sumarlo
	ex de,hl			;8421   ; HL pasa a DE, y al reves
	pop hl			;8422   ; HL otra vez: HL, la direccion de la VRAM
	di			;8423   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;8424   ; HL, la direccion de la VRAM
	ld b,008h		;8427   ; 8 vueltas
pinta_una_letra_1:
	ld a,(de)			;8429   ; lee el byte que toca: a la VRAM
	out (098h),a		;842a   ; a la VRAM
	ex (sp),hl			;842c   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;842d   ; tiempo muerto: el VDP no va mas deprisa
	inc de			;842e   ; DE al byte siguiente, para la proxima
	djnz pinta_una_letra_1		;842f   ; repite desde 0x8429, 8 vueltas: a la VRAM
	set 5,h		;8431   ; pone el bit 5 de H
	call apunta_para_escribir		;8433   ; HL, la direccion de la VRAM
	res 5,h		;8436   ; quita el bit 5 de H
	ld b,008h		;8438   ; 8 vueltas
	ex af,af'			;843a   ; guarda A en el otro juego: a la VRAM
pinta_una_letra_2:
	out (098h),a		;843b   ; a la VRAM
	ex (sp),hl			;843d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;843e   ; tiempo muerto: el VDP no va mas deprisa
	djnz pinta_una_letra_2		;843f   ; repite desde 0x843B, 8 vueltas: a la VRAM
	ei			;8441   ; vuelven las interrupciones, y con ellas la musica
	ex af,af'			;8442   ; recupera el A guardado
	ret			;8443   ; fin de pinta_una_letra
escribe:		; Un texto: cuantas letras, su color y las letras
	ld a,(de)			;8444   ; lee el byte que toca
	ld c,a			;8445
	inc de			;8446   ; DE al byte siguiente, que es el que toca
	ex af,af'			;8447   ; guarda A en el otro juego
	ld a,(de)			;8448   ; lee el byte que toca
	ex af,af'			;8449   ; recupera el A guardado
	inc de			;844a   ; DE al byte siguiente, que es el que toca
escribe_1:
	push bc			;844b   ; guarda BC mientras llama a pinta_una_letra y linea_de_letras_siguiente
	ld a,(de)			;844c   ; lee el byte que toca
	cp 020h		;844d   ; 0x20?
	jr c,escribe_3		;844f   ; si: adelante, a 0x8461: baja ocho puntos
	push hl			;8451   ; guarda HL mientras llama a pinta_una_letra
	push de			;8452   ; guarda DE mientras llama a pinta_una_letra
	call pinta_una_letra		;8453   ; ocho lineas y su color
	pop de			;8456   ; DE otra vez: baja ocho puntos
	pop hl			;8457   ; HL otra vez: baja ocho puntos
	call linea_de_letras_siguiente		;8458   ; baja ocho puntos
escribe_2:
	inc de			;845b   ; DE al byte siguiente, para la proxima
	pop bc			;845c   ; BC otra vez, como en 0x844B
	dec c			;845d
	jr nz,escribe_1		;845e   ; no: atras, a 0x844B
	ret			;8460   ; fin de escribe
escribe_3:
	ld b,a			;8461
escribe_4:
	call linea_de_letras_siguiente		;8462   ; baja ocho puntos
	djnz escribe_4		;8465   ; repite desde 0x8462, B vueltas: baja ocho puntos
	jr escribe_2		;8467   ; atras, a 0x845B
linea_de_letras_siguiente:		; Baja ocho puntos
	push bc			;8469   ; guarda BC: hace falta para otra cosa
	ld bc,00040h		;846a   ; 64: para sumarlo
	add hl,bc			;846d   ; HL + 64: para sumarlo
	pop bc			;846e   ; BC otra vez, como en 0x8469
	ld a,l			;846f   ; 64: para sumarlo, byte bajo, a A
	and 0c0h		;8470   ; 64: para sumarlo, byte bajo: solo los bits de 0xC0
	ret nz			;8472   ; sale de linea_de_letras_siguiente si no es cero
	ld a,h			;8473   ; 64: para sumarlo, byte alto, a A
	and 007h		;8474   ; 64: para sumarlo, byte alto: solo los bits de 7
	ret nz			;8476   ; sale de linea_de_letras_siguiente si no es cero
	push bc			;8477   ; guarda BC: hace falta para otra cosa
	ld bc,0f808h		;8478   ; 2040 menos, al sumarlo
	add hl,bc			;847b   ; 64: para sumarlo + 2040 menos, al sumarlo
	pop bc			;847c   ; BC otra vez, como en 0x8477
	ret			;847d   ; fin de linea_de_letras_siguiente
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;847e   ; las nueve filas
	ret nz			;8481   ; sale de espera_una_tecla si hay_alguna_tecla vuelve con NZ
	jr espera_una_tecla		;8482   ; hasta que haya alguna
espera_que_suelten:		; Hasta que no haya ninguna
	call hay_alguna_tecla		;8484   ; las nueve filas
	ret z			;8487   ; sale de espera_que_suelten si hay_alguna_tecla vuelve con Z
	jr espera_que_suelten		;8488   ; hasta que no haya ninguna
hay_alguna_tecla:		; Las nueve filas
	ld c,0f0h		;848a
hay_alguna_tecla_1:
	ld a,c			;848c
	out (0aah),a		;848d   ; que fila del teclado
	in a,(0a9h)		;848f   ; la fila del teclado
	cp 0ffh		;8491   ; es 0xFF? (la fila del teclado)
	ret nz			;8493   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;8494
	ld a,0f9h		;8495
	cp c			;8497
	ret z			;8498   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;8499   ; atras, a 0x848C: que fila del teclado
pausa:		; Con la H, hasta otra tecla
	ld a,0f3h		;849b
	out (0aah),a		;849d   ; que fila del teclado
	in a,(0a9h)		;849f   ; la fila del teclado
	bit 5,a		;84a1   ; bit 5 de A?
	ret nz			;84a3   ; sale de pausa si no es cero: la fila del teclado
	call espera_que_suelten		;84a4   ; hasta que no haya ninguna
	di			;84a7   ; sin interrupciones mientras: hasta que haya alguna
	call espera_una_tecla		;84a8   ; hasta que haya alguna
	ei			;84ab   ; vuelven las interrupciones, y con ellas la musica
	ret			;84ac   ; fin de pausa
escribe_los_creditos:		; Once lineas
	call borra_la_pantalla		;84ad   ; los colores a negro
	ld de,08513h		;84b0   ; once lineas
	ld hl,00050h		;84b3
	call escribe		;84b6   ; un texto
	ld de,08524h		;84b9
	ld hl,001e0h		;84bc
	call escribe		;84bf   ; un texto
	ld de,08532h		;84c2
	ld hl,00070h		;84c5
	call escribe		;84c8   ; un texto
	ld de,08541h		;84cb
	ld hl,009c0h		;84ce
	call escribe		;84d1   ; un texto
	ld de,0855ah		;84d4
	ld hl,00860h		;84d7
	call escribe		;84da   ; un texto
	ld de,08567h		;84dd
	ld hl,009f0h		;84e0
	call escribe		;84e3   ; un texto
	ld de,08572h		;84e6
	ld hl,00ab8h		;84e9
	call escribe		;84ec   ; un texto
	ld de,08587h		;84ef
	ld hl,00b78h		;84f2
	call escribe		;84f5   ; un texto
	ld de,08577h		;84f8
	ld hl,01280h		;84fb
	call escribe		;84fe   ; un texto
	ld de,08584h		;8501
	ld hl,01340h		;8504
	call escribe		;8507   ; un texto
	ld de,0857ch		;850a
	ld hl,01400h		;850d
	jp escribe		;8510   ; un texto

; ----------------------------------------------------------------------
; DATOS textos_de_los_creditos: Once lineas
;   0x8513..0x85b3  (160 bytes)
DATA_textos_de_los_creditos:
	defb 00fh,061h,050h,052h,04fh,047h,052h,041h,04dh,041h,044h,04fh,020h,050h,04fh,052h	; 8513  .aPROGRAMADO POR
	defb 03ah,00ch,0f1h,043h,041h,052h,04ch,04fh,053h,020h,041h,052h,049h,041h,053h,00dh	; 8523  :..CARLOS ARIAS.
	defb 061h,047h,052h,041h,046h,049h,043h,04fh,053h,020h,050h,04fh,052h,03ah,018h,0f1h	; 8533  aGRAFICOS POR:..
	defb 020h,020h,020h,020h,041h,043h,045h,01fh,01eh,052h,049h,043h,041h,052h,044h,04fh	; 8543      ACE..RICARDO
	defb 020h,043h,041h,04eh,043h,048h,04fh,00bh,061h,04dh,055h,053h,049h,043h,041h,020h	; 8553   CANCHO.aMUSICA 
	defb 050h,04fh,052h,03ah,009h,0f1h,047h,04fh,04dh,049h,04eh,04fh,04ch,041h,053h,003h	; 8563  POR:..GOMINOLAS.
	defb 071h,021h,022h,023h,003h,021h,026h,027h,028h,006h,0e1h,02fh,020h,031h,039h,038h	; 8573  q!"#.!&'(../ 198
	defb 038h,001h,0f1h,029h,002h,0f1h,024h,025h,000h,000h,000h,000h,000h,000h,000h,000h	; 8583  8..)..$%........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8593  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85a3  ................

; ----------------------------------------------------------------------
; DATOS cuenta_del_menu: Lo que falta para los creditos
;   0x85b3..0x85b5  (2 bytes)
DATA_cuenta_del_menu:
	defb 000h,000h	; 85b3

; ----------------------------------------------------------------------
; DATOS resto_85B5: Un trozo de programa que nadie ejecuta
;   0x85b5..0x85c6  (17 bytes)
DATA_resto_85B5:
	defb 021h,025h,081h,07eh,0d3h,0aah,0dbh,0a9h,023h,0a6h,0c0h,0cdh,084h,084h,0c3h,07eh	; 85b5  !%.~....#......~
	defb 084h	; 85c5

; ======================================================================
; CODIGO 0x85c6..0x8601  (59 bytes)
; ======================================================================


escribe_dos_cifras:		; Las de A, una encima de otra
	ld c,a			;85c6
	srl a		;85c7   ; A: entre 2
	srl a		;85c9   ; A: entre 2
	srl a		;85cb   ; A: entre 2
	srl a		;85cd   ; A: entre 2
	or 030h		;85cf   ; A, con los bits de 0x30 puestos
	push hl			;85d1   ; guarda HL mientras llama a pinta_una_letra
	call pinta_una_letra		;85d2   ; ocho lineas y su color
	pop hl			;85d5   ; HL otra vez, como en 0x85D1
	ld de,00040h		;85d6   ; 64: para sumarlo
	add hl,de			;85d9   ; HL + 64: para sumarlo
escribe_dos_cifras_1:
	ld a,c			;85da
escribe_una_cifra:		; La de abajo
	and 00fh		;85db   ; A: solo los bits de 0x0F
	or 030h		;85dd   ; A, con los bits de 0x30 puestos
	jp pinta_una_letra		;85df   ; ocho lineas y su color
cambia_el_escondite:		; La casa siguiente de las 47; el menu llega aqui segun la paridad del estado del VDP
	push de			;85e2   ; guarda DE: hace falta para otra cosa (la casa de Zoraida)
	push hl			;85e3   ; guarda HL: hace falta para otra cosa (la casa de Zoraida)
	ld hl,(088c7h)		;85e4   ; la casa de Zoraida
	ld de,00009h		;85e7   ; 9: para sumarlo
	add hl,de			;85ea   ; la casa siguiente
	ld de,05247h		;85eb
	ld a,l			;85ee   ; la casa de Zoraida, byte bajo, a A
	cp e			;85ef   ; la casa de Zoraida, byte bajo, contra E
	jr nz,cambia_el_escondite_1		;85f0   ; no: adelante, a 0x85F9: la casa de Zoraida
	ld a,h			;85f2   ; la casa de Zoraida, byte alto, a A
	cp d			;85f3   ; la casa de Zoraida, byte alto, contra D
	jr nz,cambia_el_escondite_1		;85f4   ; no: adelante, a 0x85F9: la casa de Zoraida
	ld hl,050a0h		;85f6   ; despues de la ultima, la primera
cambia_el_escondite_1:
	ld (088c7h),hl		;85f9   ; guarda la casa de Zoraida
	pop hl			;85fc   ; HL otra vez, como en 0x85E3
	pop de			;85fd   ; DE otra vez, como en 0x85E2
	pop af			;85fe   ; saca A y banderas, que se guardo antes de llegar aqui
	ei			;85ff   ; vuelven las interrupciones, y con ellas la musica
	ret			;8600   ; fin de cambia_el_escondite

; ----------------------------------------------------------------------
; DATOS resto_8601: Un trozo de cargador de cinta que nadie ejecuta
;   0x8601..0x86b9  (184 bytes)
DATA_resto_8601:
	defb 021h,0aah,086h,0e5h,0f5h,03eh,008h,0d3h,0abh,03eh,00eh,0d3h,0a0h,0f1h,014h,008h	; 8601  !....>...>......
	defb 015h,0f3h,03eh,005h,04fh,0bfh,0cdh,087h,086h,030h,0fbh,021h,015h,004h,010h,0feh	; 8611  ..>.O....0.!....
	defb 02bh,07ch,0b5h,020h,0f9h,0cdh,083h,086h,030h,0ech,006h,09ch,0cdh,083h,086h,030h	; 8621  +|. ....0......0
	defb 0e5h,03eh,0c6h,0b8h,030h,0e0h,024h,020h,0f1h,006h,0c9h,0cdh,087h,086h,030h,0d6h	; 8631  .>..0.$ ......0.
	defb 078h,0feh,0d4h,030h,0f4h,0cdh,087h,086h,0d0h,026h,000h,006h,0b0h,018h,018h,008h	; 8641  x..0.....&......
	defb 020h,005h,0ddh,075h,000h,018h,00ah,0cbh,019h,0adh,0c0h,079h,017h,04fh,013h,018h	; 8651   ..u.......y.O..
	defb 002h,0ddh,023h,01bh,008h,006h,0b2h,02eh,001h,0cdh,083h,086h,0d0h,03eh,0cbh,0b8h	; 8661  ..#..........>..
	defb 0cbh,015h,006h,0b0h,0d2h,06ah,086h,07ch,0adh,067h,07ah,0b3h,020h,0d1h,07ch,0feh	; 8671  .....j.|.gz. .|.
	defb 001h,0c9h,0cdh,087h,086h,0d0h,03eh,016h,03dh,020h,0fdh,0a7h,004h,000h,0c8h,03eh	; 8681  ......>.= .....>
	defb 000h,0dbh,0a2h,02fh,0a9h,0e6h,080h,0cah,08dh,086h,079h,02fh,04fh,0edh,05fh,0e6h	; 8691  .../......y/O._.
	defb 00fh,0d3h,099h,03eh,057h,0d3h,099h,037h,0c9h,01eh,013h,03eh,009h,0d3h,0abh,03eh	; 86a1  ...>W..7...>...>
	defb 001h,0d3h,099h,03eh,057h,0d3h,099h,0c9h	; 86b1  ...>W...

; ======================================================================
; CODIGO 0x86b9..0x86c8  (15 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	push af			;86b9   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;86ba   ; al VDP
	ld a,l			;86bc
	out (099h),a		;86bd   ; al VDP
	ld a,h			;86bf
	and 07fh		;86c0   ; A: solo los bits de 0x7F
	or 040h		;86c2   ; bit 6: es para escribir
	out (099h),a		;86c4   ; al VDP
	pop af			;86c6   ; A y banderas otra vez, como en 0x86B9
	ret			;86c7   ; fin de apunta_para_escribir

; ----------------------------------------------------------------------
; DATOS resto_86C8: Pone una direccion de VRAM para leer: nadie la llama
;   0x86c8..0x86e0  (24 bytes)
DATA_resto_86C8:
	defb 0dbh,099h,07dh,0d3h,099h,07ch,0e6h,03fh,0d3h,099h,0c9h,0cdh,0c8h,086h,0dbh,098h	; 86c8  ..}..|.?........
	defb 012h,013h,00bh,078h,0b1h,020h,0f7h,0c9h	; 86d8  ...x. ..

; ======================================================================
; CODIGO 0x86e0..0x8721  (65 bytes)
; ======================================================================


sube_a_la_vram:		; BC bytes de la memoria
	ex de,hl			;86e0   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;86e1   ; HL, la direccion de la VRAM
	ex de,hl			;86e4   ; HL pasa a DE: HL, la direccion de la VRAM
sube_a_la_vram_1:
	ld a,(hl)			;86e5   ; lee el byte que toca: a la VRAM
	out (098h),a		;86e6   ; a la VRAM
	inc hl			;86e8   ; HL al byte siguiente, para la proxima
	dec bc			;86e9   ; BC, una vuelta menos
	ld a,b			;86ea   ; queda algo en BC?
	or c			;86eb   ; cero si los dos bytes de BC lo son
	jr nz,sube_a_la_vram_1		;86ec   ; no: atras, a 0x86E5: a la VRAM
	ret			;86ee   ; fin de sube_a_la_vram
llena_la_vram:		; BC veces E
	call apunta_para_escribir		;86ef   ; HL, la direccion de la VRAM
	ex (sp),hl			;86f2   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;86f3   ; tiempo muerto: el VDP no va mas deprisa
llena_la_vram_1:
	ld a,e			;86f4
	out (098h),a		;86f5   ; a la VRAM
	dec bc			;86f7   ; BC, una vuelta menos
	ld a,b			;86f8   ; queda algo en BC?
	or c			;86f9   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;86fa   ; no: atras, a 0x86F4: a la VRAM
	ret			;86fc   ; fin de llena_la_vram
prepara_la_pantalla:		; Registros, puntos, colores y casillas
	call pon_los_registros		;86fd   ; los ocho del VDP
	call borra_los_puntos		;8700   ; A cero
	call casillas_en_orden		;8703   ; por columnas dentro de cada tercio
	ld b,0f1h		;8706
	call llena_los_colores		;8708   ; con el valor B
	jp enciende_la_pantalla		;870b   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;870e
	ld hl,08721h		;8710   ; del 7 al 0
	ld b,008h		;8713
pon_los_registros_1:
	outi		;8715
	ld a,b			;8717
	or 080h		;8718   ; A, con los bits de 0x80 puestos
	out (c),a		;871a
	and 07fh		;871c   ; A: solo los bits de 0x7F
	jr nz,pon_los_registros_1		;871e   ; no: atras, a 0x8715
	ret			;8720   ; fin de pon_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0x8721..0x8729  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 8721  ..6.....

; ======================================================================
; CODIGO 0x8729..0x8822  (249 bytes)
; ======================================================================


borra_los_puntos:		; A cero
	ld hl,00000h		;8729
	ld de,04000h		;872c
	ld b,000h		;872f   ; 0 vueltas
	jr llena_los_colores_1		;8731   ; adelante, a 0x873B: HL, la direccion de la VRAM
llena_los_colores:		; Con el valor B
	ld hl,02000h		;8733
	ld de,01800h		;8736
	ld b,011h		;8739   ; 17 vueltas
llena_los_colores_1:
	call apunta_para_escribir		;873b   ; HL, la direccion de la VRAM
	ld c,098h		;873e
llena_los_colores_2:
	out (c),b		;8740
	dec de			;8742   ; DE, una vuelta menos
	ld a,d			;8743   ; queda algo en DE?
	or e			;8744   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;8745   ; no: atras, a 0x8740
	ret			;8747   ; fin de llena_los_colores
casillas_en_orden:		; Por columnas dentro de cada tercio
	ld hl,01800h		;8748
	call apunta_para_escribir		;874b   ; HL, la direccion de la VRAM
	ld a,098h		;874e
	ld b,003h		;8750   ; 3 vueltas
casillas_en_orden_1:
	xor a			;8752   ; A a cero, y sin acarreo
casillas_en_orden_2:
	out (c),a		;8753
	add a,008h		;8755   ; A + 8
	jr nc,casillas_en_orden_2		;8757   ; no: atras, a 0x8753
	inc a			;8759
	cp 008h		;875a   ; 8?
	jr nz,casillas_en_orden_2		;875c   ; no: atras, a 0x8753
	djnz casillas_en_orden_1		;875e   ; repite desde 0x8752, 3 vueltas
	ret			;8760   ; fin de casillas_en_orden
enciende_la_pantalla:		; Registro 1
	ld c,099h		;8761
	ld b,0e2h		;8763
	out (c),b		;8765
	ld b,081h		;8767   ; 129 vueltas
	out (c),b		;8769
	ret			;876b   ; fin de enciende_la_pantalla
interrupcion_de_la_partida:		; Corre el reloj y, si hay un efecto apuntado, lo pone
	di			;876c   ; sin interrupciones mientras: al VDP
	push af			;876d   ; guarda A y banderas mientras llama a manda_un_efecto
	in a,(099h)		;876e   ; al VDP
	and a			;8770   ; es cero? (al VDP)
	jp p,interrupcion_de_la_partida_2		;8771   ; no era la del chip de video
	push ix		;8774   ; guarda IX mientras llama a manda_un_efecto
	push iy		;8776   ; guarda IY mientras llama a manda_un_efecto
	push hl			;8778   ; guarda HL mientras llama a manda_un_efecto
	push de			;8779   ; guarda DE mientras llama a manda_un_efecto
	push bc			;877a   ; guarda BC mientras llama a manda_un_efecto
	exx			;877b   ; cambia al otro juego de registros
	ex af,af'			;877c   ; guarda A en el otro juego
	push af			;877d   ; guarda A y banderas mientras llama a manda_un_efecto
	push hl			;877e   ; guarda HL mientras llama a manda_un_efecto
	push de			;877f   ; guarda DE mientras llama a manda_un_efecto
	push bc			;8780   ; guarda BC mientras llama a manda_un_efecto
	call ficha_mas_atras_3		;8781   ; adelante, a 0x9300
	ld a,(08822h)		;8784   ; el efecto pedido
	cp 0ffh		;8787   ; es 0xFF? (el efecto pedido)
	jr z,interrupcion_de_la_partida_1		;8789   ; si: adelante, a 0x879F
	add a,a			;878b   ; x 2: el efecto pedido
	ld e,a			;878c   ; el efecto pedido + el efecto pedido, a E
	ld d,000h		;878d   ; D a cero: solo cuenta E
	ld hl,08827h		;878f   ; donde esta cada uno de los ocho
	add hl,de			;8792   ; donde esta cada uno de los ocho + DE
	ld e,(hl)			;8793   ; E, byte bajo de donde esta cada uno de los ocho
	inc hl			;8794   ; HL al byte siguiente de donde esta cada uno de los ocho
	ld d,(hl)			;8795   ; D, byte alto de donde esta cada uno de los ocho
	ex de,hl			;8796   ; HL pasa a DE: donde esta cada uno de los ocho
	ld a,0ffh		;8797   ; 0xFF, para el efecto pedido
	ld (08822h),a		;8799   ; guarda el efecto pedido
	call manda_un_efecto		;879c   ; los registros del chip
interrupcion_de_la_partida_1:
	pop bc			;879f   ; BC otra vez, como en 0x8780
	pop de			;87a0   ; DE otra vez, como en 0x877F
	pop hl			;87a1   ; HL otra vez, como en 0x877E
	pop af			;87a2   ; A y banderas otra vez, como en 0x877D
	ex af,af'			;87a3   ; recupera el A guardado
	exx			;87a4   ; vuelve a los de antes
	pop bc			;87a5   ; BC otra vez, como en 0x877A
	pop de			;87a6   ; DE otra vez, como en 0x8779
	pop hl			;87a7   ; HL otra vez, como en 0x8778
	pop iy		;87a8   ; IY otra vez, como en 0x8776
	pop ix		;87aa   ; IX otra vez, como en 0x8774
interrupcion_de_la_partida_2:
	pop af			;87ac   ; A y banderas otra vez, como en 0x876D
	ei			;87ad   ; vuelven las interrupciones, y con ellas la musica
	ret			;87ae   ; fin de interrupcion_de_la_partida
manda_un_efecto:		; Los registros del chip
	ld b,(hl)			;87af
	inc hl			;87b0   ; HL al byte siguiente, que es el que toca
manda_un_efecto_1:
	push bc			;87b1   ; guarda BC: hace falta para otra cosa (elige el registro del PSG)
	ld a,(hl)			;87b2   ; lee el byte que toca
	inc hl			;87b3   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;87b4
	inc hl			;87b5   ; HL al byte siguiente, para la proxima
	out (0a0h),a		;87b6   ; elige el registro del PSG
	ld a,c			;87b8
	out (0a1h),a		;87b9   ; su valor
	pop bc			;87bb   ; BC otra vez, como en 0x87B1
	djnz manda_un_efecto_1		;87bc   ; repite desde 0x87B1, B vueltas
	ret			;87be   ; fin de manda_un_efecto
interrupcion_del_menu:		; La musica, o el sorteo del escondite
	di			;87bf   ; sin interrupciones mientras: al VDP
	push af			;87c0   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;87c1   ; al VDP
	and a			;87c3   ; mira la paridad
	jp pe,cambia_el_escondite		;87c4   ; el estado vale casi siempre 0xC4, impar; si alguien ya lo ha leido en ese cuadro vale 0x9F, par: en vez de musica, el escondite cambia de casa
	push bc			;87c7   ; guarda BC mientras llama a toca_la_musica
	push de			;87c8   ; guarda DE mientras llama a toca_la_musica
	push hl			;87c9   ; guarda HL mientras llama a toca_la_musica
	exx			;87ca   ; cambia al otro juego de registros
	ex af,af'			;87cb   ; guarda A en el otro juego
	push af			;87cc   ; guarda A y banderas mientras llama a toca_la_musica
	push bc			;87cd   ; guarda BC mientras llama a toca_la_musica
	push de			;87ce   ; guarda DE mientras llama a toca_la_musica
	push hl			;87cf   ; guarda HL mientras llama a toca_la_musica
	push ix		;87d0   ; guarda IX mientras llama a toca_la_musica
	push iy		;87d2   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;87d4   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;87d7   ; IY otra vez, como en 0x87D2
	pop ix		;87d9   ; IX otra vez, como en 0x87D0
	pop hl			;87db   ; HL otra vez, como en 0x87CF
	pop de			;87dc   ; DE otra vez, como en 0x87CE
	pop bc			;87dd   ; BC otra vez, como en 0x87CD
	pop af			;87de   ; A y banderas otra vez, como en 0x87CC
	exx			;87df   ; vuelve a los de antes
	ex af,af'			;87e0   ; recupera el A guardado
	pop hl			;87e1   ; HL otra vez, como en 0x87C9
	pop de			;87e2   ; DE otra vez, como en 0x87C8
	pop bc			;87e3   ; BC otra vez, como en 0x87C7
	pop af			;87e4   ; A y banderas otra vez, como en 0x87C0
	ei			;87e5   ; vuelven las interrupciones, y con ellas la musica
	ret			;87e6   ; fin de interrupcion_del_menu
empieza_la_musica:		; Las tres voces, y la interrupcion del menu
	di			;87e7   ; sin interrupciones mientras: la rutina
	ld a,0c3h		;87e8
	ld (00038h),a		;87ea
	ld hl,interrupcion_del_menu		;87ed   ; la rutina: la musica, o el sorteo del escondite
	ld (00039h),hl		;87f0
	ld de,0706ch		;87f3
	xor a			;87f6   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;87f7   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,07089h		;87fa
	inc a			;87fd
	call prepara_la_voz		;87fe   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,070cch		;8801
	inc a			;8804
	call prepara_la_voz		;8805   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;8808   ; vuelven las interrupciones, y con ellas la musica
	ret			;8809   ; fin de empieza_la_musica
calla_las_tres_voces:		; Las tres, a una partitura vacia
	ld de,00000h		;880a
	xor a			;880d   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;880e   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;8811
	ld a,001h		;8814
	call prepara_la_voz		;8816   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;8819
	ld a,002h		;881c
	call prepara_la_voz		;881e   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;8821   ; fin de calla_las_tres_voces

; ----------------------------------------------------------------------
; DATOS efecto_pedido: 255, ninguno
;   0x8822..0x8823  (1 bytes)
DATA_efecto_pedido:
	defb 0ffh	; 8822

; ----------------------------------------------------------------------
; DATOS suelto_8823: Cuatro bytes que nadie usa
;   0x8823..0x8827  (4 bytes)
DATA_suelto_8823:
	defb 022h,088h,000h,001h	; 8823

; ----------------------------------------------------------------------
; DATOS efectos: Donde esta cada uno de los ocho
;   0x8827..0x8837  (16 bytes)
DATA_efectos:
	defb 037h,088h,08dh,088h,09ch,088h,055h,088h,046h,088h,080h,088h,064h,088h,071h,088h	; 8827  7.....U.F...d.q.

; ----------------------------------------------------------------------
; DATOS registros_de_los_efectos: Cuantos, y parejas de registro y valor
;   0x8837..0x88ab  (116 bytes)
DATA_registros_de_los_efectos:
	defb 007h,004h,032h,005h,003h,00ah,010h,00bh,032h,00ch,003h,00dh,001h,007h,03bh,007h	; 8837  ..2.....2.....;.
	defb 002h,04ah,003h,000h,009h,010h,00bh,000h,00ch,007h,00dh,001h,007h,03dh,007h,000h	; 8847  .J...........=..
	defb 04ah,001h,002h,008h,010h,00bh,000h,00ch,005h,00dh,001h,007h,03eh,006h,006h,01eh	; 8857  J...........>...
	defb 009h,010h,00bh,0ffh,00ch,005h,00dh,001h,007h,02fh,007h,004h,000h,005h,00fh,00ah	; 8867  ........./......
	defb 010h,00bh,000h,00ch,032h,00dh,001h,007h,03bh,006h,006h,00ah,009h,010h,00bh,000h	; 8877  ....2...;.......
	defb 00ch,01eh,00dh,001h,007h,02fh,007h,000h,000h,001h,007h,008h,010h,00bh,000h,00ch	; 8887  ...../..........
	defb 01eh,00dh,001h,007h,03eh,007h,000h,000h,001h,00ah,008h,010h,00bh,000h,00ch,01eh	; 8897  ....>...........
	defb 00dh,001h,007h,03eh	; 88a7

; ----------------------------------------------------------------------
; DATOS variables: Las del juego
;   0x88ab..0x88ef  (68 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88ab  ................
	defb 000h,000h,000h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88db  ................
	defb 000h,000h,000h,000h	; 88eb

; ----------------------------------------------------------------------
; DATOS pasos_de_cada_uno: Los cuatro dibujos de cada figura: el tuareg de
;   lado, de frente y de espaldas, el vecino, el de la ventana, el confidente,
;   el ladron, el guardian y el tiesto roto
;   0x88ef..0x893d  (78 bytes)
DATA_pasos_de_cada_uno:
	defb 000h,000h,0d3h,070h,0c3h,071h,0b3h,072h,0a3h,073h,0b3h,072h,0c3h,071h,093h,074h	; 88ef  ...p.q.r.s.r.q.t
	defb 083h,075h,073h,076h,083h,075h,063h,077h,053h,078h,043h,079h,053h,078h,033h,07ah	; 88ff  .usv.ucwSxCySx3z
	defb 023h,07bh,013h,07ch,023h,07bh,005h,06ah,095h,06ah,025h,06bh,08ah,0dbh,07ah,0dch	; 890f  #{.|#{.j.j%k..z.
	defb 06ah,0ddh,07ah,0dch,0dah,0d6h,0eah,0d5h,0cah,0d7h,0eah,0d5h,0bah,0d8h,0aah,0d9h	; 891f  j.z.............
	defb 09ah,0dah,0aah,0d9h,005h,064h,095h,064h,025h,065h,095h,064h,005h,064h	; 892f  .....d.d%e.d.d

; ----------------------------------------------------------------------
; DATOS suelos: Siete, de dieciseis bloques
;   0x893d..0x89ad  (112 bytes)
DATA_suelos:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,002h,000h,000h,000h,000h,000h	; 893d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 894d  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,003h,003h,002h,000h,000h,000h,000h,000h	; 895d  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; 896d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,004h,004h,004h,004h,004h,004h	; 897d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,004h,004h,004h,004h,004h	; 898d  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 899d  ................

; ======================================================================
; CODIGO 0x89ad..0x8a84  (215 bytes)
; ======================================================================


arranque:		; Pila, pantalla y las salidas de la ciudad
	di			;89ad   ; sin interrupciones mientras: la pila del BASIC
	ld (08a8ah),sp		;89ae   ; guarda la pila del BASIC
	ld sp,06bcbh		;89b2
	ld hl,050a0h		;89b5
	ld (088c7h),hl		;89b8   ; guarda la casa de Zoraida
	call prepara_la_pantalla		;89bb   ; registros, puntos, colores y casillas
	ld sp,06bcbh		;89be
	call tabla_de_bytes_girados		;89c1   ; 256, en 0x7F00
	call prepara_las_salidas		;89c4   ; las de cada cruce, en medios bytes
al_menu:		; Musica, menu y preparar la partida entera
	call empieza_la_musica		;89c7   ; las tres voces, y la interrupcion del menu
	di			;89ca   ; sin interrupciones mientras: los colores a negro
	ld sp,06bcbh		;89cb
	call borra_la_pantalla		;89ce   ; los colores a negro
	call borra_el_bufer		;89d1   ; puntos y colores
	call menu		;89d4   ; teclado, joystick y jugar
	call calla_las_tres_voces		;89d7   ; las tres, a una partitura vacia
	ei			;89da   ; vuelven las interrupciones, y con ellas la musica
	halt			;89db
	di			;89dc   ; sin interrupciones mientras: Y un guardian en cada casa menos en dos
	call prepara_a_la_gente		;89dd   ; Y un guardian en cada casa menos en dos
	call enfada_al_barrio_de_zoraida		;89e0   ; desde el principio
	call casas_como_al_principio		;89e3   ; copia quien hay dentro de cada una
	call reparte_a_la_gente		;89e6   ; cada uno en su barrio, al azar
	ld bc,02020h		;89e9
	ld hl,01020h		;89ec
	ld de,05f85h		;89ef
	call pinta_un_dibujo		;89f2   ; B columnas y C lineas de DE, en HL de la VRAM
	ld bc,00420h		;89f5
	ld hl,03020h		;89f8
	call pinta_colores		;89fb   ; cada byte de DE, ocho veces
	ld bc,00301h		;89fe
	ld hl,030a8h		;8a01
	ld de,08001h		;8a04
	call pinta_colores		;8a07   ; cada byte de DE, ocho veces
	call empieza_la_partida		;8a0a   ; 400 monedas, las diez, y lejos de Zoraida
	call escribe_el_marcador		;8a0d   ; energia, dinero, brujula y hora
	di			;8a10   ; sin interrupciones mientras: la rutina
	ld hl,0876ch		;8a11   ; la rutina: corre el reloj y, si hay un efecto apuntado, lo pone
	ld (00039h),hl		;8a14
	ei			;8a17   ; vuelven las interrupciones, y con ellas la musica
llega_a_un_cruce:		; Mira que puertas hay
	ld sp,06bcbh		;8a18
	call mira_que_puertas_hay		;8a1b   ; hotel, comidas y armeria de este cruce
	call mira_si_hay_casa		;8a1e   ; de las 47
entra_en_una_casa:		; Empieza sin nadie en la calle
	call oscurece_la_calle		;8a21   ; los colores a negro
	call sin_disparos_ni_tiesto		;8a24   ; todo a cero
	call escribe_el_barrio		;8a27   ; de doce
pinta_la_calle:		; Las cuatro fachadas y el suelo
	call monta_la_calle		;8a2a   ; en la memoria, con sus colores
	call pinta_el_suelo		;8a2d   ; mas oscuro de noche, y negro donde no sigue la calle
	call aparta_a_los_que_estan_lejos		;8a30   ; solo se mueven los de los cruces de al lado
	call ensenia_los_puntos		;8a33   ; los tres tercios del dibujo de la memoria
	call ensenia_los_colores		;8a36   ; los tres tercios
a_la_vuelta:		; De aqui a la vuelta de la partida
	jp noche_o_dia		;8a39   ; el color de la noche, y a la vuelta
vuelta_de_la_partida:		; Un cuadro
	call 07d03h		;8a3c
	call vacia_la_lista_de_pintar		;8a3f   ; treinta
	ld a,(088deh)		;8a42   ; a que lado mira la calle, y hacia donde no puede andar
	and 0f0h		;8a45   ; a que lado mira la calle: solo los bits de 0xF0
	ld (088deh),a		;8a47   ; guarda a que lado mira la calle, y hacia donde no puede andar
	call mueve_a_la_gente		;8a4a   ; los 182
	call mueve_al_tuareg		;8a4d   ; mando, puertas, y ponerlo en la lista de pintar
	call disparos_contra_el_tuareg		;8a50   ; cada uno quita cuatro de energia
	call cae_el_tiesto		;8a53   ; Y si da, quita cuatro de energia
	call vuelan_los_disparos		;8a56   ; los cinco
	call pinta_la_lista		;8a59   ; todas las figuras apuntadas
	call pinta_el_bocadillo		;8a5c   ; guarda lo de detras
	call ensenia_el_precio_de_la_comida		;8a5f   ; mientras se esta delante
	call ensenia_el_precio_del_hotel		;8a62   ; mientras se esta delante
	call pasa_el_cansancio		;8a65   ; cada 250 vueltas, uno menos de energia
	call ensenia_los_puntos		;8a68   ; los tres tercios del dibujo de la memoria
	call pausa		;8a6b   ; con la H, hasta otra tecla
	call apunta_las_fachadas_tocadas		;8a6e   ; para reponer solo esas
	call repone_lo_de_detras_del_tiesto		;8a71   ; -
	call quita_el_bocadillo		;8a74   ; repone lo de detras
	call repone_las_fachadas		;8a77   ; las que han tapado las figuras
	ld a,0f5h		;8a7a
	out (0aah),a		;8a7c   ; que fila del teclado
	in a,(0a9h)		;8a7e   ; la fila del teclado
	bit 6,a		;8a80   ; la Y
	jr a_la_vuelta		;8a82   ; pero el salto ya no pregunta: detras quedo la vuelta al BASIC

; ----------------------------------------------------------------------
; DATOS vuelta_al_basic: Repone la pila y vuelve: ya no se llega
;   0x8a84..0x8a8c  (8 bytes)
DATA_vuelta_al_basic:
	defb 0edh,07bh,08ah,08ah,0fbh,0c9h,000h,000h	; 8a84  .{......

; ======================================================================
; CODIGO 0x8a8c..0x8bec  (352 bytes)
; ======================================================================


monta_la_calle:		; En la memoria, con sus colores
	exx			;8a8c   ; cambia al otro juego de registros: los colores de la calle, en la memoria
	ld de,04e20h		;8a8d   ; los colores de la calle, en la memoria
	exx			;8a90   ; vuelve a los de antes: los puntos de la calle, en la memoria
	ld de,03a20h		;8a91   ; los puntos de la calle, en la memoria
	ld ix,(088e9h)		;8a94   ; la ficha del cruce
	ld b,004h		;8a98   ; 4 vueltas
monta_la_calle_1:
	push bc			;8a9a   ; guarda BC mientras llama a donde_esta_la_fachada y una_fachada
	exx			;8a9b   ; cambia al otro juego de registros: seis bytes cada
	push de			;8a9c   ; guarda DE mientras llama a donde_esta_la_fachada y una_fachada
	exx			;8a9d   ; vuelve a los de antes: seis bytes cada
	call donde_esta_la_fachada		;8a9e   ; seis bytes cada una
	push de			;8aa1   ; guarda DE mientras llama a una_fachada
	ld bc,00203h		;8aa2
	call una_fachada		;8aa5   ; dos bloques de ancho y tres de alto
	pop de			;8aa8   ; DE otra vez, como en 0x8AA1
	ld hl,00008h		;8aa9   ; 8: a lo que se suma
	add hl,de			;8aac   ; 8: a lo que se suma + DE
	ex de,hl			;8aad   ; HL pasa a DE, y al reves
	exx			;8aae   ; cambia al otro juego de registros
	pop de			;8aaf   ; DE otra vez, como en 0x8A9C
	ld hl,00008h		;8ab0   ; 8: a lo que se suma
	add hl,de			;8ab3   ; 8: a lo que se suma + DE
	ex de,hl			;8ab4   ; HL pasa a DE, y al reves
	exx			;8ab5   ; vuelve a los de antes: dieciseis bytes cada uno
	inc ix		;8ab6   ; IX al byte siguiente
	pop bc			;8ab8   ; BC otra vez: dieciseis bytes cada uno
	djnz monta_la_calle_1		;8ab9   ; repite desde 0x8A9A, 4 vueltas: seis bytes cada
	call donde_esta_el_suelo		;8abb   ; dieciseis bytes cada uno
	exx			;8abe   ; cambia al otro juego de registros: 16 vueltas
	ld de,05060h		;8abf
	exx			;8ac2   ; vuelve a los de antes: 16 vueltas
	ld de,04c20h		;8ac3
	ld b,010h		;8ac6   ; 16 vueltas
monta_la_calle_2:
	push bc			;8ac8   ; guarda BC mientras llama a donde_esta_el_bloque_chico y pinta_un_bloque_chico
	ld a,(hl)			;8ac9   ; lee el byte que toca
	push hl			;8aca   ; guarda HL mientras llama a donde_esta_el_bloque_chico y pinta_un_bloque_chico
	call donde_esta_el_bloque_chico		;8acb   ; 36 bytes cada uno
	call pinta_un_bloque_chico		;8ace   ; sus 16 lineas y sus colores
	ld hl,0fe02h		;8ad1   ; 0xFE02: a lo que se suma
	add hl,de			;8ad4   ; 0xFE02: a lo que se suma + DE
	ex de,hl			;8ad5   ; HL pasa a DE, y al reves
	exx			;8ad6   ; cambia al otro juego de registros
	ld hl,0ffc2h		;8ad7   ; 0xFFC2: a lo que se suma
	add hl,de			;8ada   ; 0xFFC2: a lo que se suma + 0xFE02: a lo que se suma
	ex de,hl			;8adb   ; HL pasa a DE, y al reves
	exx			;8adc   ; vuelve a los de antes
	pop hl			;8add   ; HL otra vez, como en 0x8ACA
	inc hl			;8ade   ; HL al byte siguiente, para la proxima
	pop bc			;8adf   ; BC otra vez, como en 0x8AC8
	djnz monta_la_calle_2		;8ae0   ; repite desde 0x8AC8, 16 vueltas: 36 bytes cada uno
	ret			;8ae2   ; fin de monta_la_calle
una_fachada:		; Dos bloques de ancho y tres de alto
	push bc			;8ae3   ; guarda BC mientras llama a donde_esta_el_bloque_grande y pinta_un_bloque_grande
	exx			;8ae4   ; cambia al otro juego de registros
	push de			;8ae5   ; guarda DE, que saldra en HL
	exx			;8ae6   ; vuelve a los de antes
	push de			;8ae7   ; guarda DE mientras llama a donde_esta_el_bloque_grande y pinta_un_bloque_grande
una_fachada_1:
	push bc			;8ae8   ; guarda BC mientras llama a donde_esta_el_bloque_grande y pinta_un_bloque_grande
	ld a,(hl)			;8ae9   ; lee el byte que toca
	push hl			;8aea   ; guarda HL mientras llama a donde_esta_el_bloque_grande y pinta_un_bloque_grande
	call donde_esta_el_bloque_grande		;8aeb   ; 144 bytes cada uno
	call pinta_un_bloque_grande		;8aee   ; sus 32 lineas y sus colores
	ld hl,0fc04h		;8af1   ; 0xFC04: a lo que se suma
	add hl,de			;8af4   ; 0xFC04: a lo que se suma + DE
	ex de,hl			;8af5   ; HL pasa a DE, y al reves
	exx			;8af6   ; cambia al otro juego de registros
	ld hl,0ff84h		;8af7   ; 0xFF84: a lo que se suma
	add hl,de			;8afa   ; 0xFF84: a lo que se suma + 0xFC04: a lo que se suma
	ex de,hl			;8afb   ; HL pasa a DE, y al reves
	exx			;8afc   ; vuelve a los de antes
	pop hl			;8afd   ; HL otra vez, como en 0x8AEA
	inc hl			;8afe   ; HL al byte siguiente, para la proxima
	pop bc			;8aff   ; BC otra vez, como en 0x8AE8
	djnz una_fachada_1		;8b00   ; repite desde 0x8AE8, B vueltas: 144 bytes cada uno
	pop de			;8b02   ; DE otra vez, como en 0x8AE7
	ld a,d			;8b03
	add a,004h		;8b04   ; A + 4
	ld d,a			;8b06
	exx			;8b07   ; cambia al otro juego de registros
	pop hl			;8b08   ; HL, con lo que habia en DE
	ld de,00080h		;8b09   ; 128: para sumarlo
	add hl,de			;8b0c   ; HL + 128: para sumarlo
	ex de,hl			;8b0d   ; HL pasa a DE, y al reves
	exx			;8b0e   ; vuelve a los de antes
	pop bc			;8b0f   ; BC otra vez, como en 0x8AE3
	dec c			;8b10
	jr nz,una_fachada		;8b11   ; no: dos bloques de ancho y tres de alto
	ret			;8b13   ; fin de una_fachada
pinta_un_bloque_grande:		; Sus 32 lineas y sus colores
	call copia_32_por_32		;8b14   ; cuatro bytes por linea
	jp colores_del_bloque_grande		;8b17   ; cuatro por cuatro, al bufer
copia_32_por_32:		; Cuatro bytes por linea
	ld a,020h		;8b1a
copia_32_por_32_1:
	ldi		;8b1c   ; copia un byte
	ldi		;8b1e   ; copia un byte
	ldi		;8b20   ; copia un byte
	ldi		;8b22   ; copia un byte
	ld bc,0001ch		;8b24   ; 28: para sumarlo
	ex de,hl			;8b27   ; HL pasa a DE, y al reves
	add hl,bc			;8b28   ; HL + 28: para sumarlo
	ex de,hl			;8b29   ; HL pasa a DE, y al reves
	dec a			;8b2a
	jr nz,copia_32_por_32_1		;8b2b   ; no: atras, a 0x8B1C
	ret			;8b2d   ; fin de copia_32_por_32
pinta_un_bloque_chico:		; Sus 16 lineas y sus colores
	ld a,010h		;8b2e
pinta_un_bloque_chico_1:
	ldi		;8b30   ; copia un byte
	ldi		;8b32   ; copia un byte
	ld bc,0001eh		;8b34   ; 30: para sumarlo
	ex de,hl			;8b37   ; HL pasa a DE, y al reves
	add hl,bc			;8b38   ; HL + 30: para sumarlo
	ex de,hl			;8b39   ; HL pasa a DE, y al reves
	dec a			;8b3a
	jr nz,pinta_un_bloque_chico_1		;8b3b   ; no: atras, a 0x8B30
	jp colores_del_bloque_chico		;8b3d   ; dos por dos, al bufer
donde_esta_el_bloque_grande:		; 144 bytes cada uno
	ld a,(hl)			;8b40   ; lee el byte que toca
	ld l,a			;8b41
	ld h,000h		;8b42   ; H a cero, para multiplicar solo L
	ld b,004h		;8b44   ; 4 vueltas
donde_esta_el_bloque_grande_1:
	add hl,hl			;8b46   ; HL x 2, y ya esta
	djnz donde_esta_el_bloque_grande_1		;8b47   ; repite desde 0x8B46, 4 vueltas
	push hl			;8b49   ; guarda HL, que saldra en BC
	add hl,hl			;8b4a   ; HL x 2, y quedan 2
	add hl,hl			;8b4b   ; HL x 2, y quedan 1
	add hl,hl			;8b4c   ; HL x 2, y ya esta
	pop bc			;8b4d   ; BC, con lo que habia en HL
	add hl,bc			;8b4e   ; HL + BC
	ld bc,0adcch		;8b4f
	add hl,bc			;8b52   ; HL + cincuenta y cuatro, de 32 por 32
	ret			;8b53   ; fin de donde_esta_el_bloque_grande
donde_esta_el_bloque_chico:		; 36 bytes cada uno
	ld a,(hl)			;8b54   ; lee el byte que toca
	ld l,a			;8b55
	ld h,000h		;8b56   ; H a cero, para multiplicar solo L
	add hl,hl			;8b58   ; HL x 2, y quedan 1
	add hl,hl			;8b59   ; HL x 2, y ya esta
	push hl			;8b5a   ; guarda HL, que saldra en BC
	add hl,hl			;8b5b   ; HL x 2, y quedan 2
	add hl,hl			;8b5c   ; HL x 2, y quedan 1
	add hl,hl			;8b5d   ; HL x 2, y ya esta
	pop bc			;8b5e   ; BC, con lo que habia en HL
	add hl,bc			;8b5f   ; HL + BC
	ld bc,0cc2ch		;8b60
	add hl,bc			;8b63   ; HL + cinco, de 16 por 16
	ret			;8b64   ; fin de donde_esta_el_bloque_chico
donde_esta_la_fachada:		; Seis bytes cada una
	ld l,(ix+000h)		;8b65   ; la primera fachada
	ld h,000h		;8b68   ; H a cero, para multiplicar solo L
	add hl,hl			;8b6a   ; x 2: la primera fachada
	ld c,l			;8b6b   ; la primera fachada, a C
	ld b,000h		;8b6c   ; B a cero: solo cuenta C
	add hl,hl			;8b6e   ; x 2: la primera fachada
	add hl,bc			;8b6f   ; HL + BC
	ld bc,0cce0h		;8b70
	add hl,bc			;8b73   ; HL + cien
	ret			;8b74   ; fin de donde_esta_la_fachada
donde_esta_el_suelo:		; Dieciseis bytes cada uno
	ld a,(ix+000h)		;8b75   ; la primera fachada
	add a,a			;8b78   ; x 16: la primera fachada
	add a,a			;8b79   ; x 16: la primera fachada
	add a,a			;8b7a   ; x 16: la primera fachada
	add a,a			;8b7b   ; x 16: la primera fachada
	ld c,a			;8b7c   ; la primera fachada + la + la + la primera fachada, a C
	ld b,000h		;8b7d   ; B a cero: solo cuenta C
	ld hl,0893dh		;8b7f   ; siete, de dieciseis bloques
	add hl,bc			;8b82   ; siete, de dieciseis bloques + BC
	ret			;8b83   ; fin de donde_esta_el_suelo
pinta_una_figura:		; Con mascara, corrida punto a punto
	ld (088d2h),bc		;8b84   ; guarda el sitio de la figura
	push hl			;8b88   ; guarda HL, que saldra en BC
	push de			;8b89   ; guarda DE mientras llama a linea_del_bufer
	call linea_del_bufer		;8b8a   ; HL, los puntos de la casilla B, C
	pop de			;8b8d   ; DE otra vez: para los bordes
	call prepara_la_mascara		;8b8e   ; para los bordes
	ld a,(088d2h)		;8b91   ; el sitio de la figura
	pop bc			;8b94   ; BC, con lo que habia en HL
	and 007h		;8b95   ; el sitio de la figura: solo los bits de 7
	sub 008h		;8b97   ; el sitio de la figura - 8
	cpl			;8b99
	add a,a			;8b9a   ; el sitio de la figura + el sitio de la figura
	add a,a			;8b9b   ; el sitio de la figura + el sitio de la + el sitio de la figura + el sitio de la
	ld (pinta_una_figura_2+1),a		;8b9c   ; guarda cuanto se corre la mascara
	ld (corre_la_mascara_9+1),a		;8b9f   ; guarda cuanto se corre el dibujo
	push bc			;8ba2   ; guarda BC: hace falta para otra cosa
	exx			;8ba3   ; cambia al otro juego de registros
	pop bc			;8ba4   ; BC otra vez: la mascara del borde
	push bc			;8ba5   ; guarda BC: se saca mas adelante, en otra parte
	ld e,b			;8ba6
	exx			;8ba7   ; vuelve a los de antes: la mascara del borde
	ld a,(088d4h)		;8ba8   ; la mascara del borde
	ld b,a			;8bab   ; la mascara del borde, a B
	ld c,000h		;8bac
	push hl			;8bae   ; guarda HL: se saca mas adelante, en otra parte
	push hl			;8baf   ; guarda HL: se saca mas adelante, en otra parte
pinta_una_figura_1:
	ld a,(de)			;8bb0   ; lee el byte que toca
pinta_una_figura_2:
	jr pinta_una_figura_2		;8bb1   ; adelante, a 0x8BB1
corre_la_mascara:		; Un punto por cada dos instrucciones; se entra segun los que falten
	srl a		;8bb3   ; A: entre 2
	rr c		;8bb5   ; C: a la derecha, con el acarreo
corre_la_mascara_1:
	srl a		;8bb7   ; A: entre 2
	rr c		;8bb9   ; C: a la derecha, con el acarreo
corre_la_mascara_2:
	srl a		;8bbb   ; A: entre 2
	rr c		;8bbd   ; C: a la derecha, con el acarreo
corre_la_mascara_3:
	srl a		;8bbf   ; A: entre 2
	rr c		;8bc1   ; C: a la derecha, con el acarreo
corre_la_mascara_4:
	srl a		;8bc3   ; A: entre 2
	rr c		;8bc5   ; C: a la derecha, con el acarreo
corre_la_mascara_5:
	srl a		;8bc7   ; A: entre 2
	rr c		;8bc9   ; C: a la derecha, con el acarreo
corre_la_mascara_6:
	srl a		;8bcb   ; A: entre 2
	rr c		;8bcd   ; C: a la derecha, con el acarreo
corre_la_mascara_7:
	or b			;8bcf
	and (hl)			;8bd0
	ld (hl),a			;8bd1   ; lo guarda donde apunta HL
	inc hl			;8bd2   ; HL al byte siguiente, para la proxima
corre_la_mascara_8:
	ld b,c			;8bd3
	ld c,000h		;8bd4
	inc de			;8bd6   ; DE al byte siguiente, para la proxima
	exx			;8bd7   ; cambia al otro juego de registros: la mascara del borde, del reves
	dec b			;8bd8
	exx			;8bd9   ; vuelve a los de antes: la mascara del borde, del reves
	jr nz,pinta_una_figura_1		;8bda   ; no: atras, a 0x8BB0
	ld a,(088d5h)		;8bdc   ; la mascara del borde, del reves
	or b			;8bdf   ; la mascara del borde, del reves, junto con B
	and (hl)			;8be0   ; la mascara del borde, del reves, solo lo comun con .
	ld (hl),a			;8be1   ; lo guarda donde apunta HL: la mascara del borde, del reves
	pop hl			;8be2   ; saca HL, que se guardo antes de llegar aqui
	exx			;8be3   ; cambia al otro juego de registros
	ld b,e			;8be4
	exx			;8be5   ; vuelve a los de antes
	ld bc,00000h		;8be6
	ld a,(de)			;8be9   ; lee el byte que toca
corre_la_mascara_9:
	jr corre_la_mascara_9		;8bea   ; adelante, a 0x8BEA: el sitio de la figura

; ----------------------------------------------------------------------
; DATOS corre_el_dibujo: Igual que corre_la_mascara, para el dibujo; se entra
;   segun los puntos que falten
;   0x8bec..0x8c24  (56 bytes)
DATA_corre_el_dibujo:
	defb 0cbh,03fh,0cbh,019h,0cbh,03fh,0cbh,019h,0cbh,03fh,0cbh,019h,0cbh,03fh,0cbh,019h	; 8bec  .?...?...?...?..
	defb 0cbh,03fh,0cbh,019h,0cbh,03fh,0cbh,019h,0cbh,03fh,0cbh,019h,0b0h,0b6h,077h,023h	; 8bfc  .?...?...?....w#
	defb 041h,00eh,000h,013h,0d9h,005h,0d9h,020h,0d4h,078h,0b6h,077h,001h,020h,000h,0e1h	; 8c0c  A...... .x.w. ..
	defb 009h,0d9h,0c1h,00dh,020h,083h,0d9h,0c9h	; 8c1c  .... ...

; ======================================================================
; CODIGO 0x8c24..0x9786  (2914 bytes)
; ======================================================================


prepara_la_mascara:		; Para los bordes
	push bc			;8c24   ; guarda BC: el bucle lo gasta
	ld a,(088d2h)		;8c25   ; el sitio de la figura
	cpl			;8c28
	and 007h		;8c29   ; el sitio de la figura: solo los bits de 7
	ld c,0feh		;8c2b
	ld b,a			;8c2d   ; el sitio de la figura, a B
	and a			;8c2e   ; mira si A es cero
	jr z,prepara_la_mascara_2		;8c2f   ; si: adelante, a 0x8C35: la mascara del borde
prepara_la_mascara_1:
	sla c		;8c31   ; C: x 2
	djnz prepara_la_mascara_1		;8c33   ; repite desde 0x8C31, B vueltas: la mascara del borde
prepara_la_mascara_2:
	ld a,c			;8c35
	ld (088d4h),a		;8c36   ; guarda la mascara del borde
	cpl			;8c39
	ld (088d5h),a		;8c3a   ; guarda la mascara del borde, del reves
	pop bc			;8c3d   ; BC otra vez, como en 0x8C24
	ret			;8c3e   ; fin de prepara_la_mascara
mueve_al_tuareg:		; Mando, puertas, y ponerlo en la lista de pintar
	ld a,(088bfh)		;8c3f   ; si duerme
	cp 001h		;8c42   ; si duerme: 1?
	jp z,duerme		;8c44   ; si: hasta las ocho
	ld a,(088d6h)		;8c47   ; los cuadros que faltan para el menu
	and a			;8c4a   ; es cero? (los cuadros que faltan para el menu)
	jp nz,se_acaba_la_partida		;8c4b   ; no: parpadea y al menu
	ld a,(088dch)		;8c4e   ; si va a subir por una calle
	and a			;8c51   ; es cero? (si va a subir por una calle)
	jp nz,tuerce_hacia_arriba		;8c52   ; no: entra por la calle del fondo
	ld a,(088dbh)		;8c55   ; los pasos de bajar por una calle
	and a			;8c58   ; es cero? (los pasos de bajar por una calle)
	jp z,mueve_al_tuareg_1		;8c59   ; si: adelante, a 0x8C62: E, las cinco teclas
	call baja_por_la_calle		;8c5c   ; los pasos de torcer hacia abajo
	jp mueve_al_tuareg_2		;8c5f   ; adelante, a 0x8C75: la columna del tuareg
mueve_al_tuareg_1:
	call lee_el_teclado		;8c62   ; E, las cinco teclas
	ld a,(088deh)		;8c65   ; a que lado mira la calle, y hacia donde no puede andar
	and 00fh		;8c68   ; a que lado mira la calle: solo los bits de 0x0F
	cpl			;8c6a
	and e			;8c6b   ; a que lado mira la calle, solo lo comun con E
	ld (088ceh),a		;8c6c   ; guarda el mando leido
	call reparte_el_mando		;8c6f   ; arriba, abajo, izquierda y derecha
	call mira_el_disparo		;8c72   ; con la metralleta, a rafagas
mueve_al_tuareg_2:
	ld bc,(088d7h)		;8c75   ; la columna del tuareg
	ld hl,(088e7h)		;8c79   ; el dibujo del tuareg
	ld a,(088d9h)		;8c7c   ; si mira a la izquierda
	jp apunta_una_figura		;8c7f   ; de 24 por 40, a la lista de pintar
reparte_el_mando:		; Arriba, abajo, izquierda y derecha
	ld a,(088ceh)		;8c82   ; el mando leido
	bit 3,a		;8c85   ; bit 3 del mando leido?
	jp nz,va_hacia_arriba		;8c87   ; si: Y si no puede mas, mira las puertas y la calle de arriba
	bit 2,a		;8c8a   ; bit 2 del mando leido?
	jp nz,va_hacia_abajo		;8c8c   ; si: Y mira la calle de abajo
	bit 1,a		;8c8f   ; bit 1 del mando leido?
	jp nz,va_a_la_izquierda		;8c91   ; si: cuatro puntos
	bit 0,a		;8c94   ; bit 0 del mando leido?
	jp nz,va_a_la_derecha		;8c96   ; si: cuatro puntos
	ret			;8c99   ; fin de reparte_el_mando
mira_el_disparo:		; Con la metralleta, a rafagas; con lo demas, de uno en uno
	ld a,(088e0h)		;8c9a   ; el arma
	and a			;8c9d   ; es cero? (el arma)
	ret z			;8c9e   ; sale de mira_el_disparo si es cero: el arma
	ld e,a			;8c9f
	ld a,(088ceh)		;8ca0   ; el mando leido
	bit 4,a		;8ca3   ; bit 4 del mando leido?
	jr nz,mira_el_disparo_1		;8ca5   ; si: adelante, a 0x8CAC: si sigue pulsado el disparo
	xor a			;8ca7   ; A a cero, para si sigue pulsado el disparo
	ld (088ddh),a		;8ca8   ; guarda si sigue pulsado el disparo
	ret			;8cab   ; fin de mira_el_disparo
mira_el_disparo_1:
	ld a,e			;8cac
	cp 0f0h		;8cad   ; 0xF0?
	jr z,dispara		;8caf   ; si: busca un hueco de los cinco
	ld a,(088ddh)		;8cb1   ; si sigue pulsado el disparo
	and a			;8cb4   ; es cero? (si sigue pulsado el disparo)
	ret nz			;8cb5   ; sale de mira_el_disparo si no es cero: si sigue pulsado el disparo
	cpl			;8cb6
	ld (088ddh),a		;8cb7   ; guarda si sigue pulsado el disparo
dispara:		; Busca un hueco de los cinco
	ld ix,05b1fh		;8cba   ; los disparos del tuareg
	ld b,005h		;8cbe   ; 5 vueltas
	ld de,00004h		;8cc0   ; 4: para sumarlo
dispara_1:
	ld a,(ix+000h)		;8cc3   ; el arma del disparo
	and a			;8cc6   ; es cero? (el arma del disparo)
	jr z,un_disparo_nuevo		;8cc7   ; si: gasta uno, y si era el ultimo se queda sin arma
	add ix,de		;8cc9   ; IX, 4 mas: a lo que sigue
	djnz dispara_1		;8ccb   ; repite desde 0x8CC3, 5 vueltas: el arma del disparo
	ret			;8ccd   ; fin de dispara
un_disparo_nuevo:		; Gasta uno, y si era el ultimo se queda sin arma
	ld a,(088e0h)		;8cce   ; el arma
	ld (ix+000h),a		;8cd1   ; guarda el arma del disparo
	ld a,(088e1h)		;8cd4   ; los disparos que quedan
	dec a			;8cd7   ; los disparos que quedan - 1
	daa			;8cd8
	ld (088e1h),a		;8cd9   ; guarda los disparos que quedan
	jr nz,un_disparo_nuevo_1		;8cdc   ; no: adelante, a 0x8CE5: -
	xor a			;8cde   ; A a cero, para el arma
	ld (088e0h),a		;8cdf   ; guarda el arma
	call borra_el_arma		;8ce2   ; del marcador
un_disparo_nuevo_1:
	call escribe_los_disparos_que_quedan		;8ce5   ; -
	ld a,(088d7h)		;8ce8   ; la columna del tuareg
	add a,00ch		;8ceb   ; la columna del tuareg + 0x0C
	ld (ix+001h),a		;8ced   ; guarda su columna
	ld a,(088d8h)		;8cf0   ; la linea del tuareg
	add a,014h		;8cf3   ; la linea del tuareg + 0x14
	ld (ix+002h),a		;8cf5   ; guarda su linea
	ld a,(ix+000h)		;8cf8   ; el arma del disparo
	cp 0f0h		;8cfb   ; el arma del disparo: 0xF0?
	jr nz,un_disparo_nuevo_2		;8cfd   ; no: adelante, a 0x8D01
	ld c,00ch		;8cff
un_disparo_nuevo_2:
	cp 0e0h		;8d01   ; el arma del disparo: 0xE0?
	jr nz,un_disparo_nuevo_3		;8d03   ; no: adelante, a 0x8D07: si mira a la izquierda
	ld c,00ch		;8d05
un_disparo_nuevo_3:
	cp 0d0h		;8d07   ; el arma del disparo: 0xD0?
	jr nz,un_disparo_nuevo_4		;8d09   ; no: adelante, a 0x8D0D: si mira a la izquierda
	ld c,00ch		;8d0b
un_disparo_nuevo_4:
	ld a,(088d9h)		;8d0d   ; si mira a la izquierda
	and a			;8d10   ; es cero? (si mira a la izquierda)
	ld a,c			;8d11
	jr z,un_disparo_nuevo_5		;8d12   ; si: adelante, a 0x8D16: su paso
	neg		;8d14   ; A, con el signo cambiado
un_disparo_nuevo_5:
	ld (ix+003h),a		;8d16   ; guarda su paso
	ld a,005h		;8d19   ; 5, para el efecto pedido
	ld (08822h),a		;8d1b   ; guarda el efecto pedido
	ret			;8d1e   ; fin de un_disparo_nuevo
vuelan_los_disparos:		; Los cinco
	ld b,00ah		;8d1f   ; 10 vueltas
	ld ix,05b1fh		;8d21   ; los disparos del tuareg
	ld iy,(088e9h)		;8d25   ; la ficha del cruce
vuelan_los_disparos_1:
	push bc			;8d29   ; guarda BC: hace falta para otra cosa (el arma del disparo)
	ld a,(ix+000h)		;8d2a   ; el arma del disparo
	and a			;8d2d   ; es cero? (el arma del disparo)
	jr nz,vuelan_los_disparos_3		;8d2e   ; no: adelante, a 0x8D39: mira el bit 0: las salidas
vuelan_los_disparos_2:
	ld de,00004h		;8d30   ; 4: para sumarlo
	add ix,de		;8d33   ; IX, 4 mas: a lo que sigue
	pop bc			;8d35   ; BC otra vez, como en 0x8D29
	djnz vuelan_los_disparos_1		;8d36   ; repite desde 0x8D29, 10 vueltas: el arma del disparo
	ret			;8d38   ; fin de vuelan_los_disparos
vuelan_los_disparos_3:
	ld bc,005f0h		;8d39
	bit 0,(iy+005h)		;8d3c   ; mira el bit 0: las salidas
	jr nz,vuelan_los_disparos_4		;8d40   ; no: adelante, a 0x8D44: mira el bit 1: las salidas
	ld c,0a0h		;8d42
vuelan_los_disparos_4:
	bit 1,(iy+005h)		;8d44   ; mira el bit 1: las salidas
	jr nz,vuelan_los_disparos_5		;8d48   ; no: adelante, a 0x8D4C: su columna
	ld b,080h		;8d4a
vuelan_los_disparos_5:
	ld a,(ix+001h)		;8d4c   ; su columna
	add a,(ix+003h)		;8d4f   ; su paso
	cp c			;8d52   ; su columna, contra C
	jr nc,vuelan_los_disparos_6		;8d53   ; no: adelante, a 0x8D61: el arma del disparo, a cero
	cp b			;8d55   ; su columna, contra B
	jr c,vuelan_los_disparos_6		;8d56   ; si: adelante, a 0x8D61: el arma del disparo, a cero
	ld (ix+001h),a		;8d58   ; guarda su columna
	ld c,a			;8d5b   ; su columna, a C
	ld b,(ix+002h)		;8d5c   ; su linea
	jr vuelan_los_disparos_7		;8d5f   ; adelante, a 0x8D67: el arma del disparo
vuelan_los_disparos_6:
	ld (ix+000h),000h		;8d61   ; el arma del disparo, a cero
	jr vuelan_los_disparos_2		;8d65   ; atras, a 0x8D30
vuelan_los_disparos_7:
	ld a,(ix+000h)		;8d67   ; el arma del disparo
	cp 0d0h		;8d6a   ; el arma del disparo: 0xD0?
	jr nz,vuelan_los_disparos_9		;8d6c   ; no: adelante, a 0x8D89
	ld hl,065b5h		;8d6e
	ld de,00210h		;8d71
	xor a			;8d74   ; A a cero, para los de mas abajo, los ultimos
	bit 7,(ix+003h)		;8d75   ; mira el bit 7: su paso
	jr z,vuelan_los_disparos_8		;8d79   ; si: adelante, a 0x8D7E: su columna
	ld hl,065f5h		;8d7b
vuelan_los_disparos_8:
	ld c,(ix+001h)		;8d7e   ; su columna
	ld b,(ix+002h)		;8d81   ; su linea
	call apunta_en_orden_de_altura		;8d84   ; los de mas abajo, los ultimos
	jr vuelan_los_disparos_2		;8d87   ; atras, a 0x8D30
vuelan_los_disparos_9:
	ld hl,068b5h		;8d89
	ld de,00108h		;8d8c
	xor a			;8d8f   ; A a cero, y sin acarreo
	jr vuelan_los_disparos_8		;8d90   ; atras, a 0x8D7E: su columna
va_hacia_arriba:		; Y si no puede mas, mira las puertas y la calle de arriba
	ld a,(088ceh)		;8d92   ; el mando leido
	bit 0,a		;8d95   ; bit 0 del mando leido?
	jr z,va_hacia_arriba_1		;8d97   ; no: adelante, a 0x8DA9: la columna del tuareg
	ld a,(088d7h)		;8d99   ; la columna del tuareg
	push af			;8d9c   ; guarda A y banderas, que saldra en BC
	call va_a_la_derecha		;8d9d   ; cuatro puntos
	ld a,(088d7h)		;8da0   ; la columna del tuareg
	pop bc			;8da3   ; BC, con lo que habia en A y banderas
	cp b			;8da4   ; la columna del tuareg, contra B
	ret z			;8da5   ; sale de va_hacia_arriba si es igual (la columna del tuareg)
	ld a,(088ceh)		;8da6   ; el mando leido
va_hacia_arriba_1:
	bit 1,a		;8da9   ; bit 1 del mando leido?
	jr z,va_hacia_arriba_2		;8dab   ; no: adelante, a 0x8DBA: la linea del tuareg
	ld a,(088d7h)		;8dad   ; la columna del tuareg
	push af			;8db0   ; guarda A y banderas, que saldra en BC
	call va_a_la_izquierda		;8db1   ; cuatro puntos
	pop bc			;8db4   ; BC, con lo que habia en A y banderas
	ld a,(088d7h)		;8db5   ; la columna del tuareg
	cp b			;8db8   ; la columna del tuareg, contra B
	ret z			;8db9   ; sale de va_hacia_arriba si es igual (la columna del tuareg)
va_hacia_arriba_2:
	ld a,(088d8h)		;8dba   ; la linea del tuareg
	cp 041h		;8dbd   ; la linea del tuareg: 0x41?
	jr c,no_puede_subir_mas		;8dbf   ; si: mira si hay puerta o calle
	ld a,(088d8h)		;8dc1   ; la linea del tuareg
	sub 002h		;8dc4   ; la linea del tuareg - 2
	ld (088d8h),a		;8dc6   ; guarda la linea del tuareg
	ld a,(088ceh)		;8dc9   ; el mando leido
	and 003h		;8dcc   ; el mando leido: solo los bits de 3
	ret nz			;8dce   ; sale de va_hacia_arriba si no es cero: el mando leido
	ld hl,08903h		;8dcf
va_hacia_arriba_3:
	ld a,(088dfh)		;8dd2   ; el paso del tuareg
	inc a			;8dd5   ; el paso del tuareg + 1
	and 003h		;8dd6   ; el paso del tuareg: solo los bits de 3
	ld (088dfh),a		;8dd8   ; guarda el paso del tuareg
	jp pon_el_dibujo_del_tuareg		;8ddb   ; el paso A de la tabla HL
no_puede_subir_mas:		; Mira si hay puerta o calle
	ld a,(088ceh)		;8dde   ; el mando leido
	and 003h		;8de1   ; el mando leido: solo los bits de 3
	jr nz,no_puede_subir_mas_1		;8de3   ; no: adelante, a 0x8DEC: si es de noche
	ld de,07763h		;8de5
	ld (088e7h),de		;8de8   ; guarda el dibujo del tuareg
no_puede_subir_mas_1:
	ld a,(088bdh)		;8dec   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 4,a		;8def   ; bit 4 de si es de noche?
	ret nz			;8df1   ; sale de no_puede_subir_mas si no es cero: si es de noche
	ld a,(088d7h)		;8df2   ; la columna del tuareg
	cp 080h		;8df5   ; la columna del tuareg: 0x80?
	jr c,mira_la_puerta_del_hotel		;8df7   ; si: solo antes de las ocho
	cp 090h		;8df9   ; la columna del tuareg: 0x90?
	jp nc,mira_la_puerta_del_hotel		;8dfb   ; no: solo antes de las ocho
	ld ix,(088e9h)		;8dfe   ; la ficha del cruce
	bit 2,(ix+005h)		;8e02   ; mira el bit 2: las salidas
	ret z			;8e06   ; sale de no_puede_subir_mas si es cero: mira el bit 2: las salidas
	ld a,001h		;8e07   ; 1, para si va a subir por una calle
	ld (088dch),a		;8e09   ; guarda si va a subir por una calle
	ret			;8e0c   ; fin de no_puede_subir_mas
tuerce_hacia_arriba:		; Entra por la calle del fondo: cambia el lado al que mira
	xor a			;8e0d   ; A a cero, para si va a subir por una calle
	ld (088dch),a		;8e0e   ; guarda si va a subir por una calle
	ld a,002h		;8e11
	call espera_un_rato		;8e13   ; A veces 16 KB
	ld a,052h		;8e16   ; 0x52, para la linea del tuareg
	ld (088d8h),a		;8e18   ; guarda la linea del tuareg
	ld ix,(088e9h)		;8e1b   ; la ficha del cruce
	ld hl,070d3h		;8e1f
	ld (088e7h),hl		;8e22   ; guarda el dibujo del tuareg
	ld a,(088deh)		;8e25   ; a que lado mira la calle, y hacia donde no puede andar
	bit 7,a		;8e28   ; bit 7 de a que lado mira la calle?
	jr z,tuerce_hacia_arriba_1		;8e2a   ; no: adelante, a 0x8E43: a que lado mira la calle
	res 7,a		;8e2c   ; quita el bit 7 de a que lado mira la calle
	ld (088deh),a		;8e2e   ; guarda a que lado mira la calle, y hacia donde no puede andar
	ld a,0a2h		;8e31   ; 0xA2, para la columna del tuareg
	ld (088d7h),a		;8e33   ; guarda la columna del tuareg
	xor a			;8e36   ; A a cero, para si mira a la izquierda
	ld (088d9h),a		;8e37   ; guarda si mira a la izquierda
	call pinta_la_brujula		;8e3a   ; NESO u ONES
	ld bc,0000ch		;8e3d
	jp ficha_mas_adelante		;8e40   ; BC fichas, y vuelve a empezar al llegar al final
tuerce_hacia_arriba_1:
	set 7,a		;8e43   ; pone el bit 7 de a que lado mira la calle
	ld (088deh),a		;8e45   ; guarda a que lado mira la calle, y hacia donde no puede andar
	ld a,060h		;8e48   ; 0x60, para la columna del tuareg
	ld (088d7h),a		;8e4a   ; guarda la columna del tuareg
	ld a,0ffh		;8e4d   ; 0xFF, para si mira a la izquierda
	ld (088d9h),a		;8e4f   ; guarda si mira a la izquierda
	call pinta_la_brujula		;8e52   ; NESO u ONES
	ld bc,0000ch		;8e55
	jp ficha_mas_atras		;8e58   ; BC fichas
mira_la_puerta_del_hotel:		; Solo antes de las ocho; recupera tres por cada hora que duerme
	ld a,(088b3h)		;8e5b   ; la puerta del hotel
	call delante_de_la_puerta		;8e5e   ; sin acarreo si esta entre la puerta y diez puntos mas
	jr c,mira_la_casa_de_comidas		;8e61   ; si: solo a las 14
	ld a,(088ach)		;8e63   ; la hora
	cp 008h		;8e66   ; la hora: 8?
	ret nc			;8e68   ; sale de mira_la_puerta_del_hotel si es mayor o igual (la hora)
	ld e,a			;8e69   ; la hora, a E
	ld hl,088b8h		;8e6a   ; el precio del hotel
	call paga		;8e6d   ; lo que diga HL
	ret c			;8e70   ; sale de mira_la_puerta_del_hotel si paga vuelve con C
	xor a			;8e71   ; A a cero, para la linea del tuareg
	ld (088d8h),a		;8e72   ; guarda la linea del tuareg
	ld a,001h		;8e75   ; 1, para si duerme
	ld (088bfh),a		;8e77   ; guarda si duerme
	ld a,(088ach)		;8e7a   ; la hora
	ld e,a			;8e7d   ; la hora, a E
	ld a,008h		;8e7e   ; 8 menos la hora
	sub e			;8e80   ; 8 menos la hora - la hora
	ld c,a			;8e81   ; 8 menos la hora - la hora, a C
	add a,a			;8e82   ; 8 menos la hora - la hora + 8 menos la hora - la hora
	add a,c			;8e83   ; 8 menos la hora - la hora + 8 menos la + 8 menos la hora - la hora
	ld hl,088b0h		;8e84   ; la energia
	add a,(hl)			;8e87   ; 8 menos la hora - la hora + 8 + 8 menos + la energia
	cp 018h		;8e88   ; 8 menos la hora - la hora + 8 + la energia: 0x18?
	jr c,mira_la_puerta_del_hotel_1		;8e8a   ; si: adelante, a 0x8E8E: la energia
	ld a,018h		;8e8c   ; 0x18, para la energia
mira_la_puerta_del_hotel_1:
	ld (088b0h),a		;8e8e   ; guarda la energia
	pop bc			;8e91   ; saca BC, que se guardo antes de llegar aqui
	ret			;8e92   ; fin de mira_la_puerta_del_hotel
duerme:		; Hasta las ocho
	ld a,(088abh)		;8e93   ; los minutos
	add a,002h		;8e96   ; los minutos + 2
	daa			;8e98
	ld (088abh),a		;8e99   ; guarda los minutos
	call pasa_un_minuto		;8e9c   ; Y las horas, y los dias
	ld a,(088ach)		;8e9f   ; la hora
	cp 008h		;8ea2   ; la hora: 8?
	ret nz			;8ea4   ; sale de duerme si no es igual (la hora)
	ld a,(088b0h)		;8ea5   ; la energia
pone_la_energia:		; En la barra, hasta 24
	ld hl,017e8h		;8ea8
	ld b,a			;8eab
	di			;8eac   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;8ead   ; HL, la direccion de la VRAM
	ld a,0ffh		;8eb0
	out (098h),a		;8eb2   ; a la VRAM
	call linea_anterior_en_la_vram		;8eb4   ; el acarreo, del reves: ahora avisa de lo contrario
	call p,0fbf7h		;8eb7
	ld a,003h		;8eba   ; 3, para el efecto pedido
	ld (08822h),a		;8ebc   ; guarda el efecto pedido
	ld (088b1h),hl		;8ebf   ; guarda el final de la barra de energia
	xor a			;8ec2   ; A a cero, para si duerme
	ld (088bfh),a		;8ec3   ; guarda si duerme
	ld a,040h		;8ec6   ; 0x40, para la linea del tuareg
	ld (088d8h),a		;8ec8   ; guarda la linea del tuareg
	ld hl,07493h		;8ecb
	ld (088e7h),hl		;8ece   ; guarda el dibujo del tuareg
	ret			;8ed1   ; fin de pone_la_energia
mira_la_casa_de_comidas:		; Solo a las 14
	ld a,(088b4h)		;8ed2   ; la puerta de la casa de comidas
	call delante_de_la_puerta		;8ed5   ; sin acarreo si esta entre la puerta y diez puntos mas
	jr c,mira_la_armeria		;8ed8   ; si: de 10 a 19
	ld a,(088ach)		;8eda   ; la hora
	cp 014h		;8edd   ; la hora: 0x14?
	ret nz			;8edf   ; sale de mira_la_casa_de_comidas si no es igual (la hora)
	ld hl,088b9h		;8ee0   ; el precio de la comida
	call paga		;8ee3   ; lo que diga HL
	ret c			;8ee6   ; sale de mira_la_casa_de_comidas si paga vuelve con C
	ld hl,(088e9h)		;8ee7   ; la ficha del cruce
	ld (088ebh),hl		;8eea   ; guarda la ficha de la calle, mientras esta dentro
	ld hl,0cfc0h		;8eed   ; cuatro fachadas, suelo y salidas
	ld a,(088b9h)		;8ef0   ; el precio de la comida
	cp 090h		;8ef3   ; el precio de la comida: 0x90?
	jr z,mira_la_casa_de_comidas_1		;8ef5   ; si: adelante, a 0x8EFA: la ficha del cruce
	ld hl,0cfc6h		;8ef7   ; la de las caras o la de las baratas
mira_la_casa_de_comidas_1:
	ld (088e9h),hl		;8efa   ; guarda la ficha del cruce
	call borra_el_bufer		;8efd   ; puntos y colores
	call monta_la_calle		;8f00   ; en la memoria, con sus colores
	call pinta_el_suelo		;8f03   ; mas oscuro de noche, y negro donde no sigue la calle
	ld hl,00314h		;8f06
	ld bc,02c48h		;8f09
	ld de,07493h		;8f0c
	call pinta_una_figura		;8f0f   ; con mascara, corrida punto a punto
	call ensenia_los_colores		;8f12   ; los tres tercios
	call ensenia_los_puntos		;8f15   ; los tres tercios del dibujo de la memoria
	ld a,015h		;8f18   ; 0x15, para la hora
	ld (088ach),a		;8f1a   ; guarda la hora
	xor a			;8f1d   ; A a cero, para los minutos
	ld (088abh),a		;8f1e   ; guarda los minutos
	call escribe_la_hora		;8f21   ; -
	ld a,(088b0h)		;8f24   ; la energia
	add a,00ch		;8f27   ; la energia + 0x0C
	ld (088b0h),a		;8f29   ; guarda la energia
	cp 018h		;8f2c   ; la energia: 0x18?
	jp c,pone_la_energia		;8f2e   ; si: en la barra, hasta 24
	ld a,018h		;8f31   ; 0x18, para la energia
	ld (088b0h),a		;8f33   ; guarda la energia
	call pone_la_energia		;8f36   ; en la barra, hasta 24
	di			;8f39   ; sin interrupciones mientras: A veces 16 KB
	ld a,00ah		;8f3a
	call espera_un_rato		;8f3c   ; A veces 16 KB
	ei			;8f3f   ; vuelven las interrupciones, y con ellas la musica
	jp sale_de_la_tienda		;8f40   ; repone la calle
mira_la_armeria:		; De 10 a 19
	ld a,(088b5h)		;8f43   ; la puerta de la armeria
	call delante_de_la_puerta		;8f46   ; sin acarreo si esta entre la puerta y diez puntos mas
	jp c,entra_en_la_casa		;8f49   ; si: por la puerta
	ld a,(088ach)		;8f4c   ; la hora
	cp 010h		;8f4f   ; la hora: 0x10?
	ret c			;8f51   ; sale de mira_la_armeria si es menor (la hora)
	cp 020h		;8f52   ; la hora: 0x20?
	ret nc			;8f54   ; sale de mira_la_armeria si es mayor o igual
	xor a			;8f55   ; A a cero, para la linea del tuareg
	ld (088d8h),a		;8f56   ; guarda la linea del tuareg
	ld hl,(088e9h)		;8f59   ; la ficha del cruce
	ld (088ebh),hl		;8f5c   ; guarda la ficha de la calle, mientras esta dentro
	ld hl,0cfbah		;8f5f   ; cuatro fachadas, suelo y salidas
	ld (088e9h),hl		;8f62   ; guarda la ficha del cruce
	call borra_el_bufer		;8f65   ; puntos y colores
	call monta_la_calle		;8f68   ; en la memoria, con sus colores
	call pinta_el_suelo		;8f6b   ; mas oscuro de noche, y negro donde no sigue la calle
	ld hl,00328h		;8f6e
	ld bc,04080h		;8f71
	ld de,07763h		;8f74
	call pinta_una_figura		;8f77   ; con mascara, corrida punto a punto
	ld hl,00314h		;8f7a
	ld bc,03070h		;8f7d
	ld de,07493h		;8f80
	call pinta_una_figura		;8f83   ; con mascara, corrida punto a punto
	call ensenia_los_colores		;8f86   ; los tres tercios
	call ensenia_los_puntos		;8f89   ; los tres tercios del dibujo de la memoria
	ld a,0d0h		;8f8c
ensenia_un_arma:		; E, la siguiente; C, comprarla
	push af			;8f8e   ; guarda A y banderas mientras llama a pinta_una_letra
	cp 0d0h		;8f8f   ; 0xD0?
	jr nz,ensenia_un_arma_1		;8f91   ; no: adelante, a 0x8F98: el precio de la pistola
	ld a,(088bah)		;8f93   ; el precio del punial
	jr ensenia_un_arma_3		;8f96   ; adelante, a 0x8FA4: los pasos de quien se mueve
ensenia_un_arma_1:
	cp 0e0h		;8f98   ; 0xE0?
	jr nz,ensenia_un_arma_2		;8f9a   ; no: adelante, a 0x8FA1: el precio de la metralleta
	ld a,(088bbh)		;8f9c   ; el precio de la pistola
	jr ensenia_un_arma_3		;8f9f   ; adelante, a 0x8FA4: los pasos de quien se mueve
ensenia_un_arma_2:
	ld a,(088bch)		;8fa1   ; el precio de la metralleta
ensenia_un_arma_3:
	ld (088cch),a		;8fa4   ; guarda los pasos de quien se mueve
	ex af,af'			;8fa7   ; guarda A en el otro juego
	ld a,0f1h		;8fa8
	ex af,af'			;8faa   ; recupera el A guardado
	ld hl,01678h		;8fab
	ld c,a			;8fae   ; el precio de la metralleta, a C
	srl a		;8faf   ; el precio de la metralleta: entre 2
	srl a		;8fb1   ; el precio de la metralleta: entre 2
	srl a		;8fb3   ; el precio de la metralleta: entre 2
	srl a		;8fb5   ; el precio de la metralleta: entre 2
	or 030h		;8fb7   ; el precio de la metralleta, con los bits de 0x30 puestos
	push hl			;8fb9   ; guarda HL mientras llama a pinta_una_letra
	call pinta_una_letra		;8fba   ; ocho lineas y su color
	pop hl			;8fbd   ; HL otra vez, como en 0x8FB9
	ld de,00040h		;8fbe   ; 64: para sumarlo
	add hl,de			;8fc1   ; HL + 64: para sumarlo
	ld a,c			;8fc2
	and 00fh		;8fc3   ; A: solo los bits de 0x0F
	or 030h		;8fc5   ; A, con los bits de 0x30 puestos
	call pinta_una_letra		;8fc7   ; ocho lineas y su color
	pop af			;8fca   ; A y banderas otra vez: pinta la que sea en el marcador
	push af			;8fcb   ; guarda A y banderas mientras llama a cambia_de_arma y espera_que_suelten
	call cambia_de_arma		;8fcc   ; pinta la que sea en el marcador, con sus disparos
ensenia_un_arma_4:
	ld a,0f3h		;8fcf
	out (0aah),a		;8fd1   ; que fila del teclado
	in a,(0a9h)		;8fd3   ; la fila del teclado
	bit 2,a		;8fd5   ; bit 2 de A?
	jr z,ensenia_un_arma_5		;8fd7   ; no: adelante, a 0x8FE5: hasta que no haya ninguna
	ld a,0f3h		;8fd9
	out (0aah),a		;8fdb   ; que fila del teclado
	in a,(0a9h)		;8fdd   ; la fila del teclado
	bit 0,a		;8fdf   ; bit 0 de A?
	jr z,compra_el_arma		;8fe1   ; no: si llega el dinero
	jr ensenia_un_arma_4		;8fe3   ; atras, a 0x8FCF: que fila del teclado
ensenia_un_arma_5:
	call espera_que_suelten		;8fe5   ; hasta que no haya ninguna
	ld a,004h		;8fe8   ; 4, para el efecto pedido
	ld (08822h),a		;8fea   ; guarda el efecto pedido
	pop af			;8fed   ; A y banderas otra vez, como en 0x8FCB
	add a,010h		;8fee   ; A + 0x10
	and 0f0h		;8ff0   ; A: solo los bits de 0xF0
	jr nz,ensenia_un_arma		;8ff2   ; no: E, la siguiente
	ld a,0d0h		;8ff4
	jr ensenia_un_arma		;8ff6   ; E, la siguiente
compra_el_arma:		; Si llega el dinero
	ld a,040h		;8ff8   ; 0x40, para la linea del tuareg
	ld (088d8h),a		;8ffa   ; guarda la linea del tuareg
	ld hl,07493h		;8ffd
	ld (088e7h),hl		;9000   ; guarda el dibujo del tuareg
	ld hl,088cch		;9003   ; los pasos de quien se mueve
	call paga		;9006   ; lo que diga HL
	jr c,compra_el_arma_1		;9009   ; si: adelante, a 0x901C: pinta la que sea en el marcador
	pop af			;900b   ; saca A y banderas, que se guardo antes de llegar aqui
	ld (088e0h),a		;900c   ; guarda el arma
	ld a,004h		;900f   ; 4, para el efecto pedido
	ld (08822h),a		;9011   ; guarda el efecto pedido
	ld hl,03678h		;9014
	call borra_dos_letras		;9017   ; -
	jr sale_de_la_tienda		;901a   ; repone la calle
compra_el_arma_1:
	xor a			;901c   ; A a cero, para pinta la que sea en el marcador, con sus disparos
	call cambia_de_arma		;901d   ; pinta la que sea en el marcador, con sus disparos
	pop af			;9020   ; saca A y banderas, que se guardo antes de llegar aqui
sale_de_la_tienda:		; Repone la calle
	ld hl,(088ebh)		;9021   ; la ficha de la calle, mientras esta dentro
	ld (088e9h),hl		;9024   ; guarda la ficha del cruce
	call borra_el_bufer		;9027   ; puntos y colores
	call monta_la_calle		;902a   ; en la memoria, con sus colores
	call pinta_el_suelo		;902d   ; mas oscuro de noche, y negro donde no sigue la calle
	call ensenia_los_colores		;9030   ; los tres tercios
	call ensenia_los_puntos		;9033   ; los tres tercios del dibujo de la memoria
	pop af			;9036   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;9037   ; fin de sale_de_la_tienda
va_hacia_abajo:		; Y mira la calle de abajo
	ld a,(088ceh)		;9038   ; el mando leido
	bit 0,a		;903b   ; bit 0 del mando leido?
	jr z,va_hacia_abajo_1		;903d   ; no: adelante, a 0x904F: la columna del tuareg
	ld a,(088d7h)		;903f   ; la columna del tuareg
	push af			;9042   ; guarda A y banderas, que saldra en BC
	call va_a_la_derecha		;9043   ; cuatro puntos
	pop bc			;9046   ; BC, con lo que habia en A y banderas
	ld a,(088d7h)		;9047   ; la columna del tuareg
	cp b			;904a   ; la columna del tuareg, contra B
	ret z			;904b   ; sale de va_hacia_abajo si es igual (la columna del tuareg)
	ld a,(088ceh)		;904c   ; el mando leido
va_hacia_abajo_1:
	bit 1,a		;904f   ; bit 1 del mando leido?
	jr z,va_hacia_abajo_2		;9051   ; no: adelante, a 0x9060: la linea del tuareg
	ld a,(088d7h)		;9053   ; la columna del tuareg
	push af			;9056   ; guarda A y banderas, que saldra en BC
	call va_a_la_izquierda		;9057   ; cuatro puntos
	pop bc			;905a   ; BC, con lo que habia en A y banderas
	ld a,(088d7h)		;905b   ; la columna del tuareg
	cp b			;905e   ; la columna del tuareg, contra B
	ret z			;905f   ; sale de va_hacia_abajo si es igual (la columna del tuareg)
va_hacia_abajo_2:
	ld a,(088d8h)		;9060   ; la linea del tuareg
	cp 067h		;9063   ; la linea del tuareg: 0x67?
	jr nc,tuerce_hacia_abajo		;9065   ; no: por la calle de delante
	ld a,(088d8h)		;9067   ; la linea del tuareg
	add a,002h		;906a   ; la linea del tuareg + 2
	ld (088d8h),a		;906c   ; guarda la linea del tuareg
	ld a,(088ceh)		;906f   ; el mando leido
	and 003h		;9072   ; el mando leido: solo los bits de 3
	ret nz			;9074   ; sale de va_hacia_abajo si no es cero: el mando leido
	ld hl,088fbh		;9075
	jp va_hacia_arriba_3		;9078   ; atras, a 0x8DD2: el paso del tuareg
tuerce_hacia_abajo:		; Por la calle de delante
	ld ix,(088e9h)		;907b   ; la ficha del cruce
	ld a,(088d7h)		;907f   ; la columna del tuareg
	cp 080h		;9082   ; la columna del tuareg: 0x80?
	ret c			;9084   ; sale de tuerce_hacia_abajo si es menor (la columna del tuareg)
	cp 091h		;9085   ; la columna del tuareg: 0x91?
	ret nc			;9087   ; sale de tuerce_hacia_abajo si es mayor o igual
	bit 3,(ix+005h)		;9088   ; mira el bit 3: las salidas
	ret z			;908c   ; sale de tuerce_hacia_abajo si es cero: mira el bit 3: las salidas
	ld de,07493h		;908d
	ld (088e7h),de		;9090   ; guarda el dibujo del tuareg
	ld a,006h		;9094   ; 6, para los pasos de bajar por una calle
	ld (088dbh),a		;9096   ; guarda los pasos de bajar por una calle
	ret			;9099   ; fin de tuerce_hacia_abajo
tuerce_hacia_abajo_1:
	cp 088h		;909a   ; 0x88?
	ret nc			;909c   ; sale de tuerce_hacia_abajo si es mayor o igual
	jr un_paso_a_la_derecha		;909d   ; Y cambia de dibujo
va_a_la_derecha:		; Cuatro puntos
	ld a,(088d7h)		;909f   ; la columna del tuareg
	ld ix,(088e9h)		;90a2   ; la ficha del cruce
	bit 0,(ix+005h)		;90a6   ; mira el bit 0: las salidas
	jr z,tuerce_hacia_abajo_1		;90aa   ; si: atras, a 0x909A
	cp 0e0h		;90ac   ; la columna del tuareg: 0xE0?
	jr nc,se_sale_por_la_derecha		;90ae   ; no: el cruce siguiente
un_paso_a_la_derecha:		; Y cambia de dibujo
	ld hl,088dah		;90b0   ; lo que anda en cada paso
	add a,(hl)			;90b3   ; A + lo que anda en cada paso
	ld (088d7h),a		;90b4   ; guarda la columna del tuareg
	xor a			;90b7   ; A a cero, para si mira a la izquierda
	ld (088d9h),a		;90b8   ; guarda si mira a la izquierda
	ld hl,088efh		;90bb   ; el dado
un_paso_a_la_derecha_1:
	ld a,(088dfh)		;90be   ; el paso del tuareg
	inc a			;90c1   ; el paso del tuareg + 1
	cp 006h		;90c2   ; el paso del tuareg: 6?
	jr c,un_paso_a_la_derecha_2		;90c4   ; si: adelante, a 0x90C7: el paso del tuareg
	xor a			;90c6   ; A a cero, para el paso del tuareg
un_paso_a_la_derecha_2:
	ld (088dfh),a		;90c7   ; guarda el paso del tuareg
pon_el_dibujo_del_tuareg:		; El paso A de la tabla HL
	ld de,00002h		;90ca   ; 2: para sumarlo
	inc a			;90cd   ; el paso del tuareg + 1
pon_el_dibujo_del_tuareg_1:
	add hl,de			;90ce   ; HL + 2: para sumarlo
	dec a			;90cf   ; el paso del tuareg - 1
	jr nz,pon_el_dibujo_del_tuareg_1		;90d0   ; no: atras, a 0x90CE
	ld e,(hl)			;90d2   ; E, byte bajo de el dado
	inc hl			;90d3   ; HL al byte siguiente de el dado
	ld d,(hl)			;90d4   ; D, byte alto de el dado
	ld (088e7h),de		;90d5   ; guarda el dibujo del tuareg
	ret			;90d9   ; fin de pon_el_dibujo_del_tuareg
se_sale_por_la_derecha:		; El cruce siguiente; la ciudad da la vuelta
	ld a,(088bdh)		;90da   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 4,a		;90dd   ; bit 4 de si es de noche?
	ret nz			;90df   ; sale de se_sale_por_la_derecha si no es cero: si es de noche
	ld a,004h		;90e0   ; 4, para la columna del tuareg
	ld (088d7h),a		;90e2   ; guarda la columna del tuareg
	ld a,(088deh)		;90e5   ; a que lado mira la calle, y hacia donde no puede andar
	bit 7,a		;90e8   ; bit 7 de a que lado mira la calle?
	jr z,se_sale_por_la_derecha_2		;90ea   ; no: adelante, a 0x9108: el cruce, a lo alto
	ld a,(088d0h)		;90ec   ; el cruce, a lo ancho
	cp 00ch		;90ef   ; el cruce, a lo ancho: 0x0C?
	jr z,se_sale_por_la_derecha_1		;90f1   ; si: adelante, a 0x90FD: el cruce, a lo ancho
	inc a			;90f3   ; el cruce, a lo ancho + 1
	ld (088d0h),a		;90f4   ; guarda el cruce, a lo ancho
	ld bc,00001h		;90f7
	jp ficha_mas_adelante		;90fa   ; BC fichas, y vuelve a empezar al llegar al final
se_sale_por_la_derecha_1:
	ld a,001h		;90fd   ; 1, para el cruce, a lo ancho
	ld (088d0h),a		;90ff   ; guarda el cruce, a lo ancho
	ld bc,0000bh		;9102
	jp ficha_mas_atras		;9105   ; BC fichas
se_sale_por_la_derecha_2:
	ld a,(088d1h)		;9108   ; el cruce, a lo alto
	cp 001h		;910b   ; el cruce, a lo alto: 1?
	jr z,se_sale_por_la_derecha_3		;910d   ; si: adelante, a 0x9119: el cruce, a lo alto
	dec a			;910f   ; el cruce, a lo alto - 1
	ld (088d1h),a		;9110   ; guarda el cruce, a lo alto
	ld bc,00018h		;9113
	jp ficha_mas_atras		;9116   ; BC fichas
se_sale_por_la_derecha_3:
	ld a,009h		;9119   ; 9, para el cruce, a lo alto
	ld (088d1h),a		;911b   ; guarda el cruce, a lo alto
	ld bc,000c0h		;911e
	jp ficha_mas_adelante		;9121   ; BC fichas, y vuelve a empezar al llegar al final
se_sale_por_la_derecha_4:
	cp 080h		;9124   ; 0x80?
	ret c			;9126   ; sale de se_sale_por_la_derecha si es menor
	jr va_a_la_izquierda_1		;9127   ; adelante, a 0x913A: lo que anda en cada paso
va_a_la_izquierda:		; Cuatro puntos
	ld a,(088d7h)		;9129   ; la columna del tuareg
	ld ix,(088e9h)		;912c   ; la ficha del cruce
	bit 1,(ix+005h)		;9130   ; mira el bit 1: las salidas
	jr z,se_sale_por_la_derecha_4		;9134   ; si: atras, a 0x9124
	cp 008h		;9136   ; la columna del tuareg: 8?
	jr c,se_sale_por_la_izquierda		;9138   ; si: el cruce anterior
va_a_la_izquierda_1:
	ld hl,088dah		;913a   ; lo que anda en cada paso
	sub (hl)			;913d   ; la columna del tuareg - lo que anda en cada paso
	ld (088d7h),a		;913e   ; guarda la columna del tuareg
	ld a,0ffh		;9141   ; 0xFF, para si mira a la izquierda
	ld (088d9h),a		;9143   ; guarda si mira a la izquierda
	ld hl,088efh		;9146   ; el dado
	jp un_paso_a_la_derecha_1		;9149   ; atras, a 0x90BE: el paso del tuareg
se_sale_por_la_izquierda:		; El cruce anterior; la ciudad da la vuelta
	ld a,(088bdh)		;914c   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 4,a		;914f   ; bit 4 de si es de noche?
	jp nz,sale_de_la_casa		;9151   ; si: por abajo, y guarda quien queda vivo dentro
	ld a,0e7h		;9154   ; 0xE7, para la columna del tuareg
	ld (088d7h),a		;9156   ; guarda la columna del tuareg
	ld a,(088deh)		;9159   ; a que lado mira la calle, y hacia donde no puede andar
	bit 7,a		;915c   ; bit 7 de a que lado mira la calle?
	jr z,se_sale_por_la_izquierda_2		;915e   ; no: adelante, a 0x917C: el cruce, a lo alto
	ld a,(088d0h)		;9160   ; el cruce, a lo ancho
	cp 001h		;9163   ; el cruce, a lo ancho: 1?
	jr z,se_sale_por_la_izquierda_1		;9165   ; si: adelante, a 0x9171: el cruce, a lo ancho
	dec a			;9167   ; el cruce, a lo ancho - 1
	ld (088d0h),a		;9168   ; guarda el cruce, a lo ancho
	ld bc,00001h		;916b
	jp ficha_mas_atras		;916e   ; BC fichas
se_sale_por_la_izquierda_1:
	ld a,00ch		;9171   ; 0x0C, para el cruce, a lo ancho
	ld (088d0h),a		;9173   ; guarda el cruce, a lo ancho
	ld bc,0000bh		;9176
	jp ficha_mas_adelante		;9179   ; BC fichas, y vuelve a empezar al llegar al final
se_sale_por_la_izquierda_2:
	ld a,(088d1h)		;917c   ; el cruce, a lo alto
	cp 009h		;917f   ; el cruce, a lo alto: 9?
	jr z,se_sale_por_la_izquierda_3		;9181   ; si: adelante, a 0x918D: el cruce, a lo alto
	inc a			;9183   ; el cruce, a lo alto + 1
	ld (088d1h),a		;9184   ; guarda el cruce, a lo alto
	ld bc,00018h		;9187
	jp ficha_mas_adelante		;918a   ; BC fichas, y vuelve a empezar al llegar al final
se_sale_por_la_izquierda_3:
	ld a,001h		;918d   ; 1, para el cruce, a lo alto
	ld (088d1h),a		;918f   ; guarda el cruce, a lo alto
	ld bc,000c0h		;9192
	jp ficha_mas_atras		;9195   ; BC fichas
sale_de_la_casa:		; Por abajo, y guarda quien queda vivo dentro
	ld a,(088d8h)		;9198   ; la linea del tuareg
	sub 050h		;919b   ; la linea del tuareg - 0x50
	jr nc,sale_de_la_casa_1		;919d   ; no: adelante, a 0x91A1: la ficha de la calle, mientras esta dentro
	neg		;919f   ; la linea del tuareg, con el signo cambiado
sale_de_la_casa_1:
	cp 010h		;91a1   ; la linea del tuareg: 0x10?
	ret nc			;91a3   ; sale de sale_de_la_casa si es mayor o igual
	ld hl,(088ebh)		;91a4   ; la ficha de la calle, mientras esta dentro
	ld (088e9h),hl		;91a7   ; guarda la ficha del cruce
	ld a,(088bdh)		;91aa   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	res 4,a		;91ad   ; quita el bit 4 de si es de noche
	ld (088bdh),a		;91af   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld hl,07493h		;91b2
	ld (088e7h),hl		;91b5   ; guarda el dibujo del tuareg
	ld a,(088b6h)		;91b8   ; la puerta de la casa
	ld (088d7h),a		;91bb   ; guarda la columna del tuareg
	ld a,050h		;91be   ; 0x50, para la linea del tuareg
	ld (088d8h),a		;91c0   ; guarda la linea del tuareg
	ld ix,(088c5h)		;91c3   ; la casa en la que esta
	ld de,0000ah		;91c7
	ld hl,0de5ah		;91ca   ; los de dentro
	ld b,004h		;91cd   ; 4 vueltas
sale_de_la_casa_2:
	ld a,(hl)			;91cf   ; lee los de dentro
	and 0f0h		;91d0   ; los de dentro: solo los bits de 0xF0
	ld a,(hl)			;91d2   ; lee los de dentro
	jr z,sale_de_la_casa_3		;91d3   ; si: adelante, a 0x91D6: el precio del segundo
	xor a			;91d5   ; A a cero, para el precio del segundo
sale_de_la_casa_3:
	ld (ix+005h),a		;91d6   ; guarda el precio del segundo
	inc ix		;91d9   ; IX al byte siguiente
	add hl,bc			;91db   ; los de dentro + BC
	djnz sale_de_la_casa_2		;91dc   ; repite desde 0x91CF, 4 vueltas
	ld sp,06bcbh		;91de
	jp entra_en_una_casa		;91e1   ; empieza sin nadie en la calle
llena_la_barra_de_energia:		; 24
	ld hl,010a8h		;91e4
	ld b,018h		;91e7   ; 24 vueltas
	ld a,0ffh		;91e9
	di			;91eb   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;91ec   ; HL, la direccion de la VRAM
llena_la_barra_de_energia_1:
	out (098h),a		;91ef   ; a la VRAM
	ex (sp),hl			;91f1   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;91f2   ; tiempo muerto: el VDP no va mas deprisa
	djnz llena_la_barra_de_energia_1		;91f3   ; repite desde 0x91EF, 24 vueltas: a la VRAM
	ei			;91f5   ; vuelven las interrupciones, y con ellas la musica
	xor a			;91f6   ; A a cero, para el cansancio
	ld (088afh),a		;91f7   ; guarda el cansancio
	ld a,018h		;91fa   ; 0x18, para la energia
	ld (088b0h),a		;91fc   ; guarda la energia
	ld hl,010a8h		;91ff
	ld (088b1h),hl		;9202   ; guarda el final de la barra de energia
	ret			;9205   ; fin de llena_la_barra_de_energia
escribe_el_dinero:		; Tres cifras
	ld hl,01168h		;9206
	ex af,af'			;9209   ; guarda A en el otro juego: el dinero, las centenas
	ld a,0f1h		;920a
	ex af,af'			;920c   ; recupera el A guardado: el dinero, las centenas
	ld a,(088cbh)		;920d   ; el dinero, las centenas
	push hl			;9210   ; guarda HL mientras llama a escribe_una_cifra
	call escribe_una_cifra		;9211   ; la de abajo
	pop hl			;9214   ; HL otra vez: el dinero, las dos ultimas cifras
	ld de,00040h		;9215   ; 64: para sumarlo
	add hl,de			;9218   ; HL + 64: para sumarlo
	ld a,(088cah)		;9219   ; el dinero, las dos ultimas cifras
	jp escribe_dos_cifras		;921c   ; las de A, una encima de otra
escribe_el_marcador:		; Energia, dinero, brujula y hora
	call llena_la_barra_de_energia		;921f   ; 24
	call escribe_el_dinero		;9222   ; tres cifras
	call pinta_la_brujula		;9225   ; NESO u ONES
escribe_la_hora:		; -
	ex af,af'			;9228   ; guarda A en el otro juego: la hora
	ld a,0f1h		;9229
	ex af,af'			;922b   ; recupera el A guardado: la hora
	ld a,(088ach)		;922c   ; la hora
escribe_la_hora_1:
	ld hl,012a8h		;922f
	call escribe_dos_cifras		;9232   ; las de A, una encima de otra
	ld a,(088abh)		;9235   ; los minutos
	ld hl,01368h		;9238
	jp escribe_dos_cifras		;923b   ; las de A, una encima de otra
paga:		; Lo que diga HL; con acarreo si no llega
	ld a,(088cah)		;923e   ; el dinero, las dos ultimas cifras
	sub (hl)			;9241   ; el dinero, las dos ultimas cifras - .
	daa			;9242
	ld c,a			;9243
	ld a,(088cbh)		;9244   ; el dinero, las centenas
	sbc a,000h		;9247   ; el dinero, las centenas - 0, con el acarreo
	daa			;9249
	ld b,a			;924a   ; el dinero, las centenas, a B
	ret c			;924b   ; sale de paga si hay acarreo
	ld (088cah),bc		;924c   ; guarda el dinero, las dos ultimas cifras
	push af			;9250   ; guarda A y banderas mientras llama a escribe_el_dinero
	call escribe_el_dinero		;9251   ; tres cifras
	pop af			;9254   ; A y banderas otra vez, como en 0x9250
	ret			;9255   ; fin de paga
empieza_la_partida:		; 400 monedas, las diez, y lejos de Zoraida
	ld hl,00400h		;9256
	ld (088cah),hl		;9259   ; guarda el dinero, las dos ultimas cifras
	xor a			;925c   ; A a cero, para los cuadros que faltan para el menu
	ld (088d6h),a		;925d   ; guarda los cuadros que faltan para el menu
	ld (088aeh),a		;9260
	ld (088bdh),a		;9263   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld (088adh),a		;9266   ; guarda los dias
	ld a,000h		;9269   ; 0, para los minutos
	ld (088abh),a		;926b   ; guarda los minutos
	ld a,010h		;926e   ; 0x10, para la hora
	ld (088ach),a		;9270   ; guarda la hora
	ld bc,00101h		;9273
	ld hl,(088c7h)		;9276   ; la casa de Zoraida
	ld a,(hl)			;9279   ; lee la casa de Zoraida
	cp 006h		;927a   ; la casa de Zoraida: 6?
	jr nc,empieza_la_partida_1		;927c   ; no: adelante, a 0x9280: empieza en la otra punta de la ciudad
	ld c,00bh		;927e
empieza_la_partida_1:
	inc hl			;9280   ; empieza en la otra punta de la ciudad
	ld a,(hl)			;9281   ; lee la casa de Zoraida
	cp 004h		;9282   ; la casa de Zoraida: 4?
	jr nc,empieza_la_partida_2		;9284   ; no: adelante, a 0x9288: el cruce, a lo ancho
	ld b,008h		;9286   ; 8 vueltas
empieza_la_partida_2:
	ld (088d0h),bc		;9288   ; guarda el cruce, a lo ancho
	dec c			;928c
	ld de,00090h		;928d   ; 144: para sumarlo
	ld hl,0cf3ch		;9290   ; 0xCF3C: a lo que se suma
empieza_la_partida_3:
	add hl,de			;9293   ; 0xCF3C: a lo que se suma + 144: para sumarlo
	djnz empieza_la_partida_3		;9294   ; repite desde 0x9293, 8 vueltas: seis bytes por ficha
	ld a,c			;9296
	add a,a			;9297   ; seis bytes por ficha
	ld c,a			;9298
	add a,a			;9299   ; por cuatro
	add a,c			;929a
	ld c,a			;929b
	ld b,000h		;929c   ; B a cero: solo cuenta C
	add hl,bc			;929e   ; 0xCF3C: a lo que se suma + BC
	ld (088e9h),hl		;929f   ; guarda la ficha del cruce
	ld a,050h		;92a2   ; 0x50, para la columna del tuareg
	ld (088d7h),a		;92a4   ; guarda la columna del tuareg
	ld a,050h		;92a7   ; 0x50, para la linea del tuareg
	ld (088d8h),a		;92a9   ; guarda la linea del tuareg
	ld a,080h		;92ac   ; 0x80, para a que lado mira la calle
	ld (088deh),a		;92ae   ; guarda a que lado mira la calle, y hacia donde no puede andar
	ld a,004h		;92b1   ; 4, para lo que anda en cada paso
	ld (088dah),a		;92b3   ; guarda lo que anda en cada paso
	ld hl,(088f1h)		;92b6
	ld (088e7h),hl		;92b9   ; guarda el dibujo del tuareg
	ld (088ceh),a		;92bc   ; guarda el mando leido
	ld a,0f0h		;92bf   ; 0xF0, para el arma
	ld (088e0h),a		;92c1   ; guarda el arma
	jp cambia_de_arma		;92c4   ; pinta la que sea en el marcador, con sus disparos
ficha_mas_adelante:		; BC fichas, y vuelve a empezar al llegar al final
	ld hl,(088e9h)		;92c7   ; la ficha del cruce
	ld de,00006h		;92ca   ; 6: para sumarlo
ficha_mas_adelante_1:
	add hl,de			;92cd   ; la ficha del cruce + 6: para sumarlo
ficha_mas_adelante_2:
	ld a,(hl)			;92ce   ; lee la ficha del cruce
	cp 0ffh		;92cf   ; es 0xFF?
	jr nz,ficha_mas_adelante_3		;92d1   ; no: adelante, a 0x92DC: la ficha del cruce
	inc hl			;92d3   ; HL al byte siguiente de la ficha del cruce
	dec bc			;92d4   ; BC, una vuelta menos
	ld a,b			;92d5   ; queda algo en BC?
	or c			;92d6   ; cero si los dos bytes de BC lo son
	jp nz,ficha_mas_adelante_2		;92d7   ; no: atras, a 0x92CE
	jr ficha_mas_adelante_4		;92da   ; adelante, a 0x92E2: la ficha del cruce
ficha_mas_adelante_3:
	dec bc			;92dc   ; BC, una vuelta menos
	ld a,b			;92dd   ; queda algo en BC?
	or c			;92de   ; cero si los dos bytes de BC lo son
	jp nz,ficha_mas_adelante_1		;92df   ; no: atras, a 0x92CD
ficha_mas_adelante_4:
	ld (088e9h),hl		;92e2   ; guarda la ficha del cruce
	jp llega_a_un_cruce		;92e5   ; mira que puertas hay
ficha_mas_atras:		; BC fichas
	ld hl,(088e9h)		;92e8   ; la ficha del cruce
	ld de,0fffbh		;92eb   ; 5 menos, al sumarlo
ficha_mas_atras_1:
	dec hl			;92ee   ; HL, al byte de antes de la ficha del cruce
	ld a,(hl)			;92ef   ; lee la ficha del cruce
	cp 0ffh		;92f0   ; es 0xFF?
	jr z,ficha_mas_atras_2		;92f2   ; si: adelante, a 0x92F5: la ficha del cruce
	add hl,de			;92f4   ; la ficha del cruce + 5 menos, al sumarlo
ficha_mas_atras_2:
	dec bc			;92f5   ; BC, una vuelta menos
	ld a,b			;92f6   ; queda algo en BC?
	or c			;92f7   ; cero si los dos bytes de BC lo son
	jr nz,ficha_mas_atras_1		;92f8   ; no: atras, a 0x92EE
	ld (088e9h),hl		;92fa   ; guarda la ficha del cruce
	jp llega_a_un_cruce		;92fd   ; mira que puertas hay
ficha_mas_atras_3:
	nop			;9300
	ld a,(088aeh)		;9301
	inc a			;9304
	cp 01eh		;9305   ; 0x1E?
	jr z,ficha_mas_atras_4		;9307   ; si: adelante, a 0x930D
	ld (088aeh),a		;9309
	ret			;930c   ; fin de ficha_mas_atras
ficha_mas_atras_4:
	xor a			;930d   ; A a cero, y sin acarreo
	ld (088aeh),a		;930e
pasa_un_minuto:		; Y las horas, y los dias: al tercero se acaba
	ex af,af'			;9311   ; guarda A en el otro juego: los minutos
	ld a,0f1h		;9312   ; 0xF1, para los minutos
	ex af,af'			;9314   ; recupera el A guardado: los minutos
	ld a,(088abh)		;9315   ; los minutos
	inc a			;9318   ; los minutos + 1
	daa			;9319
	cp 060h		;931a   ; los minutos: 0x60?
	jr nc,pasa_un_minuto_1		;931c   ; no: adelante, a 0x9327: los minutos
	ld (088abh),a		;931e   ; guarda los minutos
	ld hl,01368h		;9321
	jp escribe_dos_cifras		;9324   ; las de A, una encima de otra
pasa_un_minuto_1:
	xor a			;9327   ; A a cero, para los minutos
	ld (088abh),a		;9328   ; guarda los minutos
	ld a,(088ach)		;932b   ; la hora
	inc a			;932e   ; la hora + 1
	daa			;932f
	ld (088ach),a		;9330   ; guarda la hora
	cp 024h		;9333   ; la hora: 0x24?
	jp z,pasa_un_minuto_2		;9335   ; si: adelante, a 0x933B: la hora
	jp escribe_la_hora_1		;9338   ; atras, a 0x922F: las de A, una encima de otra
pasa_un_minuto_2:
	xor a			;933b   ; A a cero, para la hora
	ld (088ach),a		;933c   ; guarda la hora
	ld a,(088adh)		;933f   ; los dias
	inc a			;9342   ; los dias + 1
	cp 003h		;9343   ; los dias: 3?
	jp z,empieza_a_acabarse		;9345   ; si: doce cuadros
	ld (088adh),a		;9348   ; guarda los dias
	ld a,(088ach)		;934b   ; la hora
	jp escribe_la_hora_1		;934e   ; atras, a 0x922F: las de A, una encima de otra
pasa_el_cansancio:		; Cada 250 vueltas, uno menos de energia
	ld a,(088afh)		;9351   ; el cansancio
	inc a			;9354   ; el cansancio + 1
	ld (088afh),a		;9355   ; guarda el cansancio
	cp 0fah		;9358   ; el cansancio: 0xFA?
	ret c			;935a   ; sale de pasa_el_cansancio si es menor
	xor a			;935b   ; A a cero, para el cansancio
un_punto_menos_de_energia:		; Y si no queda, se acaba
	ld (088afh),a		;935c   ; guarda el cansancio
	ld a,(088b0h)		;935f   ; la energia
	and a			;9362   ; es cero? (la energia)
	ret z			;9363   ; sale de un_punto_menos_de_energia si es cero: la energia
	dec a			;9364
	ld (088b0h),a		;9365   ; guarda la energia
	jp z,empieza_a_acabarse		;9368   ; si: doce cuadros
	ld hl,(088b1h)		;936b   ; el final de la barra de energia
	di			;936e   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;936f   ; HL, la direccion de la VRAM
	xor a			;9372   ; A a cero, para al acabar una casilla pasa a la de al lado
	out (098h),a		;9373   ; a la VRAM
	ei			;9375   ; vuelven las interrupciones, y con ellas la musica
	call linea_siguiente_en_la_vram		;9376   ; al acabar una casilla pasa a la de al lado
	ld (088b1h),hl		;9379   ; guarda el final de la barra de energia
	ld a,003h		;937c   ; 3, para el efecto pedido
	ld (08822h),a		;937e   ; guarda el efecto pedido
	ret			;9381   ; fin de un_punto_menos_de_energia
mira_que_puertas_hay:		; Hotel, comidas y armeria de este cruce
	ld ix,0cf44h		;9382   ; seis
	ld b,006h		;9386   ; 6 vueltas
	call busca_el_cruce		;9388   ; en una lista de B sitios
	ld a,0ffh		;938b   ; 0xFF, para la puerta del hotel
	ld (088b3h),a		;938d   ; guarda la puerta del hotel
	ld (088b4h),a		;9390   ; guarda la puerta de la casa de comidas
	ld (088b5h),a		;9393   ; guarda la puerta de la armeria
	jr nz,mira_que_puertas_hay_1		;9396   ; no: adelante, a 0x93A4: cinco
	ld a,(ix+003h)		;9398   ; donde esta la puerta
	ld (088b3h),a		;939b   ; guarda la puerta del hotel
	ld a,(ix+004h)		;939e   ; el precio
	ld (088b8h),a		;93a1   ; guarda el precio del hotel
mira_que_puertas_hay_1:
	ld ix,0cf62h		;93a4   ; cinco
	ld b,005h		;93a8   ; 5 vueltas
	call busca_el_cruce		;93aa   ; en una lista de B sitios
	jr nz,mira_que_puertas_hay_2		;93ad   ; no: adelante, a 0x93BC: nueve
	ld a,(ix+003h)		;93af   ; donde esta la puerta
	ld (088b4h),a		;93b2   ; guarda la puerta de la casa de comidas
	ld a,(ix+004h)		;93b5   ; el precio
	ld (088b9h),a		;93b8   ; guarda el precio de la comida
	ret			;93bb   ; fin de mira_que_puertas_hay
mira_que_puertas_hay_2:
	ld ix,0cf7bh		;93bc   ; nueve
	ld b,009h		;93c0   ; 9 vueltas
	ld de,00007h		;93c2
	call busca_el_cruce_1		;93c5   ; adelante, a 0x93E5: el cruce, a lo ancho
	ret nz			;93c8   ; sale de mira_que_puertas_hay si la llamada vuelve con NZ
	ld a,(ix+003h)		;93c9   ; donde esta la puerta
	ld (088b5h),a		;93cc   ; guarda la puerta de la armeria
	ld a,(ix+004h)		;93cf   ; el precio
	ld (088bah),a		;93d2   ; guarda el precio del punial
	ld a,(ix+005h)		;93d5   ; el precio del segundo
	ld (088bbh),a		;93d8   ; guarda el precio de la pistola
	ld a,(ix+006h)		;93db   ; el precio del tercero
	ld (088bch),a		;93de   ; guarda el precio de la metralleta
	ret			;93e1   ; fin de mira_que_puertas_hay
busca_el_cruce:		; En una lista de B sitios
	ld de,00005h		;93e2
busca_el_cruce_1:
	ld hl,088d0h		;93e5   ; el cruce, a lo ancho
busca_el_cruce_2:
	ld a,(ix+000h)		;93e8   ; la columna del sitio
	cp (hl)			;93eb   ; la columna del sitio, contra el cruce, a lo ancho
	jr nz,busca_el_cruce_3		;93ec   ; no: adelante, a 0x93FF
	inc hl			;93ee   ; HL al byte siguiente de el cruce, a lo ancho
	ld a,(ix+001h)		;93ef   ; la fila del sitio
	cp (hl)			;93f2   ; la fila del sitio, contra el cruce, a lo ancho
	dec hl			;93f3   ; HL, al byte de antes del cruce, a lo ancho
	jr nz,busca_el_cruce_3		;93f4   ; no: adelante, a 0x93FF
	ld a,(088deh)		;93f6   ; a que lado mira la calle, y hacia donde no puede andar
	and 080h		;93f9   ; a que lado mira la calle: solo los bits de 0x80
	cp (ix+002h)		;93fb   ; a que lado da
	ret z			;93fe   ; sale de busca_el_cruce si es igual (a que lado da)
busca_el_cruce_3:
	add ix,de		;93ff   ; IX + DE
	djnz busca_el_cruce_2		;9401   ; repite desde 0x93E8, B vueltas: la columna del sitio
	ret			;9403   ; fin de busca_el_cruce
delante_de_la_puerta:		; Sin acarreo si esta entre la puerta y diez puntos mas
	ld hl,088d7h		;9404   ; la columna del tuareg
	cp (hl)			;9407   ; A, contra la columna del tuareg
	jr nc,delante_de_la_puerta_1		;9408   ; no: adelante, a 0x9415
	add a,010h		;940a   ; A + 0x10
	cp (hl)			;940c   ; A, contra la columna del tuareg
	jr c,delante_de_la_puerta_1		;940d   ; si: adelante, a 0x9415
	scf			;940f   ; acarreo: delante_de_la_puerta dice que no
	ccf			;9410   ; el acarreo, del reves: ahora avisa de lo contrario
	ld a,(088bdh)		;9411   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ret			;9414   ; fin de delante_de_la_puerta
delante_de_la_puerta_1:
	scf			;9415   ; acarreo: delante_de_la_puerta dice que no
	ret			;9416   ; sale con acarreo de delante_de_la_puerta
ensenia_el_precio_de_la_comida:		; Mientras se esta delante
	ld a,(088b4h)		;9417   ; la puerta de la casa de comidas
	call delante_de_la_puerta		;941a   ; sin acarreo si esta entre la puerta y diez puntos mas
	jr c,ensenia_el_precio_de_la_comida_1		;941d   ; si: adelante, a 0x9431: si es de noche
	set 7,a		;941f   ; pone el bit 7 de A
	ld (088bdh),a		;9421   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ex af,af'			;9424   ; guarda A en el otro juego
	ld a,0f1h		;9425
	ex af,af'			;9427   ; recupera el A guardado: el precio de la comida
	ld hl,01178h		;9428
	ld a,(088b9h)		;942b   ; el precio de la comida
	jp escribe_dos_cifras		;942e   ; las de A, una encima de otra
ensenia_el_precio_de_la_comida_1:
	ld a,(088bdh)		;9431   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 7,a		;9434   ; bit 7 de si es de noche?
	ret z			;9436   ; sale de ensenia_el_precio_de_la_comida si es cero: si es de noche
	res 7,a		;9437   ; quita el bit 7 de si es de noche
	ld (088bdh),a		;9439   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld hl,03178h		;943c
borra_dos_letras:		; -
	ld b,002h		;943f   ; 2 vueltas
	di			;9441   ; sin interrupciones mientras: HL, la direccion de la VRAM
borra_dos_letras_1:
	call apunta_para_escribir		;9442   ; HL, la direccion de la VRAM
	ld c,008h		;9445
	ld a,011h		;9447
borra_dos_letras_2:
	out (098h),a		;9449   ; a la VRAM
	ex (sp),hl			;944b   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;944c   ; tiempo muerto: el VDP no va mas deprisa
	dec c			;944d
	jr nz,borra_dos_letras_2		;944e   ; no: atras, a 0x9449: a la VRAM
	ld de,00040h		;9450   ; 64: para sumarlo
	add hl,de			;9453   ; HL + 64: para sumarlo
	djnz borra_dos_letras_1		;9454   ; repite desde 0x9442, 2 vueltas: HL, la direccion de la VRAM
	ei			;9456   ; vuelven las interrupciones, y con ellas la musica
	ret			;9457   ; fin de borra_dos_letras
ensenia_el_precio_del_hotel:		; Mientras se esta delante
	ld a,(088b3h)		;9458   ; la puerta del hotel
	call delante_de_la_puerta		;945b   ; sin acarreo si esta entre la puerta y diez puntos mas
	jr c,ensenia_el_precio_del_hotel_1		;945e   ; si: adelante, a 0x9472: si es de noche
	set 6,a		;9460   ; pone el bit 6 de A
	ld (088bdh),a		;9462   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ex af,af'			;9465   ; guarda A en el otro juego
	ld a,0f1h		;9466
	ex af,af'			;9468   ; recupera el A guardado: el precio del hotel
	ld hl,01178h		;9469
	ld a,(088b8h)		;946c   ; el precio del hotel
	jp escribe_dos_cifras		;946f   ; las de A, una encima de otra
ensenia_el_precio_del_hotel_1:
	ld a,(088bdh)		;9472   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 6,a		;9475   ; bit 6 de si es de noche?
	ret z			;9477   ; sale de ensenia_el_precio_del_hotel si es cero: si es de noche
	res 6,a		;9478   ; quita el bit 6 de si es de noche
	ld (088bdh),a		;947a   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld hl,03178h		;947d
	jp borra_dos_letras		;9480   ; -
apunta_una_figura:		; De 24 por 40, a la lista de pintar
	ld de,00328h		;9483
apunta_en_orden_de_altura:		; Los de mas abajo, los ultimos
	push de			;9486   ; guarda DE: el bucle lo gasta
	push af			;9487   ; guarda A y banderas: el bucle lo gasta
	push bc			;9488   ; guarda BC: el bucle lo gasta
	push hl			;9489   ; guarda HL, que saldra en DE
	ld a,e			;948a
	cp 028h		;948b   ; 0x28?
	ld a,b			;948d
	jr z,apunta_en_orden_de_altura_1		;948e   ; si: adelante, a 0x9492: 29 vueltas
	sub 014h		;9490   ; el numero se escribe aqui desde 0xA457 y 0xA45F: los de mas abajo, los ultimos
apunta_en_orden_de_altura_1:
	ld de,00007h		;9492   ; 7: para sumarlo
	ld b,01dh		;9495   ; 29 vueltas
	ld hl,05bb4h		;9497   ; 0x5BB4: a lo que se suma
apunta_en_orden_de_altura_2:
	cp (hl)			;949a   ; A, contra 0x5BB4: a lo que se suma
	jr c,apunta_en_orden_de_altura_4		;949b   ; si: adelante, a 0x94B3
	add hl,de			;949d   ; 0x5BB4: a lo que se suma + 7: para sumarlo
	djnz apunta_en_orden_de_altura_2		;949e   ; repite desde 0x949A, 29 vueltas
apunta_en_orden_de_altura_3:
	pop de			;94a0   ; DE, con lo que habia en HL
	pop bc			;94a1   ; BC otra vez, como en 0x9488
	pop af			;94a2   ; A y banderas otra vez, como en 0x9487
	dec hl			;94a3   ; HL, al byte de antes de 0x5BB4: a lo que se suma
	ld (hl),c			;94a4   ; guarda C en 0x5BB4: a lo que se suma
	inc hl			;94a5   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;94a6   ; guarda B en 0x5BB4: a lo que se suma
	inc hl			;94a7   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;94a8   ; guarda E en 0x5BB4: a lo que se suma
	inc hl			;94a9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;94aa   ; guarda D en 0x5BB4: a lo que se suma
	inc hl			;94ab   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;94ac   ; lo guarda donde apunta HL
	pop de			;94ad   ; DE otra vez, como en 0x9486
	inc hl			;94ae   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;94af   ; guarda E en 0x5BB4: a lo que se suma
	inc hl			;94b0   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;94b1   ; guarda D en 0x5BB4: a lo que se suma
	ret			;94b2   ; fin de apunta_en_orden_de_altura
apunta_en_orden_de_altura_4:
	push hl			;94b3   ; guarda HL: hace falta para otra cosa
	ld de,05c84h		;94b4
	ld a,b			;94b7   ; 29 vueltas, a A
	add a,a			;94b8   ; 29 vueltas + 29 vueltas
	ld l,a			;94b9   ; 29 vueltas + 29 vueltas, a L
	add a,a			;94ba   ; 29 vueltas + 29 vueltas + 29 vueltas + 29 vueltas
	add a,l			;94bb   ; 29 vueltas + 29 vueltas + 29 vueltas + + 29 vueltas + 29 vueltas
	add a,b			;94bc   ; 29 vueltas + 29 vueltas + 29 + 29 + 29 vueltas
	ld c,a			;94bd   ; 29 vueltas + 29 vueltas + 29 + 29 vueltas, a C
	ld b,000h		;94be   ; 0 vueltas
	ld hl,05c7dh		;94c0
	lddr		;94c3
	pop hl			;94c5   ; HL otra vez, como en 0x94B3
	jp apunta_en_orden_de_altura_3		;94c6   ; atras, a 0x94A0
vacia_la_lista_de_pintar:		; Treinta
	ld hl,05bb3h		;94c9   ; la lista de pintar
	ld de,05bb4h		;94cc
	ld bc,000d1h		;94cf   ; 209 bytes
	ld (hl),0ffh		;94d2   ; 0xFF, en la lista de pintar
	ldir		;94d4   ; copia la lista de pintar
	ret			;94d6   ; fin de vacia_la_lista_de_pintar
pinta_la_lista:		; Todas las figuras apuntadas
	ld ix,05bb3h		;94d7   ; la lista de pintar
	ld b,01eh		;94db   ; 30 vueltas
pinta_la_lista_1:
	push bc			;94dd   ; guarda BC mientras llama a gira_la_figura y pinta_una_figura
	ld c,(ix+000h)		;94de   ; la columna de la figura
	ld b,(ix+001h)		;94e1   ; su linea
	ld a,0ffh		;94e4   ; 0xFF, a comparar con su linea
	cp b			;94e6   ; 0xFF, a comparar con su linea, contra su linea
	jr z,pinta_la_lista_2		;94e7   ; si: adelante, a 0x9503
	ld e,(ix+002h)		;94e9   ; su dibujo
	ld d,(ix+003h)		;94ec   ; su dibujo, byte alto
	ld a,(ix+004h)		;94ef   ; si va girada
	and a			;94f2   ; es cero? (si va girada)
	push ix		;94f3   ; guarda IX mientras llama a gira_la_figura
	call nz,gira_la_figura		;94f5   ; con la tabla de 0x7F00
	pop ix		;94f8   ; IX otra vez: sus lineas
	ld l,(ix+005h)		;94fa   ; sus lineas
	ld h,(ix+006h)		;94fd   ; sus bytes de ancho
	call pinta_una_figura		;9500   ; con mascara, corrida punto a punto
pinta_la_lista_2:
	ld de,00007h		;9503   ; 7: para sumarlo
	add ix,de		;9506   ; IX, 7 mas: a lo que sigue
	pop bc			;9508   ; BC otra vez, como en 0x94DD
	djnz pinta_la_lista_1		;9509   ; repite desde 0x94DD, 30 vueltas: la columna de la figura
	ret			;950b   ; fin de pinta_la_lista
apunta_las_fachadas_tocadas:		; Para reponer solo esas
	ld ix,05bb3h		;950c   ; la lista de pintar
	ld b,01eh		;9510   ; 30 vueltas
	ld hl,088c9h		;9512   ; que fachadas hay que reponer
apunta_las_fachadas_tocadas_1:
	push bc			;9515   ; guarda BC: el bucle lo gasta
	ld a,(ix+000h)		;9516   ; la columna de la figura
	ld b,a			;9519   ; la columna de la figura, a B
	and 01fh		;951a   ; la columna de la figura: solo los bits de 0x1F
	cp 009h		;951c   ; la columna de la figura: 9?
	ld c,000h		;951e
	jr c,apunta_las_fachadas_tocadas_2		;9520   ; si: adelante, a 0x9524
	ld c,001h		;9522
apunta_las_fachadas_tocadas_2:
	ld a,b			;9524   ; la columna de la figura, a A
	rlca			;9525   ; la columna de la figura: gira a la izquierda
	rlca			;9526   ; la columna de la figura: gira a la izquierda
	rlca			;9527   ; la columna de la figura: gira a la izquierda
	and 007h		;9528   ; la columna de la figura: solo los bits de 7
	inc a			;952a   ; la columna de la figura + 1
	ld b,a			;952b   ; la columna de la figura, a B
	ld a,c			;952c
	scf			;952d   ; acarreo: apunta_las_fachadas_tocadas dice que no
apunta_las_fachadas_tocadas_3:
	rla			;952e   ; A: a la izquierda, con el acarreo
	djnz apunta_las_fachadas_tocadas_3		;952f   ; repite desde 0x952E, B vueltas
	or (hl)			;9531   ; A, junto con que fachadas hay que reponer
	ld (hl),a			;9532   ; lo guarda en que fachadas hay que reponer
	ld de,00007h		;9533   ; 7: para sumarlo
	add ix,de		;9536   ; IX, 7 mas: a lo que sigue
	pop bc			;9538   ; BC otra vez, como en 0x9515
	djnz apunta_las_fachadas_tocadas_1		;9539   ; repite desde 0x9515, 30 vueltas: la columna de la figura
	ret			;953b   ; fin de apunta_las_fachadas_tocadas
repone_las_fachadas:		; Las que han tapado las figuras
	ld de,04220h		;953c
	ld ix,(088e9h)		;953f   ; la ficha del cruce
	ld b,004h		;9543   ; 4 vueltas
repone_las_fachadas_1:
	ld a,(088c9h)		;9545   ; que fachadas hay que reponer
	and 003h		;9548   ; que fachadas hay que reponer: solo los bits de 3
	jr nz,repone_las_fachadas_3		;954a   ; no: adelante, a 0x9560: seis bytes cada
	inc ix		;954c   ; IX al byte siguiente
	ld hl,00008h		;954e   ; 8: a lo que se suma
	add hl,de			;9551   ; 8: a lo que se suma + DE
	ex de,hl			;9552   ; HL pasa a DE, y al reves
repone_las_fachadas_2:
	ld a,(088c9h)		;9553   ; que fachadas hay que reponer
	srl a		;9556   ; entre 4: que fachadas hay que reponer
	srl a		;9558   ; entre 4: que fachadas hay que reponer
	ld (088c9h),a		;955a   ; guarda que fachadas hay que reponer
	djnz repone_las_fachadas_1		;955d   ; repite desde 0x9545, 4 vueltas: que fachadas hay que reponer
	ret			;955f   ; fin de repone_las_fachadas
repone_las_fachadas_3:
	push bc			;9560   ; guarda BC mientras llama a donde_esta_la_fachada y repone_dos_bloques
	call donde_esta_la_fachada		;9561   ; seis bytes cada una
	ld bc,00004h		;9564   ; 4: para sumarlo
	add hl,bc			;9567   ; HL + 4: para sumarlo
	ld a,(088c9h)		;9568   ; que fachadas hay que reponer
	bit 0,a		;956b   ; bit 0 de que fachadas hay que reponer?
	call z,repone_dos_bloques_2		;956d   ; adelante, a 0x95A8
	call nz,repone_dos_bloques		;9570   ; Y el borde de abajo
	inc hl			;9573   ; HL al byte siguiente, para la proxima
	ld a,(088c9h)		;9574   ; que fachadas hay que reponer
	bit 1,a		;9577   ; bit 1 de que fachadas hay que reponer?
	call z,repone_dos_bloques_2		;9579   ; adelante, a 0x95A8
	call nz,repone_dos_bloques		;957c   ; Y el borde de abajo
	pop bc			;957f   ; BC otra vez, como en 0x9560
	inc ix		;9580   ; IX al byte siguiente
	jr repone_las_fachadas_2		;9582   ; atras, a 0x9553: que fachadas hay que reponer
repone_dos_bloques:		; Y el borde de abajo
	ld a,(hl)			;9584   ; lee el byte que toca
	push hl			;9585   ; guarda HL mientras llama a donde_esta_el_bloque_grande y copia_32_por_32
	call donde_esta_el_bloque_grande		;9586   ; 144 bytes cada uno
	call copia_32_por_32		;9589   ; cuatro bytes por linea
	ex de,hl			;958c   ; HL pasa a DE: cuatro bytes por linea
	ld a,030h		;958d
repone_dos_bloques_1:
	ld e,l			;958f
	ld d,h			;9590
	inc de			;9591   ; DE al byte siguiente, para la proxima
	ld (hl),000h		;9592
	ldi		;9594   ; copia un byte
	ldi		;9596   ; copia un byte
	ldi		;9598   ; copia un byte
	ld de,0001dh		;959a   ; 29: para sumarlo
	add hl,de			;959d   ; HL + 29: para sumarlo
	dec a			;959e
	jr nz,repone_dos_bloques_1		;959f   ; no: atras, a 0x958F
	ld de,0f604h		;95a1   ; 2556 menos, al sumarlo
	add hl,de			;95a4   ; 29: para sumarlo + 2556 menos, al sumarlo
	ex de,hl			;95a5   ; HL pasa a DE, y al reves
	pop hl			;95a6   ; HL otra vez, como en 0x9585
	ret			;95a7   ; fin de repone_dos_bloques
repone_dos_bloques_2:
	push af			;95a8   ; guarda A y banderas: hace falta para otra cosa
	push hl			;95a9   ; guarda HL: hace falta para otra cosa
	ld hl,00004h		;95aa   ; 4: a lo que se suma
	add hl,de			;95ad   ; 4: a lo que se suma + DE
	ex de,hl			;95ae   ; HL pasa a DE, y al reves
	pop hl			;95af   ; HL otra vez, como en 0x95A9
	pop af			;95b0   ; A y banderas otra vez, como en 0x95A8
	ret			;95b1   ; fin de repone_dos_bloques
pinta_el_suelo:		; Mas oscuro de noche, y negro donde no sigue la calle
	ld hl,088bdh		;95b2   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld a,01bh		;95b5   ; 0x1B, para guardarlo en el borde de abajo
	bit 3,(hl)		;95b7   ; bit 3 de si es de noche?
	jr z,pinta_el_suelo_1		;95b9   ; no: adelante, a 0x95BD: el borde de abajo
	ld a,014h		;95bb   ; 0x14, para guardarlo en el borde de abajo
pinta_el_suelo_1:
	ld hl,04fa0h		;95bd   ; el borde de abajo
	ld de,04fa1h		;95c0
	ld bc,000bfh		;95c3   ; 191 bytes
	ld (hl),a			;95c6   ; lo guarda en el borde de abajo
	ldir		;95c7   ; copia el borde de abajo
	ld a,(ix+001h)		;95c9   ; las salidas del cruce
	bit 0,a		;95cc   ; bit 0 de las salidas del cruce?
	call z,pinta_el_suelo_5		;95ce   ; adelante, a 0x95EA: 12 vueltas
	bit 1,a		;95d1   ; bit 1 de A?
	ret nz			;95d3   ; sale de pinta_el_suelo si no es cero
	ld hl,04fa0h		;95d4   ; el borde de abajo
	ld de,00010h		;95d7
	ld b,010h		;95da   ; 16 vueltas
pinta_el_suelo_2:
	ld c,006h		;95dc
pinta_el_suelo_3:
	push bc			;95de   ; guarda BC: el bucle lo gasta
pinta_el_suelo_4:
	ld (hl),011h		;95df   ; 0x11, en el borde de abajo
	inc hl			;95e1   ; HL al byte siguiente de el borde de abajo
	djnz pinta_el_suelo_4		;95e2   ; repite desde 0x95DF, 16 vueltas
	add hl,de			;95e4   ; el borde de abajo + DE
	pop bc			;95e5   ; BC otra vez, como en 0x95DE
	dec c			;95e6
	jr nz,pinta_el_suelo_3		;95e7   ; no: atras, a 0x95DE
	ret			;95e9   ; fin de pinta_el_suelo
pinta_el_suelo_5:
	ld hl,04fb4h		;95ea
	ld de,00014h		;95ed
	ld b,00ch		;95f0   ; 12 vueltas
	jr pinta_el_suelo_2		;95f2   ; atras, a 0x95DC
mira_si_hay_casa:		; De las 47; pone a los cuatro de dentro
	ld a,0ffh		;95f4   ; 0xFF, para la puerta de la casa
	ld (088b6h),a		;95f6   ; guarda la puerta de la casa
	ld a,(088bdh)		;95f9   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	res 5,a		;95fc   ; quita el bit 5 de si es de noche
	ld (088bdh),a		;95fe   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ld ix,050a0h		;9601
	ld de,00009h		;9605
	ld b,02fh		;9608   ; 47 vueltas
	call busca_el_cruce_1		;960a   ; atras, a 0x93E5: el cruce, a lo ancho
	ret nz			;960d   ; sale de mira_si_hay_casa si la llamada vuelve con NZ
	ld (088c5h),ix		;960e   ; guarda la casa en la que esta
	ld a,(ix+003h)		;9612   ; donde esta la puerta
	ld (088b6h),a		;9615   ; guarda la puerta de la casa
	ld a,(ix+004h)		;9618   ; el precio
	ld (088b7h),a		;961b   ; guarda como es la casa por dentro
	push ix		;961e   ; guarda IX, que saldra en HL
	ld de,0de5bh		;9620
	ld hl,0de5ah		;9623   ; los de dentro
	ld bc,00027h		;9626   ; 39 bytes
	ld (hl),000h		;9629   ; 0, en los de dentro
	ldir		;962b   ; copia los de dentro
	ld hl,0de5ah		;962d   ; los de dentro
	ld b,004h		;9630   ; 4 vueltas
mira_si_hay_casa_1:
	ld a,(ix+005h)		;9632   ; el precio del segundo
	ld (hl),a			;9635   ; lo guarda en los de dentro
	call numero_al_azar		;9636   ; con la ROM como dado
	cp 0e0h		;9639   ; 0xE0?
	jr c,mira_si_hay_casa_2		;963b   ; si: adelante, a 0x963F
	sub 020h		;963d   ; A - 0x20
mira_si_hay_casa_2:
	inc hl			;963f   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9640   ; lo guarda donde apunta HL
	inc hl			;9641   ; HL al byte siguiente, para la proxima
	inc hl			;9642   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9643   ; lo guarda donde apunta HL
	inc hl			;9644   ; HL al byte siguiente, para la proxima
	inc hl			;9645   ; HL al byte siguiente, para la proxima
	call numero_al_azar		;9646   ; con la ROM como dado
	and 01fh		;9649   ; A: solo los bits de 0x1F
	add a,040h		;964b   ; A + 0x40
	ld (hl),a			;964d   ; lo guarda donde apunta HL: con la ROM como dado
	inc hl			;964e   ; HL al byte siguiente, para la proxima
	ld a,(ix+005h)		;964f   ; el precio del segundo
	cp 008h		;9652   ; el precio del segundo: 8?
	jr nz,mira_si_hay_casa_3		;9654   ; no: adelante, a 0x965A
	ld (hl),0e0h		;9656
	jr mira_si_hay_casa_4		;9658   ; adelante, a 0x965C
mira_si_hay_casa_3:
	ld (hl),005h		;965a
mira_si_hay_casa_4:
	ld a,b			;965c
	ld bc,00004h		;965d   ; 4: para sumarlo
	add hl,bc			;9660   ; HL + 4: para sumarlo
	ld b,a			;9661
	inc ix		;9662   ; IX al byte siguiente
	djnz mira_si_hay_casa_1		;9664   ; repite desde 0x9632, 4 vueltas: el precio del segundo
	pop hl			;9666   ; HL, con lo que habia en IX
	ld bc,(088c7h)		;9667   ; la casa de Zoraida
	ld a,l			;966b
	cp c			;966c   ; A, contra la casa de Zoraida, byte bajo
	jr nz,mira_si_hay_casa_5		;966d   ; no: adelante, a 0x967C: si es de noche
	ld a,h			;966f
	cp b			;9670   ; A, contra la casa de Zoraida, byte alto
	jr nz,mira_si_hay_casa_5		;9671   ; no: adelante, a 0x967C: si es de noche
	ld a,(088bdh)		;9673   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	set 5,a		;9676   ; pone el bit 5 de si es de noche
	ld (088bdh),a		;9678   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ret			;967b   ; fin de mira_si_hay_casa
mira_si_hay_casa_5:
	ld a,(088bdh)		;967c   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	res 5,a		;967f   ; quita el bit 5 de si es de noche
	ld (088bdh),a		;9681   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	ret			;9684   ; fin de mira_si_hay_casa
entra_en_la_casa:		; Por la puerta
	ld a,(088b6h)		;9685   ; la puerta de la casa
	call delante_de_la_puerta		;9688   ; sin acarreo si esta entre la puerta y diez puntos mas
	ret c			;968b   ; sale de entra_en_la_casa si delante_de_la_puerta vuelve con C
	ld hl,(088e9h)		;968c   ; la ficha del cruce
	ld (088ebh),hl		;968f   ; guarda la ficha de la calle, mientras esta dentro
	ld hl,0d4dch		;9692   ; cinco, de seis bytes
	ld de,00006h		;9695   ; 6: para sumarlo
	ld a,(088b7h)		;9698   ; como es la casa por dentro
	cp 000h		;969b   ; como es la casa por dentro: 0?
	jr z,entra_en_la_casa_1		;969d   ; si: adelante, a 0x96AA: la ficha del cruce
	add hl,de			;969f   ; cinco, de seis bytes + 6: para sumarlo
	cp 001h		;96a0   ; como es la casa por dentro: 1?
	jr z,entra_en_la_casa_1		;96a2   ; si: adelante, a 0x96AA: la ficha del cruce
	add hl,de			;96a4   ; cinco, de seis bytes + 6: para sumarlo
	cp 002h		;96a5   ; como es la casa por dentro: 2?
	jr z,entra_en_la_casa_1		;96a7   ; si: adelante, a 0x96AA: la ficha del cruce
	add hl,de			;96a9   ; cinco, de seis bytes + 6: para sumarlo
entra_en_la_casa_1:
	ld (088e9h),hl		;96aa   ; guarda la ficha del cruce
	ld hl,088bdh		;96ad   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	set 4,(hl)		;96b0   ; pone el bit 4 de si es de noche
	ld hl,05010h		;96b2
	ld (088d7h),hl		;96b5   ; guarda la columna del tuareg
	ld sp,06bcbh		;96b8
	jp entra_en_una_casa		;96bb   ; empieza sin nadie en la calle
gira_la_figura:		; Con la tabla de 0x7F00
	push bc			;96be   ; guarda BC: el bucle lo gasta
	ex de,hl			;96bf   ; HL pasa a DE, y al reves
	ld d,07fh		;96c0
	ld ix,05c85h		;96c2
	ld b,050h		;96c6   ; 80 vueltas
gira_la_figura_1:
	ld e,(hl)			;96c8
	ld a,(de)			;96c9   ; lee el byte que toca: el byte girado
	ld (ix+002h),a		;96ca   ; guarda el byte girado
	inc hl			;96cd   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;96ce
	ld a,(de)			;96cf   ; lee el byte que toca: el byte girado
	ld (ix+001h),a		;96d0   ; guarda el byte girado
	inc hl			;96d3   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;96d4
	ld a,(de)			;96d5   ; lee el byte que toca: el byte girado
	ld (ix+000h),a		;96d6   ; guarda el byte girado
	inc hl			;96d9   ; HL al byte siguiente, para la proxima
	inc ix		;96da   ; IX al byte siguiente
	inc ix		;96dc   ; IX al byte siguiente
	inc ix		;96de   ; IX al byte siguiente
	djnz gira_la_figura_1		;96e0   ; repite desde 0x96C8, 80 vueltas: el byte girado
	ld de,05c85h		;96e2
	pop bc			;96e5   ; BC otra vez, como en 0x96BE
	ret			;96e6   ; fin de gira_la_figura
tabla_de_bytes_girados:		; 256, en 0x7F00
	ld c,000h		;96e7
	ld hl,07f00h		;96e9   ; la tabla de bytes girados
	ld e,000h		;96ec
tabla_de_bytes_girados_1:
	ld b,008h		;96ee   ; 8 vueltas
tabla_de_bytes_girados_2:
	rlc e		;96f0   ; E: gira a la izquierda
	rra			;96f2   ; A: a la derecha: el bit 0 sale al acarreo
	djnz tabla_de_bytes_girados_2		;96f3   ; repite desde 0x96F0, 8 vueltas
	ld (hl),a			;96f5   ; lo guarda en la tabla de bytes girados
	inc hl			;96f6   ; HL al byte siguiente de la tabla de bytes girados
	inc e			;96f7
	dec c			;96f8
	jr nz,tabla_de_bytes_girados_1		;96f9   ; no: atras, a 0x96EE: 8 vueltas
	ret			;96fb   ; fin de tabla_de_bytes_girados
noche_o_dia:		; De ocho de la tarde a siete, todo mas oscuro
	ld a,(088ach)		;96fc   ; la hora
	cp 007h		;96ff   ; la hora: 7?
	jr c,noche_o_dia_1		;9701   ; si: adelante, a 0x9717: si es de noche
	cp 020h		;9703   ; la hora: 0x20?
	jr nc,noche_o_dia_1		;9705   ; no: adelante, a 0x9717: si es de noche
	ld a,(088bdh)		;9707   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 3,a		;970a   ; bit 3 de si es de noche?
	jp z,vuelta_de_la_partida		;970c   ; no: un cuadro
	res 3,a		;970f   ; quita el bit 3 de si es de noche
	ld (088bdh),a		;9711   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	jp pinta_la_calle		;9714   ; las cuatro fachadas y el suelo
noche_o_dia_1:
	ld a,(088bdh)		;9717   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 3,a		;971a   ; bit 3 de si es de noche?
	jp nz,vuelta_de_la_partida		;971c   ; si: un cuadro
	set 3,a		;971f   ; pone el bit 3 de si es de noche
	ld (088bdh),a		;9721   ; guarda si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	jp pinta_la_calle		;9724   ; las cuatro fachadas y el suelo
baja_por_la_calle:		; Los pasos de torcer hacia abajo
	dec a			;9727
	ld (088dbh),a		;9728   ; guarda los pasos de bajar por una calle
	jr z,baja_por_la_calle_1		;972b   ; si: adelante, a 0x9741: la linea del tuareg
	ld hl,04c30h		;972d
	ld bc,00310h		;9730
	ld a,(088d8h)		;9733   ; la linea del tuareg
	add a,002h		;9736   ; la linea del tuareg + 2
	ld (088d8h),a		;9738   ; guarda la linea del tuareg
	ld hl,088fbh		;973b
	jp va_hacia_arriba_3		;973e   ; atras, a 0x8DD2: el paso del tuareg
baja_por_la_calle_1:
	ld a,052h		;9741   ; 0x52, para la linea del tuareg
	ld (088d8h),a		;9743   ; guarda la linea del tuareg
	ld ix,(088e9h)		;9746   ; la ficha del cruce
	ld hl,070d3h		;974a
	ld (088e7h),hl		;974d   ; guarda el dibujo del tuareg
	ld a,(088deh)		;9750   ; a que lado mira la calle, y hacia donde no puede andar
	bit 7,a		;9753   ; bit 7 de a que lado mira la calle?
	jr z,baja_por_la_calle_2		;9755   ; no: adelante, a 0x976F: a que lado mira la calle
	res 7,a		;9757   ; quita el bit 7 de a que lado mira la calle
	ld (088deh),a		;9759   ; guarda a que lado mira la calle, y hacia donde no puede andar
	ld a,0ffh		;975c   ; 0xFF, para si mira a la izquierda
	ld (088d9h),a		;975e   ; guarda si mira a la izquierda
	ld a,060h		;9761   ; 0x60, para la columna del tuareg
	ld (088d7h),a		;9763   ; guarda la columna del tuareg
	call pinta_la_brujula		;9766   ; NESO u ONES
	ld bc,0000ch		;9769
	jp ficha_mas_adelante		;976c   ; BC fichas, y vuelve a empezar al llegar al final
baja_por_la_calle_2:
	set 7,a		;976f   ; pone el bit 7 de a que lado mira la calle
	ld (088deh),a		;9771   ; guarda a que lado mira la calle, y hacia donde no puede andar
	ld a,0a2h		;9774   ; 0xA2, para la columna del tuareg
	ld (088d7h),a		;9776   ; guarda la columna del tuareg
	xor a			;9779   ; A a cero, para si mira a la izquierda
	ld (088d9h),a		;977a   ; guarda si mira a la izquierda
	call pinta_la_brujula		;977d   ; NESO u ONES
	ld bc,0000ch		;9780
	jp ficha_mas_atras		;9783   ; BC fichas

; ----------------------------------------------------------------------
; DATOS resto_9786: Un trozo de programa que nadie ejecuta
;   0x9786..0x9797  (17 bytes)
DATA_resto_9786:
	defb 0c5h,0e5h,036h,000h,023h,010h,0fbh,0e1h,001h,020h,000h,009h,0c1h,00dh,020h,0f0h	; 9786  ..6.#.... .... .
	defb 0c9h	; 9796

; ======================================================================
; CODIGO 0x9797..0x9d4b  (1460 bytes)
; ======================================================================


aparta_a_los_que_estan_lejos:		; Solo se mueven los de los cruces de al lado
	ld b,0b6h		;9797   ; 182 vueltas
	ld ix,05303h		;9799
	ld de,0000ah		;979d
	ld hl,(088d0h)		;97a0   ; el cruce, a lo ancho
aparta_a_los_que_estan_lejos_1:
	res 7,(ix+009h)		;97a3   ; quita el bit 7: el paso, y si ya ha hablado
	ld a,(ix+000h)		;97a7   ; quien es, y si se esta muriendo
	and 00fh		;97aa   ; quien es, y si se esta muriendo: solo los bits de 0x0F
	ld (ix+000h),a		;97ac   ; guarda quien es, y si se esta muriendo
	ld a,l			;97af   ; el cruce, a lo ancho, byte bajo, a A
	cp (ix+002h)		;97b0   ; en que cruce esta, a lo ancho
	jr c,aparta_a_los_que_estan_lejos_2		;97b3   ; si: adelante, a 0x97D6: quita el bit 7
	ld a,(ix+002h)		;97b5   ; en que cruce esta, a lo ancho
	add a,003h		;97b8   ; en que cruce esta, a lo ancho + 3
	cp l			;97ba   ; en que cruce esta, a lo ancho, contra el cruce, a lo ancho, byte bajo
	jr c,aparta_a_los_que_estan_lejos_2		;97bb   ; si: adelante, a 0x97D6: quita el bit 7
	ld a,h			;97bd   ; el cruce, a lo ancho, byte alto, a A
	add a,(ix+004h)		;97be   ; en que cruce esta, a lo alto
	cp 008h		;97c1   ; el cruce, a lo ancho, byte alto: 8?
	jr c,aparta_a_los_que_estan_lejos_2		;97c3   ; si: adelante, a 0x97D6: quita el bit 7
	cp 00ch		;97c5   ; el cruce, a lo ancho, byte alto: 0x0C?
	jr nc,aparta_a_los_que_estan_lejos_2		;97c7   ; no: adelante, a 0x97D6: quita el bit 7
	res 7,(ix+008h)		;97c9   ; quita el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	res 7,(ix+000h)		;97cd   ; quita el bit 7: quien es, y si se esta muriendo
	add ix,de		;97d1   ; IX + DE
	djnz aparta_a_los_que_estan_lejos_1		;97d3   ; repite desde 0x97A3, 182 vueltas: quita el bit 7
	ret			;97d5   ; fin de aparta_a_los_que_estan_lejos
aparta_a_los_que_estan_lejos_2:
	res 7,(ix+000h)		;97d6   ; quita el bit 7: quien es, y si se esta muriendo
	add ix,de		;97da   ; IX + DE
	djnz aparta_a_los_que_estan_lejos_1		;97dc   ; repite desde 0x97A3, 182 vueltas: quita el bit 7
	ret			;97de   ; fin de aparta_a_los_que_estan_lejos
salidas_del_cruce:		; De una tabla de medios bytes
	ld a,b			;97df
	add a,a			;97e0   ; dos medios bytes por cruce
	ld b,a			;97e1
	add a,a			;97e2   ; por cuatro
	add a,b			;97e3
	add a,a			;97e4   ; por doce
	bit 6,l		;97e5   ; bit 6 de L?
	jr z,salidas_del_cruce_1		;97e7   ; no: adelante, a 0x97EB: 0 vueltas
	add a,006h		;97e9   ; A + 6
salidas_del_cruce_1:
	srl c		;97eb   ; C: entre 2
	push af			;97ed   ; guarda A y banderas: hace falta para otra cosa (0 vueltas)
	add a,c			;97ee
	ld c,a			;97ef
	ld b,000h		;97f0   ; 0 vueltas
	ld hl,05b47h		;97f2   ; las salidas de la ciudad
	add hl,bc			;97f5   ; las salidas de la ciudad + BC
	ld c,(hl)			;97f6   ; C, de las salidas de la ciudad
	pop af			;97f7   ; A y banderas otra vez, como en 0x97ED
	ret c			;97f8   ; sale de salidas_del_cruce si hay acarreo
	rlc c		;97f9   ; las salidas de la ciudad: gira a la izquierda
	rlc c		;97fb   ; las salidas de la ciudad: gira a la izquierda
	rlc c		;97fd   ; las salidas de la ciudad: gira a la izquierda
	rlc c		;97ff   ; las salidas de la ciudad: gira a la izquierda
	ret			;9801   ; fin de salidas_del_cruce
mueve_a_la_gente:		; Los 182
	ld a,(088bdh)		;9802   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 4,a		;9805   ; bit 4 de si es de noche?
	jp nz,mueve_a_los_de_dentro		;9807   ; si: los cuatro
	ld b,0b6h		;980a   ; 182 vueltas
	ld ix,05303h		;980c
	ld de,0000ah		;9810   ; 10: para sumarlo
mueve_a_la_gente_1:
	bit 7,(ix+000h)		;9813   ; mira el bit 7: quien es, y si se esta muriendo
	jp z,mueve_a_la_gente_4		;9817   ; si: adelante, a 0x9826: quien es, y si se esta muriendo
mueve_a_la_gente_2:
	add ix,de		;981a   ; IX, 10 mas: a lo que sigue
	djnz mueve_a_la_gente_1		;981c   ; repite desde 0x9813, 182 vueltas: mira el bit 7
	ret			;981e   ; fin de mueve_a_la_gente
mueve_a_la_gente_3:
	pop bc			;981f   ; saca BC, que se guardo antes de llegar aqui
	ld de,0000ah		;9820
	jp mueve_a_la_gente_2		;9823   ; atras, a 0x981A
mueve_a_la_gente_4:
	push bc			;9826   ; guarda BC: se saca mas adelante, en otra parte
	ld a,(ix+000h)		;9827   ; quien es, y si se esta muriendo
	cp 001h		;982a   ; quien es, y si se esta muriendo: 1?
	jp z,un_vecino		;982c   ; si: anda, y si lo tocas te quedas su dinero
	cp 002h		;982f   ; quien es, y si se esta muriendo: 2?
	jp z,el_de_la_ventana		;9831   ; si: tira un tiesto cuando pasas por debajo
	cp 003h		;9834   ; quien es, y si se esta muriendo: 3?
	jp z,un_ladron		;9836   ; si: corre a seis puntos por paso
	cp 004h		;9839   ; quien es, y si se esta muriendo: 4?
	jp z,un_guardian		;983b   ; si: delante de la puerta de su casa
	cp 005h		;983e   ; quien es, y si se esta muriendo: 5?
	jp z,un_confidente		;9840   ; si: anda, y cobra diez monedas por el consejo
	cp 006h		;9843   ; quien es, y si se esta muriendo: 6?
	jp z,mueve_a_la_gente_3		;9845   ; si: atras, a 0x981F
	call muere_uno_de_la_calle		;9848   ; parpadea y sale otro en otra parte del barrio
	jp mueve_a_la_gente_3		;984b   ; atras, a 0x981F
un_vecino:		; Anda, y si lo tocas te quedas su dinero
	ld hl,0890dh		;984e
	ld (088cch),hl		;9851   ; guarda los pasos de quien se mueve
anda_como_un_vecino:		; Lo mismo para el confidente
	call esta_en_la_pantalla		;9854   ; 88E2
	call le_da_un_disparo		;9857   ; si esta en la pantalla
	call si_se_ve_mira_si_toca		;985a   ; -
	bit 7,(ix+009h)		;985d   ; mira el bit 7: el paso, y si ya ha hablado
	jr z,anda_como_un_vecino_1		;9861   ; si: adelante, a 0x987E: en que cruce esta, a lo ancho
	ld a,(088e2h)		;9863   ; si esta en la pantalla
	and a			;9866   ; es cero? (si esta en la pantalla)
	jp z,mueve_a_la_gente_3		;9867   ; si: atras, a 0x981F
	ld a,(ix+009h)		;986a   ; el paso, y si ya ha hablado
	call da_un_paso_2		;986d   ; adelante, a 0x9B21: los pasos de quien se mueve
	ld a,(088c0h)		;9870   ; lo que dura el bocadillo
	and a			;9873   ; es cero? (lo que dura el bocadillo)
	jp nz,mueve_a_la_gente_3		;9874   ; no: atras, a 0x981F
	res 7,(ix+009h)		;9877   ; quita el bit 7: el paso, y si ya ha hablado
	jp mueve_a_la_gente_3		;987b   ; atras, a 0x981F
anda_como_un_vecino_1:
	ld c,(ix+002h)		;987e   ; en que cruce esta, a lo ancho
	ld b,(ix+004h)		;9881   ; en que cruce esta, a lo alto
	ld l,(ix+008h)		;9884   ; su barrio, si esta enfadado, hacia donde va y a que lado
	call salidas_del_cruce		;9887   ; de una tabla de medios bytes
	bit 6,(ix+008h)		;988a   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	ld a,(ix+000h)		;988e   ; quien es, y si se esta muriendo
	jp nz,anda_como_un_vecino_13		;9891   ; no: adelante, a 0x9925: con la ROM como dado
	cp 003h		;9894   ; quien es, y si se esta muriendo: 3?
	jp z,anda_como_un_vecino_2		;9896   ; si: adelante, a 0x989E: su columna, mirando al norte
	call numero_al_azar		;9899   ; con la ROM como dado
	bit 0,a		;989c   ; bit 0 de A?
anda_como_un_vecino_2:
	ld a,(ix+001h)		;989e   ; su columna, mirando al norte
	jr nz,anda_como_un_vecino_3		;98a1   ; no: adelante, a 0x98A8: mira el bit 5
	cp 080h		;98a3   ; su columna, mirando al norte: 0x80?
	jp z,elige_calle_mirando_al_norte		;98a5   ; si: para acercarse al tuareg o seguir
anda_como_un_vecino_3:
	bit 5,(ix+008h)		;98a8   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,anda_como_un_vecino_8		;98ac   ; si: adelante, a 0x98E8
	cp 080h		;98ae   ; su columna, mirando al norte: 0x80?
	jr c,anda_como_un_vecino_4		;98b0   ; si: adelante, a 0x98BA: su columna, mirando al norte
	bit 0,c		;98b2   ; bit 0 de C?
	jr z,anda_como_un_vecino_5		;98b4   ; no: adelante, a 0x98C5: quita el bit 5
	cp 0e6h		;98b6   ; su columna, mirando al norte: 0xE6?
	jr nc,anda_como_un_vecino_6		;98b8   ; no: adelante, a 0x98CF: en que cruce esta, a lo ancho
anda_como_un_vecino_4:
	add a,003h		;98ba   ; su columna, mirando al norte + 3
	ld (ix+001h),a		;98bc   ; guarda su columna, mirando al norte
	call da_un_paso		;98bf   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;98c2   ; atras, a 0x981F
anda_como_un_vecino_5:
	res 5,(ix+008h)		;98c5   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;98c9   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;98cc   ; atras, a 0x981F
anda_como_un_vecino_6:
	ld a,(ix+002h)		;98cf   ; en que cruce esta, a lo ancho
	inc a			;98d2   ; en que cruce esta, a lo ancho + 1
	cp 00ch		;98d3   ; en que cruce esta, a lo ancho: 0x0C?
	jr c,anda_como_un_vecino_7		;98d5   ; si: adelante, a 0x98D8: Y no sale de su barrio
	xor a			;98d7   ; A a cero, para Y no sale de su barrio
anda_como_un_vecino_7:
	ld c,a			;98d8
	call cabe_en_el_cruce_de_al_lado		;98d9   ; Y no sale de su barrio
	jr c,anda_como_un_vecino_5		;98dc   ; si: atras, a 0x98C5: quita el bit 5
	ld (ix+002h),c		;98de   ; guarda en que cruce esta, a lo ancho
	ld (ix+001h),002h		;98e1   ; su columna, mirando al norte: 2
	jp mueve_a_la_gente_3		;98e5   ; atras, a 0x981F
anda_como_un_vecino_8:
	cp 082h		;98e8   ; su columna, mirando al norte: 0x82?
	jp nc,anda_como_un_vecino_9		;98ea   ; no: adelante, a 0x98F6: su columna, mirando al norte
	bit 1,c		;98ed   ; bit 1 de C?
	jr z,anda_como_un_vecino_10		;98ef   ; no: adelante, a 0x9901: pone el bit 5
	cp 003h		;98f1   ; su columna, mirando al norte: 3?
	jp c,anda_como_un_vecino_11		;98f3   ; si: adelante, a 0x990B: en que cruce esta, a lo ancho
anda_como_un_vecino_9:
	sub 003h		;98f6   ; su columna, mirando al norte - 3
	ld (ix+001h),a		;98f8   ; guarda su columna, mirando al norte
	call da_un_paso		;98fb   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;98fe   ; atras, a 0x981F
anda_como_un_vecino_10:
	set 5,(ix+008h)		;9901   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;9905   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9908   ; atras, a 0x981F
anda_como_un_vecino_11:
	ld a,(ix+002h)		;990b   ; en que cruce esta, a lo ancho
	sub 001h		;990e   ; en que cruce esta, a lo ancho - 1
	jr nc,anda_como_un_vecino_12		;9910   ; no: adelante, a 0x9914: Y no sale de su barrio
	ld a,00bh		;9912
anda_como_un_vecino_12:
	ld c,a			;9914
	call cabe_en_el_cruce_de_al_lado		;9915   ; Y no sale de su barrio
	jp c,anda_como_un_vecino_10		;9918   ; si: atras, a 0x9901: pone el bit 5
	ld (ix+002h),c		;991b   ; guarda en que cruce esta, a lo ancho
	ld (ix+001h),0e8h		;991e   ; su columna, mirando al norte: 0xE8
	jp mueve_a_la_gente_3		;9922   ; atras, a 0x981F
anda_como_un_vecino_13:
	cp 003h		;9925   ; quien es, y si se esta muriendo: 3?
	jp z,anda_como_un_vecino_14		;9927   ; si: adelante, a 0x992F: su columna, mirando al oeste
	call numero_al_azar		;992a   ; con la ROM como dado
	bit 0,a		;992d   ; bit 0 de A?
anda_como_un_vecino_14:
	ld a,(ix+003h)		;992f   ; su columna, mirando al oeste
	jr nz,anda_como_un_vecino_15		;9932   ; no: adelante, a 0x9939: mira el bit 5
	cp 080h		;9934   ; su columna, mirando al oeste: 0x80?
	jp z,elige_calle_mirando_al_oeste		;9936   ; si: para acercarse al tuareg o seguir
anda_como_un_vecino_15:
	bit 5,(ix+008h)		;9939   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,anda_como_un_vecino_20		;993d   ; si: adelante, a 0x9979
	cp 080h		;993f   ; su columna, mirando al oeste: 0x80?
	jr c,anda_como_un_vecino_16		;9941   ; si: adelante, a 0x994B: su columna, mirando al oeste
	bit 0,c		;9943   ; bit 0 de C?
	jr z,anda_como_un_vecino_17		;9945   ; no: adelante, a 0x9956: quita el bit 5
	cp 0e6h		;9947   ; su columna, mirando al oeste: 0xE6?
	jr nc,anda_como_un_vecino_18		;9949   ; no: adelante, a 0x9960: en que cruce esta, a lo alto
anda_como_un_vecino_16:
	add a,003h		;994b   ; su columna, mirando al oeste + 3
	ld (ix+003h),a		;994d   ; guarda su columna, mirando al oeste
	call da_un_paso		;9950   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9953   ; atras, a 0x981F
anda_como_un_vecino_17:
	res 5,(ix+008h)		;9956   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;995a   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;995d   ; atras, a 0x981F
anda_como_un_vecino_18:
	ld a,(ix+004h)		;9960   ; en que cruce esta, a lo alto
	inc a			;9963   ; en que cruce esta, a lo alto + 1
	cp 009h		;9964   ; en que cruce esta, a lo alto: 9?
	jr c,anda_como_un_vecino_19		;9966   ; si: adelante, a 0x9969: en que cruce esta, a lo alto
	xor a			;9968   ; A a cero, y sin acarreo
anda_como_un_vecino_19:
	ld c,a			;9969
	call cabe_en_el_cruce_de_al_lado_1		;996a   ; adelante, a 0x9A65: acarreo si ya los hay
	jr c,anda_como_un_vecino_17		;996d   ; si: atras, a 0x9956: quita el bit 5
	ld (ix+004h),c		;996f   ; guarda en que cruce esta, a lo alto
	ld (ix+003h),002h		;9972   ; su columna, mirando al oeste: 2
	jp mueve_a_la_gente_3		;9976   ; atras, a 0x981F
anda_como_un_vecino_20:
	cp 082h		;9979   ; su columna, mirando al oeste: 0x82?
	jp nc,anda_como_un_vecino_21		;997b   ; no: adelante, a 0x9987: su columna, mirando al oeste
	bit 1,c		;997e   ; bit 1 de C?
	jr z,anda_como_un_vecino_22		;9980   ; no: adelante, a 0x9992: pone el bit 5
	cp 003h		;9982   ; su columna, mirando al oeste: 3?
	jp c,anda_como_un_vecino_23		;9984   ; si: adelante, a 0x999C: en que cruce esta, a lo alto
anda_como_un_vecino_21:
	sub 003h		;9987   ; su columna, mirando al oeste - 3
	ld (ix+003h),a		;9989   ; guarda su columna, mirando al oeste
	call da_un_paso		;998c   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;998f   ; atras, a 0x981F
anda_como_un_vecino_22:
	set 5,(ix+008h)		;9992   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;9996   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9999   ; atras, a 0x981F
anda_como_un_vecino_23:
	ld a,(ix+004h)		;999c   ; en que cruce esta, a lo alto
	sub 001h		;999f   ; en que cruce esta, a lo alto - 1
	jr nc,anda_como_un_vecino_24		;99a1   ; no: adelante, a 0x99A5: en que cruce esta, a lo alto
	ld a,008h		;99a3
anda_como_un_vecino_24:
	ld c,a			;99a5
	call cabe_en_el_cruce_de_al_lado_1		;99a6   ; adelante, a 0x9A65: acarreo si ya los hay
	jp c,anda_como_un_vecino_22		;99a9   ; si: atras, a 0x9992: pone el bit 5
	ld (ix+004h),c		;99ac   ; guarda en que cruce esta, a lo alto
	ld (ix+003h),0e8h		;99af   ; su columna, mirando al oeste: 0xE8
	jp mueve_a_la_gente_3		;99b3   ; atras, a 0x981F
un_confidente:		; Anda, y cobra diez monedas por el consejo
	ld hl,0891bh		;99b6
	ld (088cch),hl		;99b9   ; guarda los pasos de quien se mueve
	jp anda_como_un_vecino		;99bc   ; lo mismo para el confidente
muere_uno_de_la_calle:		; Parpadea y sale otro en otra parte del barrio
	ld a,(ix+000h)		;99bf   ; quien es, y si se esta muriendo
	sub 010h		;99c2   ; quien es, y si se esta muriendo - 0x10
	ld (ix+000h),a		;99c4   ; guarda quien es, y si se esta muriendo
	and 070h		;99c7   ; quien es, y si se esta muriendo: solo los bits de 0x70
	jr z,muere_uno_de_la_calle_6		;99c9   ; si: adelante, a 0x9A00: quien es, y si se esta muriendo
	bit 4,a		;99cb   ; bit 4 de quien es, y si se esta muriendo?
	ret z			;99cd   ; sale de muere_uno_de_la_calle si es cero
	ld a,(ix+000h)		;99ce   ; quien es, y si se esta muriendo
	and 00fh		;99d1   ; quien es, y si se esta muriendo: solo los bits de 0x0F
	cp 001h		;99d3   ; quien es, y si se esta muriendo: 1?
	jr nz,muere_uno_de_la_calle_1		;99d5   ; no: adelante, a 0x99DC
	ld hl,0890dh		;99d7
	jr muere_uno_de_la_calle_5		;99da   ; adelante, a 0x99FA: el paso, y si ya ha hablado
muere_uno_de_la_calle_1:
	cp 002h		;99dc   ; quien es, y si se esta muriendo: 2?
	jr nz,muere_uno_de_la_calle_2		;99de   ; no: adelante, a 0x99E5
	ld hl,08915h		;99e0
	jr muere_uno_de_la_calle_5		;99e3   ; adelante, a 0x99FA: el paso, y si ya ha hablado
muere_uno_de_la_calle_2:
	cp 003h		;99e5   ; quien es, y si se esta muriendo: 3?
	jr nz,muere_uno_de_la_calle_3		;99e7   ; no: adelante, a 0x99EE
	ld hl,08923h		;99e9
	jr muere_uno_de_la_calle_5		;99ec   ; adelante, a 0x99FA: el paso, y si ya ha hablado
muere_uno_de_la_calle_3:
	cp 004h		;99ee   ; quien es, y si se esta muriendo: 4?
	jr nz,muere_uno_de_la_calle_4		;99f0   ; no: adelante, a 0x99F7: el paso, y si ya ha hablado
	ld hl,0892bh		;99f2
	jr muere_uno_de_la_calle_5		;99f5   ; adelante, a 0x99FA: el paso, y si ya ha hablado
muere_uno_de_la_calle_4:
	ld hl,0891bh		;99f7
muere_uno_de_la_calle_5:
	ld a,(ix+009h)		;99fa   ; el paso, y si ya ha hablado
	jp dibujo_del_paso		;99fd   ; A de la tabla HL
muere_uno_de_la_calle_6:
	ld a,(ix+000h)		;9a00   ; quien es, y si se esta muriendo
	cp 004h		;9a03   ; quien es, y si se esta muriendo: 4?
	jp nz,muere_uno_de_la_calle_7		;9a05   ; no: adelante, a 0x9A0E: hasta 499
	ld a,006h		;9a08   ; 6, para quien es, y si se esta muriendo
	ld (ix+000h),a		;9a0a   ; guarda quien es, y si se esta muriendo
	ret			;9a0d   ; fin de muere_uno_de_la_calle
muere_uno_de_la_calle_7:
	push ix		;9a0e   ; guarda IX mientras llama a le_quita_el_dinero y se_queda_su_arma
	cp 001h		;9a10   ; quien es, y si se esta muriendo: 1?
	push af			;9a12   ; guarda A y banderas mientras llama a le_quita_el_dinero
	call z,le_quita_el_dinero		;9a13   ; hasta 499
	pop af			;9a16   ; A y banderas otra vez: hasta 499
	cp 005h		;9a17   ; 5?
	call z,le_quita_el_dinero		;9a19   ; hasta 499
	call se_queda_su_arma		;9a1c   ; si es mejor que la que lleva
	ld b,001h		;9a1f
	call coloca_a_uno		;9a21   ; en un cruce de su barrio con salida y sin tres
	call enfada_a_su_barrio		;9a24   ; A todos los del barrio de quien ha caido
	pop ix		;9a27   ; IX otra vez, como en 0x9A0E
	ret			;9a29   ; fin de muere_uno_de_la_calle
muere_uno_de_dentro:		; Parpadea y ya no vuelve
	ld a,(ix+000h)		;9a2a   ; quien es, y si se esta muriendo
	sub 010h		;9a2d   ; quien es, y si se esta muriendo - 0x10
	ld (ix+000h),a		;9a2f   ; guarda quien es, y si se esta muriendo
	and 070h		;9a32   ; quien es, y si se esta muriendo: solo los bits de 0x70
	jr z,muere_uno_de_dentro_3		;9a34   ; si: adelante, a 0x9A50: quien es, y si se esta muriendo, a cero
	bit 4,a		;9a36   ; bit 4 de quien es, y si se esta muriendo?
	ret nz			;9a38   ; sale de muere_uno_de_dentro si no es cero
	ld a,(ix+000h)		;9a39   ; quien es, y si se esta muriendo
	and 00fh		;9a3c   ; quien es, y si se esta muriendo: solo los bits de 0x0F
	cp 007h		;9a3e   ; quien es, y si se esta muriendo: 7?
	jr nz,muere_uno_de_dentro_1		;9a40   ; no: adelante, a 0x9A47: el paso, y si ya ha hablado
	ld hl,0892bh		;9a42
	jr muere_uno_de_dentro_2		;9a45   ; adelante, a 0x9A4A: el paso, y si ya ha hablado
muere_uno_de_dentro_1:
	ld hl,0891bh		;9a47
muere_uno_de_dentro_2:
	ld a,(ix+009h)		;9a4a   ; el paso, y si ya ha hablado
	jp dibujo_del_paso		;9a4d   ; A de la tabla HL
muere_uno_de_dentro_3:
	ld (ix+000h),000h		;9a50   ; quien es, y si se esta muriendo, a cero
	ret			;9a54   ; fin de muere_uno_de_dentro
cabe_en_el_cruce_de_al_lado:		; Y no sale de su barrio
	ld l,c			;9a55
	ld h,(ix+004h)		;9a56   ; en que cruce esta, a lo alto
	ld a,(ix+008h)		;9a59   ; su barrio, si esta enfadado, hacia donde va y a que lado
	dec a			;9a5c   ; su barrio - 1
	and 003h		;9a5d   ; su barrio: solo los bits de 3
	ld b,a			;9a5f   ; su barrio, a B
	add a,a			;9a60   ; su barrio + su barrio
	add a,b			;9a61   ; su barrio + su barrio + su barrio
	jp cabe_en_el_cruce_de_al_lado_2		;9a62   ; adelante, a 0x9A68: si duerme
cabe_en_el_cruce_de_al_lado_1:
	jp no_mas_de_tres_por_cruce		;9a65   ; acarreo si ya los hay
cabe_en_el_cruce_de_al_lado_2:
	ld b,a			;9a68   ; su barrio + su barrio + su barrio, a B
	ld a,(088bfh)		;9a69   ; si duerme
	cp 001h		;9a6c   ; si duerme: 1?
	jr nz,cabe_en_el_cruce_de_al_lado_3		;9a6e   ; no: adelante, a 0x9A86
	ld a,(088bdh)		;9a70   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 3,a		;9a73   ; bit 3 de si es de noche?
	jr z,cabe_en_el_cruce_de_al_lado_3		;9a75   ; no: adelante, a 0x9A86
	ld a,(088d0h)		;9a77   ; el cruce, a lo ancho
	dec a			;9a7a   ; el cruce, a lo ancho - 1
	cp l			;9a7b   ; el cruce, a lo ancho, contra L
	jr nz,cabe_en_el_cruce_de_al_lado_3		;9a7c   ; no: adelante, a 0x9A86
	ld a,(088d1h)		;9a7e   ; el cruce, a lo alto
	add a,h			;9a81   ; el cruce, a lo alto + en que cruce esta, a lo alto
	cp 009h		;9a82   ; el cruce, a lo alto + en que cruce esta, a lo alto: 9?
	jr z,no_mas_de_tres_por_cruce_5		;9a84   ; si: adelante, a 0x9ADB
cabe_en_el_cruce_de_al_lado_3:
	ld a,b			;9a86   ; su barrio + su barrio + su barrio, a A
	cp 006h		;9a87   ; su barrio + su barrio + su barrio: 6?
	jr c,cabe_en_el_cruce_de_al_lado_4		;9a89   ; si: adelante, a 0x9A97
	cp c			;9a8b   ; su barrio + su barrio + su barrio, contra C
	jr z,no_mas_de_tres_por_cruce		;9a8c   ; si: acarreo si ya los hay
	jr c,no_mas_de_tres_por_cruce		;9a8e   ; si: acarreo si ya los hay
	sub 004h		;9a90   ; su barrio + su barrio + su barrio - 4
	cp c			;9a92   ; su barrio + su barrio + su barrio, contra C
	jr nc,no_mas_de_tres_por_cruce		;9a93   ; no: acarreo si ya los hay
	jr no_mas_de_tres_por_cruce_5		;9a95   ; adelante, a 0x9ADB
cabe_en_el_cruce_de_al_lado_4:
	cp c			;9a97   ; su barrio + su barrio + su barrio, contra C
	jr z,cabe_en_el_cruce_de_al_lado_5		;9a98   ; si: adelante, a 0x9A9C: su barrio
	jr nc,no_mas_de_tres_por_cruce_5		;9a9a   ; no: adelante, a 0x9ADB
cabe_en_el_cruce_de_al_lado_5:
	add a,005h		;9a9c   ; su barrio + su barrio + su barrio + 5
	cp c			;9a9e   ; su barrio + su barrio + su barrio, contra C
	jr c,no_mas_de_tres_por_cruce_5		;9a9f   ; si: adelante, a 0x9ADB
no_mas_de_tres_por_cruce:		; Acarreo si ya los hay
	ld e,(ix+008h)		;9aa1   ; su barrio, si esta enfadado, hacia donde va y a que lado
no_mas_de_tres_por_cruce_1:
	ld b,0b6h		;9aa4   ; 182 vueltas
	push bc			;9aa6   ; guarda BC: el bucle lo gasta
	ld c,000h		;9aa7
	push ix		;9aa9   ; guarda IX: el bucle lo gasta
	ld ix,05303h		;9aab
	ld d,000h		;9aaf
no_mas_de_tres_por_cruce_2:
	ld a,(ix+002h)		;9ab1   ; en que cruce esta, a lo ancho
	cp l			;9ab4   ; en que cruce esta, a lo ancho, contra L
	jr nz,no_mas_de_tres_por_cruce_3		;9ab5   ; no: adelante, a 0x9ACB
	ld a,(ix+004h)		;9ab7   ; en que cruce esta, a lo alto
	cp h			;9aba   ; en que cruce esta, a lo alto, contra H
	jr nz,no_mas_de_tres_por_cruce_3		;9abb   ; no: adelante, a 0x9ACB
	ld a,e			;9abd   ; su barrio, a A
	xor (ix+008h)		;9abe   ; su barrio, si esta enfadado, hacia donde va y a que lado
	bit 6,a		;9ac1   ; bit 6 de su barrio?
	jr nz,no_mas_de_tres_por_cruce_3		;9ac3   ; si: adelante, a 0x9ACB
	inc c			;9ac5
	ld a,003h		;9ac6
	cp c			;9ac8
	jr c,no_mas_de_tres_por_cruce_4		;9ac9   ; si: adelante, a 0x9AD8
no_mas_de_tres_por_cruce_3:
	ld a,e			;9acb   ; su barrio, a A
	ld e,00ah		;9acc
	add ix,de		;9ace   ; IX + DE
	ld e,a			;9ad0   ; su barrio, a E
	djnz no_mas_de_tres_por_cruce_2		;9ad1   ; repite desde 0x9AB1, 182 vueltas: en que cruce esta, a lo ancho
	pop ix		;9ad3   ; IX otra vez, como en 0x9AA9
	pop bc			;9ad5   ; BC otra vez, como en 0x9AA6
	xor a			;9ad6   ; A a cero y Z
	ret			;9ad7   ; sale con A a cero y Z de no_mas_de_tres_por_cruce
no_mas_de_tres_por_cruce_4:
	pop ix		;9ad8   ; saca IX, que se guardo antes de llegar aqui
	pop bc			;9ada   ; saca BC, que se guardo antes de llegar aqui
no_mas_de_tres_por_cruce_5:
	scf			;9adb   ; acarreo: no_mas_de_tres_por_cruce dice que no
	ret			;9adc   ; sale con acarreo de no_mas_de_tres_por_cruce
esta_en_la_pantalla:		; 88E2
	xor a			;9add   ; A a cero, para si esta en la pantalla
	ld (088e2h),a		;9ade   ; guarda si esta en la pantalla
	ld c,(ix+002h)		;9ae1   ; en que cruce esta, a lo ancho
	ld a,(088d0h)		;9ae4   ; el cruce, a lo ancho
	dec a			;9ae7   ; el cruce, a lo ancho - 1
	cp c			;9ae8   ; el cruce, a lo ancho, contra en que cruce esta, a lo ancho
	ret nz			;9ae9   ; sale de esta_en_la_pantalla si no es igual
	ld a,(088d1h)		;9aea   ; el cruce, a lo alto
	add a,(ix+004h)		;9aed   ; en que cruce esta, a lo alto
	cp 009h		;9af0   ; el cruce, a lo alto: 9?
	ret nz			;9af2   ; sale de esta_en_la_pantalla si no es igual (en que cruce esta, a lo alto)
	ld a,(088deh)		;9af3   ; a que lado mira la calle, y hacia donde no puede andar
	srl a		;9af6   ; entre 2: a que lado mira la calle
	xor (ix+008h)		;9af8   ; su barrio, si esta enfadado, hacia donde va y a que lado
	bit 6,a		;9afb   ; bit 6 de a que lado mira la calle?
	ret z			;9afd   ; sale de esta_en_la_pantalla si es cero: su barrio
	ld a,0ffh		;9afe   ; 0xFF, para si esta en la pantalla
	ld (088e2h),a		;9b00   ; guarda si esta en la pantalla
	ret			;9b03   ; fin de esta_en_la_pantalla
da_un_paso:		; Los que persiguen, ademas apuntan
	ld a,(088e2h)		;9b04   ; si esta en la pantalla
	and a			;9b07   ; es cero? (si esta en la pantalla)
	ret z			;9b08   ; sale de da_un_paso si es cero: si esta en la pantalla
	ld a,(ix+000h)		;9b09   ; quien es, y si se esta muriendo
	cp 005h		;9b0c   ; quien es, y si se esta muriendo: 5?
	push af			;9b0e   ; guarda A y banderas mientras llama a confidente_enfadado
	call z,confidente_enfadado		;9b0f   ; se acerca y dispara
	pop af			;9b12   ; A y banderas otra vez: se acerca y dispara
	cp 003h		;9b13   ; 3?
	call z,ladron_enfadado		;9b15   ; se acerca y dispara
da_un_paso_1:
	ld a,(ix+009h)		;9b18   ; el paso, y si ya ha hablado
	inc a			;9b1b   ; el paso, y si ya ha hablado + 1
	and 083h		;9b1c   ; el paso, y si ya ha hablado: solo los bits de 0x83
	ld (ix+009h),a		;9b1e   ; guarda el paso, y si ya ha hablado
da_un_paso_2:
	ld hl,(088cch)		;9b21   ; los pasos de quien se mueve
dibujo_del_paso:		; A de la tabla HL
	and 003h		;9b24   ; el paso, y si ya ha hablado: solo los bits de 3
	ld de,00002h		;9b26   ; 2: para sumarlo
dibujo_del_paso_1:
	and a			;9b29   ; mira si A es cero
	jr z,dibujo_del_paso_2		;9b2a   ; si: adelante, a 0x9B30: su columna, mirando al norte
	add hl,de			;9b2c   ; HL + 2: para sumarlo
	dec a			;9b2d
	jr dibujo_del_paso_1		;9b2e   ; atras, a 0x9B29
dibujo_del_paso_2:
	ld a,(hl)			;9b30   ; lee los pasos de quien se mueve
	inc hl			;9b31   ; HL al byte siguiente de los pasos de quien se mueve
	ld h,(hl)			;9b32
	ld l,a			;9b33
apunta_a_esta_persona:		; Donde esta y mirando adonde va
	ld c,(ix+001h)		;9b34   ; su columna, mirando al norte
	bit 6,(ix+008h)		;9b37   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,apunta_a_esta_persona_1		;9b3b   ; si: adelante, a 0x9B40: su linea
	ld c,(ix+003h)		;9b3d   ; su columna, mirando al oeste
apunta_a_esta_persona_1:
	ld b,(ix+005h)		;9b40   ; su linea
	ld a,(ix+000h)		;9b43   ; quien es, y si se esta muriendo
	cp 002h		;9b46   ; quien es, y si se esta muriendo: 2?
	jp z,apunta_a_esta_persona_2		;9b48   ; si: adelante, a 0x9B55
	ld a,(ix+008h)		;9b4b   ; su barrio, si esta enfadado, hacia donde va y a que lado
	and 020h		;9b4e   ; su barrio: solo los bits de 0x20
	xor 020h		;9b50   ; su barrio, con los bits de 0x20 del reves
	jp apunta_una_figura		;9b52   ; de 24 por 40, a la lista de pintar
apunta_a_esta_persona_2:
	xor a			;9b55   ; A a cero, para los de mas abajo, los ultimos
	ld de,00318h		;9b56
	jp apunta_en_orden_de_altura		;9b59   ; los de mas abajo, los ultimos
casas_como_al_principio:		; Copia quien hay dentro de cada una
	ld de,05247h		;9b5c
	ld hl,050a5h		;9b5f
	ld c,02fh		;9b62
casas_como_al_principio_1:
	ld b,004h		;9b64   ; 4 vueltas
casas_como_al_principio_2:
	ld a,(de)			;9b66   ; lee el byte que toca
	ld (hl),a			;9b67   ; lo guarda donde apunta HL
	inc hl			;9b68   ; HL al byte siguiente, para la proxima
	inc de			;9b69   ; DE al byte siguiente, para la proxima
	djnz casas_como_al_principio_2		;9b6a   ; repite desde 0x9B66, 4 vueltas
	ld a,c			;9b6c
	ld c,005h		;9b6d
	add hl,bc			;9b6f   ; HL + BC
	ld c,a			;9b70
	dec c			;9b71
	jr nz,casas_como_al_principio_1		;9b72   ; no: atras, a 0x9B64: 4 vueltas
	ret			;9b74   ; fin de casas_como_al_principio
reparte_a_la_gente:		; Cada uno en su barrio, al azar
	ld ix,05303h		;9b75
	ld b,06ch		;9b79
coloca_a_uno:		; En un cruce de su barrio con salida y sin tres
	push bc			;9b7b   ; guarda BC mientras llama a numero_al_azar y no_mas_de_tres_por_cruce
	call numero_al_azar		;9b7c   ; con la ROM como dado
	and 078h		;9b7f   ; A: solo los bits de 0x78
	cp 040h		;9b81   ; 0x40?
	jr nc,coloca_a_uno_1		;9b83   ; no: adelante, a 0x9B87: su linea
	add a,040h		;9b85   ; A + 0x40
coloca_a_uno_1:
	cp 068h		;9b87   ; 0x68?
	jr c,coloca_a_uno_2		;9b89   ; si: adelante, a 0x9B8D: su linea
	ld a,060h		;9b8b   ; 0x60, para su linea
coloca_a_uno_2:
	ld (ix+005h),a		;9b8d   ; guarda su linea
coloca_a_uno_3:
	call numero_al_azar		;9b90   ; con la ROM como dado
	and 060h		;9b93   ; A: solo los bits de 0x60
	or (ix+008h)		;9b95   ; su barrio, si esta enfadado, hacia donde va y a que lado
	ld (ix+008h),a		;9b98   ; guarda su barrio, si esta enfadado, hacia donde va y a que lado
	call numero_al_azar		;9b9b   ; con la ROM como dado
	and 003h		;9b9e   ; A: solo los bits de 3
	cp 003h		;9ba0   ; 3?
	jr nz,coloca_a_uno_4		;9ba2   ; no: adelante, a 0x9BA5: su barrio
	dec a			;9ba4
coloca_a_uno_4:
	ld c,a			;9ba5
	ld a,(ix+008h)		;9ba6   ; su barrio, si esta enfadado, hacia donde va y a que lado
	and 003h		;9ba9   ; su barrio: solo los bits de 3
	ld l,a			;9bab   ; su barrio, a L
	add a,a			;9bac   ; su barrio + su barrio
	add a,l			;9bad   ; su barrio + su barrio + su barrio
	add a,c			;9bae   ; su barrio + su barrio + su barrio + C
	ld (ix+002h),a		;9baf   ; guarda en que cruce esta, a lo ancho
	ld l,a			;9bb2
	call numero_al_azar		;9bb3   ; con la ROM como dado
	and 003h		;9bb6   ; A: solo los bits de 3
	cp 003h		;9bb8   ; 3?
	jr nz,coloca_a_uno_5		;9bba   ; no: adelante, a 0x9BBD: su barrio
	dec a			;9bbc
coloca_a_uno_5:
	ld c,a			;9bbd
	ld a,(ix+008h)		;9bbe   ; su barrio, si esta enfadado, hacia donde va y a que lado
	and 00ch		;9bc1   ; su barrio: solo los bits de 0x0C
	srl a		;9bc3   ; su barrio: entre 2
	srl a		;9bc5   ; su barrio: entre 2
	ld h,a			;9bc7   ; su barrio, a H
	add a,a			;9bc8   ; su barrio + su barrio
	add a,h			;9bc9   ; su barrio + su barrio + su barrio
	add a,c			;9bca   ; su barrio + su barrio + su barrio + C
	ld (ix+004h),a		;9bcb   ; guarda en que cruce esta, a lo alto
	ld h,a			;9bce
	call no_mas_de_tres_por_cruce		;9bcf   ; acarreo si ya los hay
	jr c,coloca_a_uno_3		;9bd2   ; si: atras, a 0x9B90: con la ROM como dado
	ld c,(ix+002h)		;9bd4   ; en que cruce esta, a lo ancho
	ld b,(ix+004h)		;9bd7   ; en que cruce esta, a lo alto
	ld l,(ix+008h)		;9bda   ; su barrio, si esta enfadado, hacia donde va y a que lado
	call salidas_del_cruce		;9bdd   ; de una tabla de medios bytes
	ld d,000h		;9be0
	bit 1,c		;9be2   ; bit 1 de C?
	jr nz,coloca_a_uno_6		;9be4   ; si: adelante, a 0x9BEC: mira el bit 6
	bit 0,c		;9be6   ; bit 0 de C?
	jr z,coloca_a_uno_3		;9be8   ; no: atras, a 0x9B90: con la ROM como dado
	ld d,0d8h		;9bea   ; 0xD8, para su columna, mirando al norte
coloca_a_uno_6:
	bit 6,(ix+008h)		;9bec   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,coloca_a_uno_7		;9bf0   ; no: adelante, a 0x9BFB: su columna, mirando al norte:
	ld (ix+003h),080h		;9bf2   ; su columna, mirando al oeste: 0x80
	ld (ix+001h),d		;9bf6   ; guarda su columna, mirando al norte
	jr coloca_a_uno_8		;9bf9   ; adelante, a 0x9C02: quien es, y si se esta muriendo
coloca_a_uno_7:
	ld (ix+001h),080h		;9bfb   ; su columna, mirando al norte: 0x80
	ld (ix+003h),d		;9bff   ; guarda su columna, mirando al oeste
coloca_a_uno_8:
	ld a,(ix+000h)		;9c02   ; quien es, y si se esta muriendo
	and 07fh		;9c05   ; quien es, y si se esta muriendo: solo los bits de 0x7F
	push af			;9c07   ; guarda A y banderas mientras llama a numero_al_azar
	cp 001h		;9c08   ; quien es, y si se esta muriendo: 1?
	jr z,coloca_a_uno_9		;9c0a   ; si: adelante, a 0x9C10: con la ROM como dado
	cp 005h		;9c0c   ; quien es, y si se esta muriendo: 5?
	jr nz,coloca_a_uno_10		;9c0e   ; no: adelante, a 0x9C18
coloca_a_uno_9:
	call numero_al_azar		;9c10   ; con la ROM como dado
	and 077h		;9c13   ; A: solo los bits de 0x77
	ld (ix+007h),a		;9c15   ; guarda su dinero, o lo que aguanta
coloca_a_uno_10:
	pop af			;9c18   ; A y banderas otra vez, como en 0x9C07
	cp 005h		;9c19   ; 5?
	jr z,coloca_a_uno_11		;9c1b   ; si: adelante, a 0x9C21: con la ROM como dado
	cp 003h		;9c1d   ; 3?
	jr nz,coloca_a_uno_12		;9c1f   ; no: adelante, a 0x9C2B
coloca_a_uno_11:
	call numero_al_azar		;9c21   ; con la ROM como dado
	and 003h		;9c24   ; A: solo los bits de 3
	add a,0fdh		;9c26   ; A + 0xFD
	ld (ix+006h),a		;9c28   ; guarda su arma, y lo que le falta para disparar
coloca_a_uno_12:
	ld de,0000ah		;9c2b   ; 10: para sumarlo
	add ix,de		;9c2e   ; IX, 10 mas: a lo que sigue
	pop bc			;9c30   ; BC otra vez, como en 0x9B7B
	dec b			;9c31
	jp nz,coloca_a_uno		;9c32   ; no: en un cruce de su barrio con salida y sin tres
	ret			;9c35   ; fin de coloca_a_uno
elige_calle_mirando_al_norte:		; Para acercarse al tuareg o seguir
	ld iy,09d4bh		;9c36   ; dos tablas
	call rutina_segun_donde_este		;9c3a   ; de una tabla de nueve
	ld c,(ix+002h)		;9c3d   ; en que cruce esta, a lo ancho
	ld b,(ix+004h)		;9c40   ; en que cruce esta, a lo alto
	ld l,(ix+008h)		;9c43   ; su barrio, si esta enfadado, hacia donde va y a que lado
	call salidas_del_cruce		;9c46   ; de una tabla de medios bytes
	ld a,(ix+001h)		;9c49   ; su columna, mirando al norte
	jp anda_como_un_vecino_3		;9c4c   ; atras, a 0x98A8: mira el bit 5
elige_calle_mirando_al_oeste:		; Para acercarse al tuareg o seguir
	ld iy,09d55h		;9c4f
	call rutina_segun_donde_este		;9c53   ; de una tabla de nueve
	ld c,(ix+002h)		;9c56   ; en que cruce esta, a lo ancho
	ld b,(ix+004h)		;9c59   ; en que cruce esta, a lo alto
	ld l,(ix+008h)		;9c5c   ; su barrio, si esta enfadado, hacia donde va y a que lado
	call salidas_del_cruce		;9c5f   ; de una tabla de medios bytes
	ld a,(ix+003h)		;9c62   ; su columna, mirando al oeste
	jp anda_como_un_vecino_15		;9c65   ; atras, a 0x9939: mira el bit 5
rutina_segun_donde_este:		; De una tabla de nueve
	call donde_esta_el_tuareg		;9c68   ; de 0 a 8, segun la fila y la columna
	ld d,000h		;9c6b   ; D a cero: solo cuenta E
	add iy,de		;9c6d   ; IY + DE
	ld e,(iy+000h)		;9c6f   ; la rutina
	ld d,(iy+001h)		;9c72   ; la rutina, byte alto
	push de			;9c75   ; DE pasa a IY
	pop iy		;9c76   ; y ya esta en IY
	jp (iy)		;9c78
rutina_segun_donde_este_1:
	bit 3,c		;9c7a   ; bit 3 de C?
	ret z			;9c7c   ; sale de rutina_segun_donde_este si es cero
	ld e,(ix+008h)		;9c7d   ; su barrio, si esta enfadado, hacia donde va y a que lado
	set 6,e		;9c80   ; pone el bit 6 de su barrio
	call no_mas_de_tres_por_cruce_1		;9c82   ; atras, a 0x9AA4: 182 vueltas
	ret c			;9c85   ; sale de rutina_segun_donde_este si la llamada vuelve con C
	ld (ix+003h),070h		;9c86   ; su columna, mirando al oeste: 0x70
	res 5,(ix+008h)		;9c8a   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
rutina_segun_donde_este_2:
	set 6,(ix+008h)		;9c8e   ; pone el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	pop bc			;9c92   ; saca BC, que se guardo antes de llegar aqui
	call da_un_paso		;9c93   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9c96   ; atras, a 0x981F
rutina_segun_donde_este_3:
	bit 2,c		;9c99   ; bit 2 de C?
	ret z			;9c9b   ; sale de rutina_segun_donde_este si es cero
	ld e,(ix+008h)		;9c9c   ; su barrio, si esta enfadado, hacia donde va y a que lado
	set 6,e		;9c9f   ; pone el bit 6 de su barrio
	call no_mas_de_tres_por_cruce_1		;9ca1   ; atras, a 0x9AA4: 182 vueltas
	ret c			;9ca4   ; sale de rutina_segun_donde_este si la llamada vuelve con C
	ld (ix+003h),088h		;9ca5   ; su columna, mirando al oeste: 0x88
	set 5,(ix+008h)		;9ca9   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr rutina_segun_donde_este_2		;9cad   ; atras, a 0x9C8E: pone el bit 6
rutina_segun_donde_este_4:
	bit 0,c		;9caf   ; bit 0 de C?
	ret z			;9cb1   ; sale de rutina_segun_donde_este si es cero
	call no_mas_de_tres_por_cruce		;9cb2   ; acarreo si ya los hay
	ret c			;9cb5   ; sale de rutina_segun_donde_este si no_mas_de_tres_por_cruce vuelve con C
	ld (ix+001h),088h		;9cb6   ; su columna, mirando al norte: 0x88
	set 5,(ix+008h)		;9cba   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	pop bc			;9cbe   ; saca BC, que se guardo antes de llegar aqui
	call da_un_paso		;9cbf   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9cc2   ; atras, a 0x981F
rutina_segun_donde_este_5:
	bit 1,c		;9cc5   ; bit 1 de C?
	ret z			;9cc7   ; sale de rutina_segun_donde_este si es cero
	call no_mas_de_tres_por_cruce		;9cc8   ; acarreo si ya los hay
	ret c			;9ccb   ; sale de rutina_segun_donde_este si no_mas_de_tres_por_cruce vuelve con C
	ld (ix+001h),078h		;9ccc   ; su columna, mirando al norte: 0x78
	res 5,(ix+008h)		;9cd0   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	pop bc			;9cd4   ; saca BC, que se guardo antes de llegar aqui
	call da_un_paso		;9cd5   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9cd8   ; atras, a 0x981F
rutina_segun_donde_este_6:
	bit 3,c		;9cdb   ; bit 3 de C?
	ret z			;9cdd   ; sale de rutina_segun_donde_este si es cero
	ld e,(ix+008h)		;9cde   ; su barrio, si esta enfadado, hacia donde va y a que lado
	res 6,e		;9ce1   ; quita el bit 6 de su barrio
	call no_mas_de_tres_por_cruce_1		;9ce3   ; atras, a 0x9AA4: 182 vueltas
	ret c			;9ce6   ; sale de rutina_segun_donde_este si la llamada vuelve con C
	ld (ix+001h),088h		;9ce7   ; su columna, mirando al norte: 0x88
	set 5,(ix+008h)		;9ceb   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
rutina_segun_donde_este_7:
	res 6,(ix+008h)		;9cef   ; quita el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	pop bc			;9cf3   ; saca BC, que se guardo antes de llegar aqui
	call da_un_paso		;9cf4   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9cf7   ; atras, a 0x981F
rutina_segun_donde_este_8:
	bit 2,c		;9cfa   ; bit 2 de C?
	ret z			;9cfc   ; sale de rutina_segun_donde_este si es cero
	ld e,(ix+008h)		;9cfd   ; su barrio, si esta enfadado, hacia donde va y a que lado
	res 6,e		;9d00   ; quita el bit 6 de su barrio
	call no_mas_de_tres_por_cruce_1		;9d02   ; atras, a 0x9AA4: 182 vueltas
	ret c			;9d05   ; sale de rutina_segun_donde_este si la llamada vuelve con C
	ld (ix+001h),078h		;9d06   ; su columna, mirando al norte: 0x78
	res 5,(ix+008h)		;9d0a   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr rutina_segun_donde_este_7		;9d0e   ; atras, a 0x9CEF: quita el bit 6
rutina_segun_donde_este_9:
	bit 0,c		;9d10   ; bit 0 de C?
	ret z			;9d12   ; sale de rutina_segun_donde_este si es cero
	call no_mas_de_tres_por_cruce		;9d13   ; acarreo si ya los hay
	ret c			;9d16   ; sale de rutina_segun_donde_este si no_mas_de_tres_por_cruce vuelve con C
	set 5,(ix+008h)		;9d17   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	ld (ix+003h),088h		;9d1b   ; su columna, mirando al oeste: 0x88
	pop bc			;9d1f   ; saca BC, que se guardo antes de llegar aqui
	call da_un_paso		;9d20   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9d23   ; atras, a 0x981F
rutina_segun_donde_este_10:
	bit 1,c		;9d26   ; bit 1 de C?
	ret z			;9d28   ; sale de rutina_segun_donde_este si es cero
	call no_mas_de_tres_por_cruce		;9d29   ; acarreo si ya los hay
	ret c			;9d2c   ; sale de rutina_segun_donde_este si no_mas_de_tres_por_cruce vuelve con C
	ld (ix+003h),078h		;9d2d   ; su columna, mirando al oeste: 0x78
	res 5,(ix+008h)		;9d31   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	pop bc			;9d35   ; saca BC, que se guardo antes de llegar aqui
	call da_un_paso		;9d36   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;9d39   ; atras, a 0x981F
rutina_segun_donde_este_11:
	ld a,(088deh)		;9d3c   ; a que lado mira la calle, y hacia donde no puede andar
	srl a		;9d3f   ; entre 2: a que lado mira la calle
	xor (ix+008h)		;9d41   ; su barrio, si esta enfadado, hacia donde va y a que lado
	bit 6,a		;9d44   ; bit 6 de a que lado mira la calle?
	ret nz			;9d46   ; sale de rutina_segun_donde_este si no es cero: su barrio
	pop bc			;9d47   ; saca BC, que se guardo antes de llegar aqui
	jp mueve_a_la_gente_3		;9d48   ; atras, a 0x981F

; ----------------------------------------------------------------------
; DATOS rutinas_segun_donde_este: Dos tablas: mirando al norte y al oeste
;   0x9d4b..0x9d5f  (20 bytes)
DATA_rutinas_segun_donde_este:
	defb 0afh,09ch,0c5h,09ch,099h,09ch,07ah,09ch,03ch,09dh,0dbh,09ch,0fah,09ch,010h,09dh	; 9d4b  ......z.<.......
	defb 026h,09dh,03ch,09dh	; 9d5b

; ======================================================================
; CODIGO 0x9d5f..0xa83f  (2784 bytes)
; ======================================================================


donde_esta_el_tuareg:		; De 0 a 8, segun la fila y la columna
	ld a,(088d0h)		;9d5f   ; el cruce, a lo ancho
	dec a			;9d62   ; el cruce, a lo ancho - 1
	cp (ix+002h)		;9d63   ; en que cruce esta, a lo ancho
	jr z,donde_esta_el_tuareg_2		;9d66   ; si: adelante, a 0x9D70: el cruce, a lo alto
	jr nc,donde_esta_el_tuareg_1		;9d68   ; no: adelante, a 0x9D6D
	ld e,002h		;9d6a
	ret			;9d6c   ; fin de donde_esta_el_tuareg
donde_esta_el_tuareg_1:
	ld e,000h		;9d6d
	ret			;9d6f   ; fin de donde_esta_el_tuareg
donde_esta_el_tuareg_2:
	ld a,(088d1h)		;9d70   ; el cruce, a lo alto
	add a,(ix+004h)		;9d73   ; en que cruce esta, a lo alto
	cp 009h		;9d76   ; el cruce, a lo alto: 9?
	jr z,donde_esta_el_tuareg_4		;9d78   ; si: adelante, a 0x9D82
	jr c,donde_esta_el_tuareg_3		;9d7a   ; si: adelante, a 0x9D7F
	ld e,006h		;9d7c
	ret			;9d7e   ; fin de donde_esta_el_tuareg
donde_esta_el_tuareg_3:
	ld e,004h		;9d7f
	ret			;9d81   ; fin de donde_esta_el_tuareg
donde_esta_el_tuareg_4:
	ld e,008h		;9d82
	ret			;9d84   ; fin de donde_esta_el_tuareg
prepara_las_salidas:		; Las de cada cruce, en medios bytes
	ld ix,0d44ch		;9d85
	ld hl,05b47h		;9d89   ; las salidas de la ciudad
	ld c,009h		;9d8c
prepara_las_salidas_1:
	ld b,00ch		;9d8e   ; 12 vueltas
	ld de,0000ch		;9d90   ; 12: para sumarlo
prepara_las_salidas_2:
	ld a,(ix+005h)		;9d93   ; las salidas
	rld		;9d96
	ld a,(ix+00bh)		;9d98   ; las salidas del cruce, mirando al oeste
	rld		;9d9b
	inc hl			;9d9d   ; HL al byte siguiente de las salidas de la ciudad
	add ix,de		;9d9e   ; IX, 12 mas: a lo que sigue
	djnz prepara_las_salidas_2		;9da0   ; repite desde 0x9D93, 12 vueltas: las salidas
	ld de,0fee0h		;9da2   ; 288 menos, al sumarlo
	add ix,de		;9da5   ; IX, 288 menos: a lo que sigue
	dec c			;9da7
	jr nz,prepara_las_salidas_1		;9da8   ; no: atras, a 0x9D8E: 12 vueltas
	ret			;9daa   ; fin de prepara_las_salidas
si_se_ve_mira_si_toca:		; -
	ld a,(088e2h)		;9dab   ; si esta en la pantalla
	and a			;9dae   ; es cero? (si esta en la pantalla)
	ret z			;9daf   ; sale de si_se_ve_mira_si_toca si es cero: si esta en la pantalla
toca_al_tuareg:		; Segun quien sea: guardian, ladron, vecino o confidente
	call choca_con_el_tuareg		;9db0   ; Y apunta hacia donde no puede andar
	call cansa_mas		;9db3   ; tocar a alguien quita energia
	ld a,(ix+000h)		;9db6   ; quien es, y si se esta muriendo
	cp 004h		;9db9   ; quien es, y si se esta muriendo: 4?
	jp z,empuja_al_tuareg		;9dbb   ; si: el guardian no deja pasar
	cp 007h		;9dbe   ; quien es, y si se esta muriendo: 7?
	jp z,empuja_dentro_de_la_casa		;9dc0   ; si: tres puntos
	cp 003h		;9dc3   ; quien es, y si se esta muriendo: 3?
	jp z,roba_el_arma		;9dc5   ; si: Y se da la vuelta
	cp 001h		;9dc8   ; quien es, y si se esta muriendo: 1?
	push af			;9dca   ; guarda A y banderas mientras llama a le_quita_el_dinero
	call z,le_quita_el_dinero		;9dcb   ; hasta 499
	pop af			;9dce   ; A y banderas otra vez: A todos los del barrio de quien ha caido
	push af			;9dcf   ; guarda A y banderas mientras llama a enfada_a_su_barrio
	call z,enfada_a_su_barrio		;9dd0   ; A todos los del barrio de quien ha caido
	pop af			;9dd3   ; A y banderas otra vez: cobra y dice hacia donde ir
	cp 005h		;9dd4   ; 5?
	call z,da_un_consejo		;9dd6   ; cobra y dice hacia donde ir
toca_al_tuareg_1:
	ld a,(ix+009h)		;9dd9   ; el paso, y si ya ha hablado
	call da_un_paso_2		;9ddc   ; atras, a 0x9B21: los pasos de quien se mueve
	pop bc			;9ddf   ; saca BC, que se guardo antes de llegar aqui
	ld a,(ix+000h)		;9de0   ; quien es, y si se esta muriendo
	and 00fh		;9de3   ; quien es, y si se esta muriendo: solo los bits de 0x0F
	cp 007h		;9de5   ; quien es, y si se esta muriendo: 7?
	jp nc,mueve_a_los_de_dentro_2		;9de7   ; no: adelante, a 0xA5A0: si es de noche
	jp mueve_a_la_gente_3		;9dea   ; atras, a 0x981F
empuja_al_tuareg:		; El guardian no deja pasar
	ld c,002h		;9ded
	ld a,(088d7h)		;9def   ; la columna del tuareg
	bit 5,(ix+008h)		;9df2   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,empuja_al_tuareg_2		;9df6   ; no: adelante, a 0x9E01: la columna del tuareg
empuja_al_tuareg_1:
	cp 004h		;9df8   ; la columna del tuareg: 4?
	jr c,toca_al_tuareg_1		;9dfa   ; si: atras, a 0x9DD9: el paso, y si ya ha hablado
	sub c			;9dfc   ; la columna del tuareg - C
	ld (088d7h),a		;9dfd   ; guarda la columna del tuareg
	ret			;9e00   ; fin de empuja_al_tuareg
empuja_al_tuareg_2:
	cp 0e8h		;9e01   ; la columna del tuareg: 0xE8?
	jp nc,toca_al_tuareg_1		;9e03   ; no: atras, a 0x9DD9: el paso, y si ya ha hablado
	add a,c			;9e06   ; la columna del tuareg + C
	ld (088d7h),a		;9e07   ; guarda la columna del tuareg
	ret			;9e0a   ; fin de empuja_al_tuareg
roba_el_arma:		; Y se da la vuelta
	xor a			;9e0b   ; A a cero, para el arma
	ld (088e0h),a		;9e0c   ; guarda el arma
	call cambia_de_arma		;9e0f   ; pinta la que sea en el marcador, con sus disparos
	ld hl,0d4fah		;9e12   ; siete dibujos de 24 por 40, con su mascara
	call apunta_a_esta_persona		;9e15   ; donde esta y mirando adonde va
	ld a,020h		;9e18   ; 0x20, para su barrio
	xor (ix+008h)		;9e1a   ; su barrio, si esta enfadado, hacia donde va y a que lado
	ld (ix+008h),a		;9e1d   ; guarda su barrio, si esta enfadado, hacia donde va y a que lado
	pop bc			;9e20   ; saca BC, que se guardo antes de llegar aqui
	jp mueve_a_la_gente_3		;9e21   ; atras, a 0x981F
da_un_consejo:		; Cobra y dice hacia donde ir; en un barrio enfadado, miente
	ld hl,088beh		;9e24   ; diez monedas
	call paga		;9e27   ; lo que diga HL
	ret c			;9e2a   ; sale de da_un_consejo si paga vuelve con C
	ld a,(088bdh)		;9e2b   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 5,a		;9e2e   ; bit 5 de si es de noche?
	ret nz			;9e30   ; sale de da_un_consejo si no es cero: si es de noche
	set 7,(ix+009h)		;9e31   ; pone el bit 7: el paso, y si ya ha hablado
	ld a,007h		;9e35   ; 7, para lo que dura el bocadillo
	ld (088c0h),a		;9e37   ; guarda lo que dura el bocadillo
	bit 6,(ix+008h)		;9e3a   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,da_un_consejo_1		;9e3e   ; no: adelante, a 0x9E45: su columna, mirando al oeste
	ld a,(ix+001h)		;9e40   ; su columna, mirando al norte
	jr da_un_consejo_2		;9e43   ; adelante, a 0x9E48: mira el bit 5
da_un_consejo_1:
	ld a,(ix+003h)		;9e45   ; su columna, mirando al oeste
da_un_consejo_2:
	ld c,008h		;9e48
	bit 5,(ix+008h)		;9e4a   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,da_un_consejo_3		;9e4e   ; no: adelante, a 0x9E52: la columna del bocadillo
	ld c,000h		;9e50
da_un_consejo_3:
	add a,c			;9e52   ; su columna, mirando al oeste + C
	and 0f8h		;9e53   ; A: solo los bits de 0xF8
	ld (088c3h),a		;9e55   ; guarda la columna del bocadillo
	ld a,(ix+005h)		;9e58   ; su linea
	sub 020h		;9e5b   ; su linea - 0x20
	ld (088c4h),a		;9e5d   ; guarda la linea del bocadillo
	bit 4,(ix+008h)		;9e60   ; mira el bit 4: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,da_un_consejo_9		;9e64   ; no: adelante, a 0x9EA4: miente
	ld hl,(088c7h)		;9e66   ; la casa de Zoraida
	ld a,(088d0h)		;9e69   ; el cruce, a lo ancho
	ld c,04fh		;9e6c
	sub (hl)			;9e6e   ; el cruce, a lo ancho - la casa de Zoraida
	jr nc,da_un_consejo_4		;9e6f   ; no: adelante, a 0x9E75: el cruce, a lo alto
	ld c,045h		;9e71
	neg		;9e73   ; el cruce, a lo ancho - la casa de Zoraida, con el signo cambiado
da_un_consejo_4:
	ld b,a			;9e75   ; el cruce, a lo ancho - la casa de Zoraida, a B
	ld a,(088d1h)		;9e76   ; el cruce, a lo alto
	inc hl			;9e79   ; HL al byte siguiente de la casa de Zoraida
	ld e,04eh		;9e7a
	sub (hl)			;9e7c   ; el cruce, a lo alto - la casa de Zoraida
	jr nc,da_un_consejo_5		;9e7d   ; no: adelante, a 0x9E83
	ld e,053h		;9e7f
	neg		;9e81   ; el cruce, a lo alto - la casa de Zoraida, con el signo cambiado
da_un_consejo_5:
	sub b			;9e83   ; el cruce, a lo alto - la casa de Zoraida - el cruce
	jr nc,da_un_consejo_7		;9e84   ; no: adelante, a 0x9E95
	ld a,c			;9e86
	ld hl,067b5h		;9e87
	cp 045h		;9e8a   ; 0x45?
	jr z,da_un_consejo_6		;9e8c   ; si: adelante, a 0x9E91: que dice el bocadillo
	ld hl,06735h		;9e8e
da_un_consejo_6:
	ld (088c1h),hl		;9e91   ; guarda que dice el bocadillo
	ret			;9e94   ; fin de da_un_consejo
da_un_consejo_7:
	ld a,e			;9e95
	ld hl,06635h		;9e96
	cp 04eh		;9e99   ; 0x4E?
	jr z,da_un_consejo_8		;9e9b   ; si: adelante, a 0x9EA0: que dice el bocadillo
	ld hl,066b5h		;9e9d
da_un_consejo_8:
	ld (088c1h),hl		;9ea0   ; guarda que dice el bocadillo
	ret			;9ea3   ; fin de da_un_consejo
da_un_consejo_9:
	call numero_al_azar		;9ea4   ; miente: norte, este, sur u oeste al azar, o se calla
	ld hl,06635h		;9ea7
	cp 040h		;9eaa   ; 0x40?
	jr c,da_un_consejo_8		;9eac   ; si: atras, a 0x9EA0: que dice el bocadillo
	ld hl,067b5h		;9eae
	cp 05ah		;9eb1   ; 0x5A?
	jr c,da_un_consejo_8		;9eb3   ; si: atras, a 0x9EA0: que dice el bocadillo
	ld hl,066b5h		;9eb5
	cp 080h		;9eb8   ; 0x80?
	jp c,da_un_consejo_8		;9eba   ; si: atras, a 0x9EA0: que dice el bocadillo
	ld hl,06735h		;9ebd
	cp 0cdh		;9ec0   ; 0xCD?
	jr c,da_un_consejo_8		;9ec2   ; si: atras, a 0x9EA0: que dice el bocadillo
	xor a			;9ec4   ; A a cero, para la linea del bocadillo
	ld (088c4h),a		;9ec5   ; guarda la linea del bocadillo
	ret			;9ec8   ; fin de da_un_consejo
empuja_dentro_de_la_casa:		; Tres puntos
	bit 5,(ix+008h)		;9ec9   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jp nz,toca_al_tuareg_1		;9ecd   ; no: atras, a 0x9DD9: el paso, y si ya ha hablado
	ld a,(088d7h)		;9ed0   ; la columna del tuareg
	ld c,003h		;9ed3
	jp empuja_al_tuareg_1		;9ed5   ; atras, a 0x9DF8: la columna del tuareg
choca_con_el_tuareg:		; Y apunta hacia donde no puede andar
	ld a,(088d8h)		;9ed8   ; la linea del tuareg
	sub (ix+005h)		;9edb   ; su linea
	jr nc,choca_con_el_tuareg_1		;9ede   ; no: adelante, a 0x9EE6: 8 vueltas
	neg		;9ee0   ; la linea del tuareg, con el signo cambiado
	ld b,004h		;9ee2   ; 4 vueltas
	jr choca_con_el_tuareg_2		;9ee4   ; adelante, a 0x9EE8: la columna del tuareg
choca_con_el_tuareg_1:
	ld b,008h		;9ee6   ; 8 vueltas
choca_con_el_tuareg_2:
	cp 006h		;9ee8   ; la linea del tuareg: 6?
	jr nc,choca_con_el_tuareg_7		;9eea   ; no: adelante, a 0x9F2D
	ld a,(088d7h)		;9eec   ; la columna del tuareg
	ld c,(ix+001h)		;9eef   ; su columna, mirando al norte
	bit 6,(ix+008h)		;9ef2   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,choca_con_el_tuareg_3		;9ef6   ; si: adelante, a 0x9EFB: mira el bit 5
	ld c,(ix+003h)		;9ef8   ; su columna, mirando al oeste
choca_con_el_tuareg_3:
	sub c			;9efb   ; la columna del tuareg - su columna, mirando al oeste
	jr nc,choca_con_el_tuareg_5		;9efc   ; no: adelante, a 0x9F15: mira el bit 5
	neg		;9efe   ; la columna del tuareg - su columna, con el signo cambiado
	ld c,001h		;9f00
	bit 5,(ix+008h)		;9f02   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,choca_con_el_tuareg_6		;9f06   ; no: adelante, a 0x9F21: a que lado mira la calle
choca_con_el_tuareg_4:
	cp 014h		;9f08   ; la columna del tuareg - su columna: 0x14?
	jr nc,choca_con_el_tuareg_7		;9f0a   ; no: adelante, a 0x9F2D
	ld a,(088deh)		;9f0c   ; a que lado mira la calle, y hacia donde no puede andar
	or c			;9f0f   ; a que lado mira la calle, junto con C
	or b			;9f10   ; a que lado mira la calle, junto con 8 vueltas
	ld (088deh),a		;9f11   ; guarda a que lado mira la calle, y hacia donde no puede andar
	ret			;9f14   ; fin de choca_con_el_tuareg
choca_con_el_tuareg_5:
	ld c,002h		;9f15
	bit 5,(ix+008h)		;9f17   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,choca_con_el_tuareg_6		;9f1b   ; si: adelante, a 0x9F21: a que lado mira la calle
	ld c,002h		;9f1d
	jr choca_con_el_tuareg_4		;9f1f   ; atras, a 0x9F08: a que lado mira la calle
choca_con_el_tuareg_6:
	cp 014h		;9f21   ; la columna del tuareg - su columna: 0x14?
	jr nc,choca_con_el_tuareg_7		;9f23   ; no: adelante, a 0x9F2D
	ld a,(088deh)		;9f25   ; a que lado mira la calle, y hacia donde no puede andar
	or b			;9f28   ; a que lado mira la calle, junto con 8 vueltas
	or c			;9f29   ; a que lado mira la calle, junto con C
	ld (088deh),a		;9f2a   ; guarda a que lado mira la calle, y hacia donde no puede andar
choca_con_el_tuareg_7:
	pop hl			;9f2d   ; saca HL, que se guardo antes de llegar aqui
	ret			;9f2e   ; fin de choca_con_el_tuareg
cansa_mas:		; Tocar a alguien quita energia
	ld a,(088afh)		;9f2f   ; el cansancio
	add a,014h		;9f32   ; el cansancio + 0x14
	jr c,cansa_mas_1		;9f34   ; si: adelante, a 0x9F3E
	cp 0fah		;9f36   ; el cansancio: 0xFA?
	jr nc,cansa_mas_2		;9f38   ; no: adelante, a 0x9F43
	ld (088afh),a		;9f3a   ; guarda el cansancio
	ret			;9f3d   ; fin de cansa_mas
cansa_mas_1:
	add a,005h		;9f3e   ; el cansancio + 5
	jp un_punto_menos_de_energia		;9f40   ; Y si no queda, se acaba
cansa_mas_2:
	sub 0fah		;9f43   ; el cansancio - 0xFA
	jp un_punto_menos_de_energia		;9f45   ; Y si no queda, se acaba
le_da_un_disparo:		; Si esta en la pantalla
	ld a,(088e2h)		;9f48   ; si esta en la pantalla
	and a			;9f4b   ; es cero? (si esta en la pantalla)
	ret z			;9f4c   ; sale de le_da_un_disparo si es cero: si esta en la pantalla
mira_los_cinco_disparos:		; El guardian aguanta varios
	ld de,00004h		;9f4d   ; 4: para sumarlo
	ld hl,05b1fh		;9f50   ; los disparos del tuareg
	ld b,005h		;9f53   ; 5 vueltas
mira_los_cinco_disparos_1:
	ld a,(hl)			;9f55   ; lee los disparos del tuareg
	and a			;9f56   ; mira si A es cero
	jr nz,mira_los_cinco_disparos_3		;9f57   ; no: adelante, a 0x9F5D: mira el bit 6
	add hl,de			;9f59   ; los disparos del tuareg + 4: para sumarlo
mira_los_cinco_disparos_2:
	djnz mira_los_cinco_disparos_1		;9f5a   ; repite desde 0x9F55, 5 vueltas
	ret			;9f5c   ; fin de mira_los_cinco_disparos
mira_los_cinco_disparos_3:
	inc hl			;9f5d   ; HL al byte siguiente, para la proxima
	bit 6,(ix+008h)		;9f5e   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,mira_los_cinco_disparos_4		;9f62   ; no: adelante, a 0x9F69: su columna, mirando al oeste
	ld a,(ix+001h)		;9f64   ; su columna, mirando al norte
	jr mira_los_cinco_disparos_5		;9f67   ; adelante, a 0x9F6C
mira_los_cinco_disparos_4:
	ld a,(ix+003h)		;9f69   ; su columna, mirando al oeste
mira_los_cinco_disparos_5:
	sub (hl)			;9f6c   ; su columna, mirando al oeste - los disparos del tuareg
	jr nc,mira_los_cinco_disparos_7		;9f6d   ; no: adelante, a 0x9F9C
	neg		;9f6f   ; su columna, con el signo cambiado
	cp 014h		;9f71   ; su columna: 0x14?
	jr nc,mira_los_cinco_disparos_7		;9f73   ; no: adelante, a 0x9F9C
	inc hl			;9f75   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9f76   ; lee el byte que toca: su linea
	sub (ix+005h)		;9f77   ; su linea
	cp 00fh		;9f7a   ; los disparos del tuareg: 0x0F?
	jr c,mira_los_cinco_disparos_8		;9f7c   ; si: adelante, a 0x9F9D
	cp 01ah		;9f7e   ; los disparos del tuareg: 0x1A?
	jr nc,mira_los_cinco_disparos_8		;9f80   ; no: adelante, a 0x9F9D
	dec hl			;9f82   ; HL, al byte de antes de los disparos del tuareg
	dec hl			;9f83   ; HL, al byte de antes de los disparos del tuareg
	ld (hl),000h		;9f84   ; 0, en los disparos del tuareg
	ld a,(ix+000h)		;9f86   ; quien es, y si se esta muriendo
	cp 004h		;9f89   ; quien es, y si se esta muriendo: 4?
	jr z,mira_los_cinco_disparos_9		;9f8b   ; si: adelante, a 0x9FA1: su dinero, o lo que aguanta, uno menos
	cp 007h		;9f8d   ; quien es, y si se esta muriendo: 7?
	jr z,mira_los_cinco_disparos_10		;9f8f   ; si: adelante, a 0x9FAE: su arma
mira_los_cinco_disparos_6:
	or 070h		;9f91   ; quien es, y si se esta muriendo, con los bits de 0x70 puestos
	ld (ix+000h),a		;9f93   ; guarda quien es, y si se esta muriendo
	ld a,002h		;9f96   ; 2, para el efecto pedido
	ld (08822h),a		;9f98   ; guarda el efecto pedido
	ret			;9f9b   ; fin de mira_los_cinco_disparos
mira_los_cinco_disparos_7:
	inc hl			;9f9c   ; HL al byte siguiente, para la proxima
mira_los_cinco_disparos_8:
	inc hl			;9f9d   ; HL al byte siguiente, para la proxima
	inc hl			;9f9e   ; HL al byte siguiente, para la proxima
	jr mira_los_cinco_disparos_2		;9f9f   ; atras, a 0x9F5A
mira_los_cinco_disparos_9:
	dec (ix+007h)		;9fa1   ; su dinero, o lo que aguanta, uno menos
	ret nz			;9fa4   ; sale de mira_los_cinco_disparos si no es cero: su dinero, o lo que aguanta, uno menos
	ld (ix+007h),00ah		;9fa5   ; su dinero, o lo que aguanta: 0x0A
	ld a,(ix+000h)		;9fa9   ; quien es, y si se esta muriendo
	jr mira_los_cinco_disparos_6		;9fac   ; atras, a 0x9F91: quien es, y si se esta muriendo
mira_los_cinco_disparos_10:
	dec (ix+006h)		;9fae   ; su arma, y lo que le falta para disparar, uno menos
	ret nz			;9fb1   ; sale de mira_los_cinco_disparos si no es cero: su arma
	ld a,(ix+000h)		;9fb2   ; quien es, y si se esta muriendo
	jr mira_los_cinco_disparos_6		;9fb5   ; atras, a 0x9F91: quien es, y si se esta muriendo
disparos_contra_el_tuareg:		; Cada uno quita cuatro de energia
	ld b,005h		;9fb7   ; 5 vueltas
	ld ix,05b33h		;9fb9   ; los disparos enemigos
	ld de,00004h		;9fbd   ; 4: para sumarlo
disparos_contra_el_tuareg_1:
	ld a,(ix+000h)		;9fc0   ; el arma del disparo
	and a			;9fc3   ; es cero? (el arma del disparo)
	jp nz,disparos_contra_el_tuareg_3		;9fc4   ; no: adelante, a 0x9FCC: la columna del tuareg
disparos_contra_el_tuareg_2:
	add ix,de		;9fc7   ; IX, 4 mas: a lo que sigue
	djnz disparos_contra_el_tuareg_1		;9fc9   ; repite desde 0x9FC0, 5 vueltas: el arma del disparo
	ret			;9fcb   ; fin de disparos_contra_el_tuareg
disparos_contra_el_tuareg_3:
	ld a,(088d7h)		;9fcc   ; la columna del tuareg
	sub (ix+001h)		;9fcf   ; su columna
	jr nc,disparos_contra_el_tuareg_2		;9fd2   ; no: atras, a 0x9FC7
	neg		;9fd4   ; la columna del tuareg, con el signo cambiado
	cp 014h		;9fd6   ; la columna del tuareg: 0x14?
	jr nc,disparos_contra_el_tuareg_2		;9fd8   ; no: atras, a 0x9FC7
	ld a,(088d8h)		;9fda   ; la linea del tuareg
	sub (ix+002h)		;9fdd   ; su linea
	jr nc,disparos_contra_el_tuareg_2		;9fe0   ; no: atras, a 0x9FC7
	neg		;9fe2   ; la linea del tuareg, con el signo cambiado
	cp 00fh		;9fe4   ; la linea del tuareg: 0x0F?
	jr c,disparos_contra_el_tuareg_2		;9fe6   ; si: atras, a 0x9FC7
	cp 01ah		;9fe8   ; la linea del tuareg: 0x1A?
	jr nc,disparos_contra_el_tuareg_2		;9fea   ; no: atras, a 0x9FC7
	ld (ix+000h),000h		;9fec   ; el arma del disparo, a cero
	call quita_energia		;9ff0   ; cuatro
	jr disparos_contra_el_tuareg_2		;9ff3   ; atras, a 0x9FC7
quita_energia:		; Cuatro
	ld a,(088b0h)		;9ff5   ; cada golpe quita cuatro
	sub 004h		;9ff8   ; la energia - 4
	jp c,empieza_a_acabarse		;9ffa   ; si: doce cuadros
	and a			;9ffd   ; mira si A es cero
	jp z,empieza_a_acabarse		;9ffe   ; si: doce cuadros
	ld (088b0h),a		;a001   ; guarda la energia
	push bc			;a004   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	ld b,004h		;a005   ; 4 vueltas
	ld hl,(088b1h)		;a007   ; el final de la barra de energia
	di			;a00a   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;a00b   ; HL, la direccion de la VRAM
quita_energia_1:
	xor a			;a00e   ; A a cero, para al acabar una casilla pasa a la de al lado
	out (098h),a		;a00f   ; a la VRAM
	call linea_siguiente_en_la_vram		;a011   ; al acabar una casilla pasa a la de al lado
	djnz quita_energia_1		;a014   ; repite desde 0xA00E, 4 vueltas: a la VRAM
	ei			;a016   ; vuelven las interrupciones, y con ellas la musica
	ld (088b1h),hl		;a017   ; guarda el final de la barra de energia
	pop bc			;a01a   ; BC otra vez, como en 0xA004
	ret			;a01b   ; fin de quita_energia
le_quita_el_dinero:		; Hasta 499
	ld a,(ix+007h)		;a01c   ; su dinero, o lo que aguanta
	and a			;a01f   ; es cero? (su dinero, o lo que aguanta)
	ret z			;a020   ; sale de le_quita_el_dinero si es cero: su dinero, o lo que aguanta
	ld c,a			;a021
	ld a,(088cah)		;a022   ; el dinero, las dos ultimas cifras
	add a,c			;a025   ; el dinero, las dos ultimas cifras + C
	daa			;a026
	ld (088cah),a		;a027   ; guarda el dinero, las dos ultimas cifras
	ld a,(088cbh)		;a02a   ; el dinero, las centenas
	adc a,000h		;a02d   ; el dinero, las centenas + 0, con el acarreo
	daa			;a02f
	cp 005h		;a030   ; el dinero, las centenas: 5?
	jr c,le_quita_el_dinero_1		;a032   ; si: adelante, a 0xA03B: el dinero, las centenas
	ld a,099h		;a034   ; 0x99, para el dinero, las dos ultimas cifras
	ld (088cah),a		;a036   ; guarda el dinero, las dos ultimas cifras
	ld a,004h		;a039   ; 4, para el dinero, las centenas
le_quita_el_dinero_1:
	ld (088cbh),a		;a03b   ; guarda el dinero, las centenas
	ld (ix+007h),000h		;a03e   ; su dinero, o lo que aguanta, a cero
	jp escribe_el_dinero		;a042   ; tres cifras
se_queda_su_arma:		; Si es mejor que la que lleva
	ld a,(088e0h)		;a045   ; el arma
	and a			;a048   ; es cero? (el arma)
	jr z,se_queda_su_arma_3		;a049   ; si: adelante, a 0xA070: su arma, y lo que le falta para disparar
	cp 0d0h		;a04b   ; 0xD0?
	jr z,se_queda_su_arma_2		;a04d   ; si: adelante, a 0xA062: su arma, y lo que le falta para disparar
	cp 0e0h		;a04f   ; 0xE0?
	jr z,se_queda_su_arma_1		;a051   ; si: adelante, a 0xA054: su arma, y lo que le falta para disparar
	ret			;a053   ; fin de se_queda_su_arma
se_queda_su_arma_1:
	ld a,(ix+006h)		;a054   ; su arma, y lo que le falta para disparar
	and 0f0h		;a057   ; su arma, y lo que le falta para disparar: solo los bits de 0xF0
	cp 0f0h		;a059   ; su arma, y lo que le falta para disparar: 0xF0?
	ret nz			;a05b   ; sale de se_queda_su_arma si no es igual
	ld (088e0h),a		;a05c   ; guarda el arma
	jp cambia_de_arma		;a05f   ; pinta la que sea en el marcador, con sus disparos
se_queda_su_arma_2:
	ld a,(ix+006h)		;a062   ; su arma, y lo que le falta para disparar
	and 0f0h		;a065   ; su arma, y lo que le falta para disparar: solo los bits de 0xF0
	cp 0e0h		;a067   ; su arma, y lo que le falta para disparar: 0xE0?
	ret c			;a069   ; sale de se_queda_su_arma si es menor
	ld (088e0h),a		;a06a   ; guarda el arma
	jp cambia_de_arma		;a06d   ; pinta la que sea en el marcador, con sus disparos
se_queda_su_arma_3:
	ld a,(ix+006h)		;a070   ; su arma, y lo que le falta para disparar
	and 0f0h		;a073   ; su arma, y lo que le falta para disparar: solo los bits de 0xF0
	ret z			;a075   ; sale de se_queda_su_arma si es cero: su arma, y lo que le falta para disparar
	ld (088e0h),a		;a076   ; guarda el arma
	jp cambia_de_arma		;a079   ; pinta la que sea en el marcador, con sus disparos
confidente_enfadado:		; Se acerca y dispara
	call a_veces_se_da_la_vuelta		;a07c   ; -
	bit 4,(ix+008h)		;a07f   ; mira el bit 4: su barrio, si esta enfadado, hacia donde va y a que lado
	ret z			;a083   ; sale de confidente_enfadado si es cero: -
	ld a,(ix+006h)		;a084   ; su arma, y lo que le falta para disparar
	and 00fh		;a087   ; su arma, y lo que le falta para disparar: solo los bits de 0x0F
	jr z,confidente_enfadado_1		;a089   ; si: adelante, a 0xA08F: con la ROM como dado
	dec (ix+006h)		;a08b   ; su arma, y lo que le falta para disparar, uno menos
	ret			;a08e   ; fin de confidente_enfadado
confidente_enfadado_1:
	call numero_al_azar		;a08f   ; con la ROM como dado
	and 00fh		;a092   ; A: solo los bits de 0x0F
	or (ix+006h)		;a094   ; su arma, y lo que le falta para disparar
	ld (ix+006h),a		;a097   ; guarda su arma, y lo que le falta para disparar
	call se_pone_a_su_altura		;a09a   ; dos puntos arriba o abajo
dispara_si_mira_al_tuareg:		; -
	ld a,(088d7h)		;a09d   ; la columna del tuareg
	bit 6,(ix+008h)		;a0a0   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,dispara_si_mira_al_tuareg_3		;a0a4   ; no: adelante, a 0xA0BB: su columna, mirando al oeste
	sub (ix+001h)		;a0a6   ; su columna, mirando al norte
	jr c,dispara_si_mira_al_tuareg_2		;a0a9   ; si: adelante, a 0xA0B3: mira el bit 5
dispara_si_mira_al_tuareg_1:
	bit 5,(ix+008h)		;a0ab   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	ret z			;a0af   ; sale de dispara_si_mira_al_tuareg si es cero: mira el bit 5
	jp dispara_a_la_derecha		;a0b0   ; -
dispara_si_mira_al_tuareg_2:
	bit 5,(ix+008h)		;a0b3   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	ret nz			;a0b7   ; sale de dispara_si_mira_al_tuareg si no es cero: mira el bit 5
	jp dispara_a_la_izquierda		;a0b8   ; -
dispara_si_mira_al_tuareg_3:
	sub (ix+003h)		;a0bb   ; su columna, mirando al oeste
	jr nc,dispara_si_mira_al_tuareg_1		;a0be   ; no: atras, a 0xA0AB: mira el bit 5
	jr dispara_si_mira_al_tuareg_2		;a0c0   ; atras, a 0xA0B3: mira el bit 5
ladron_enfadado:		; Se acerca y dispara
	call numero_al_azar		;a0c2   ; con la ROM como dado
	cp 03fh		;a0c5   ; 0x3F?
	call nc,se_pone_a_su_altura		;a0c7   ; dos puntos arriba o abajo
	bit 4,(ix+008h)		;a0ca   ; mira el bit 4: su barrio, si esta enfadado, hacia donde va y a que lado
	ret z			;a0ce   ; sale de ladron_enfadado si es cero: mira el bit 4
	ld a,(ix+006h)		;a0cf   ; su arma, y lo que le falta para disparar
	and 00fh		;a0d2   ; su arma, y lo que le falta para disparar: solo los bits de 0x0F
	jr z,ladron_enfadado_1		;a0d4   ; si: adelante, a 0xA0DA: con la ROM como dado
	dec (ix+006h)		;a0d6   ; su arma, y lo que le falta para disparar, uno menos
	ret			;a0d9   ; fin de ladron_enfadado
ladron_enfadado_1:
	call numero_al_azar		;a0da   ; con la ROM como dado
	and 003h		;a0dd   ; A: solo los bits de 3
	add a,004h		;a0df   ; A + 4
	or (ix+006h)		;a0e1   ; su arma, y lo que le falta para disparar
	ld (ix+006h),a		;a0e4   ; guarda su arma, y lo que le falta para disparar
	jp dispara_si_mira_al_tuareg		;a0e7   ; -
un_guardian:		; Delante de la puerta de su casa
	call esta_en_la_pantalla		;a0ea   ; 88E2
	ld a,(088e2h)		;a0ed   ; si esta en la pantalla
	and a			;a0f0   ; es cero? (si esta en la pantalla)
	jp z,mueve_a_la_gente_3		;a0f1   ; si: atras, a 0x981F
	ld hl,0892bh		;a0f4
	ld (088cch),hl		;a0f7   ; guarda los pasos de quien se mueve
	call le_da_un_disparo		;a0fa   ; si esta en la pantalla
	call si_se_ve_mira_si_toca		;a0fd   ; -
	bit 7,(ix+008h)		;a100   ; mira el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	jp nz,un_guardian_12		;a104   ; no: adelante, a 0xA18B: su linea
	ld a,(088b6h)		;a107   ; la puerta de la casa
	add a,010h		;a10a   ; la puerta de la casa + 0x10
	ld c,a			;a10c   ; la puerta de la casa, a C
	ld a,(088d7h)		;a10d   ; la columna del tuareg
	sub c			;a110   ; la columna del tuareg - la puerta de la casa
	jr nc,un_guardian_1		;a111   ; no: adelante, a 0xA115: dos puntos arriba o abajo
	neg		;a113   ; la columna del tuareg - la puerta de la casa, con el signo cambiado
un_guardian_1:
	cp 058h		;a115   ; la columna del tuareg - la puerta de la casa: 0x58?
	jr nc,un_guardian_2		;a117   ; no: adelante, a 0xA127: la columna del tuareg
	call se_pone_a_su_altura		;a119   ; dos puntos arriba o abajo
	ld a,(ix+005h)		;a11c   ; su linea
	cp 050h		;a11f   ; su linea: 0x50?
	jr c,un_guardian_2		;a121   ; si: adelante, a 0xA127: la columna del tuareg
	ld (ix+005h),04fh		;a123   ; su linea: 0x4F
un_guardian_2:
	ld a,(088d7h)		;a127   ; la columna del tuareg
	bit 6,(ix+008h)		;a12a   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,un_guardian_3		;a12e   ; no: adelante, a 0xA138: su columna, mirando al oeste
	sub (ix+001h)		;a130   ; su columna, mirando al norte
	ld e,(ix+001h)		;a133   ; su columna, mirando al norte
	jr un_guardian_4		;a136   ; adelante, a 0xA13E
un_guardian_3:
	sub (ix+003h)		;a138   ; su columna, mirando al oeste
	ld e,(ix+003h)		;a13b   ; su columna, mirando al oeste
un_guardian_4:
	jr nc,un_guardian_11		;a13e   ; no: adelante, a 0xA17B
	neg		;a140   ; la columna del tuareg, con el signo cambiado
	cp 003h		;a142   ; la columna del tuareg: 3?
	jp c,un_guardian_18		;a144   ; si: adelante, a 0xA1D6: si esta en la pantalla
	ld a,e			;a147   ; su columna, mirando al oeste, a A
	sub 002h		;a148   ; su columna, mirando al oeste - 2
	ld e,a			;a14a   ; su columna, mirando al oeste, a E
	res 5,(ix+008h)		;a14b   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
un_guardian_5:
	ld a,(088b6h)		;a14f   ; la puerta de la casa
	add a,010h		;a152   ; la puerta de la casa + 0x10
	sub e			;a154   ; la puerta de la casa - su columna, mirando al oeste
	jr nc,un_guardian_6		;a155   ; no: adelante, a 0xA159: mira el bit 6
	neg		;a157   ; la puerta de la casa - su columna, con el signo cambiado
un_guardian_6:
	cp 028h		;a159   ; la puerta de la casa - su columna: 0x28?
	jr nc,un_guardian_10		;a15b   ; no: adelante, a 0xA171: pone el bit 7
un_guardian_7:
	bit 6,(ix+008h)		;a15d   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,un_guardian_9		;a161   ; no: adelante, a 0xA16C: su columna, mirando al oeste
	ld (ix+001h),e		;a163   ; guarda su columna, mirando al norte
un_guardian_8:
	call da_un_paso		;a166   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a169   ; atras, a 0x981F
un_guardian_9:
	ld (ix+003h),e		;a16c   ; guarda su columna, mirando al oeste
	jr un_guardian_8		;a16f   ; atras, a 0xA166: los que persiguen, ademas apuntan
un_guardian_10:
	set 7,(ix+008h)		;a171   ; pone el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;a175   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a178   ; atras, a 0x981F
un_guardian_11:
	cp 003h		;a17b   ; la columna del tuareg: 3?
	jp c,un_guardian_18		;a17d   ; si: adelante, a 0xA1D6: si esta en la pantalla
	ld a,e			;a180   ; su columna, mirando al oeste, a A
	add a,002h		;a181   ; su columna, mirando al oeste + 2
	ld e,a			;a183   ; su columna, mirando al oeste, a E
	set 5,(ix+008h)		;a184   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jp un_guardian_5		;a188   ; atras, a 0xA14F: la puerta de la casa
un_guardian_12:
	ld a,(ix+005h)		;a18b   ; su linea
	cp 040h		;a18e   ; su linea: 0x40?
	jr c,un_guardian_13		;a190   ; si: adelante, a 0xA197: mira el bit 6
	sub 002h		;a192   ; su linea - 2
	ld (ix+005h),a		;a194   ; guarda su linea
un_guardian_13:
	bit 6,(ix+008h)		;a197   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,un_guardian_14		;a19b   ; no: adelante, a 0xA1A2: su columna, mirando al oeste
	ld e,(ix+001h)		;a19d   ; su columna, mirando al norte
	jr un_guardian_15		;a1a0   ; adelante, a 0xA1A5: la puerta de la casa
un_guardian_14:
	ld e,(ix+003h)		;a1a2   ; su columna, mirando al oeste
un_guardian_15:
	ld a,(088b6h)		;a1a5   ; la puerta de la casa
	add a,010h		;a1a8   ; la puerta de la casa + 0x10
	sub e			;a1aa   ; la puerta de la casa - su columna, mirando al oeste
	jr nc,un_guardian_16		;a1ab   ; no: adelante, a 0xA1BE
	neg		;a1ad   ; la puerta de la casa - su columna, con el signo cambiado
	cp 004h		;a1af   ; la puerta de la casa - su columna: 4?
	jr c,un_guardian_17		;a1b1   ; si: adelante, a 0xA1CC: quita el bit 7
	ld a,e			;a1b3   ; su columna, mirando al oeste, a A
	sub 002h		;a1b4   ; su columna, mirando al oeste - 2
	ld e,a			;a1b6   ; su columna, mirando al oeste, a E
	res 5,(ix+008h)		;a1b7   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jp un_guardian_7		;a1bb   ; atras, a 0xA15D: mira el bit 6
un_guardian_16:
	cp 004h		;a1be   ; la puerta de la casa - su columna: 4?
	jr c,un_guardian_17		;a1c0   ; si: adelante, a 0xA1CC: quita el bit 7
	ld a,e			;a1c2   ; su columna, mirando al oeste, a A
	add a,002h		;a1c3   ; su columna, mirando al oeste + 2
	ld e,a			;a1c5   ; su columna, mirando al oeste, a E
	set 5,(ix+008h)		;a1c6   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr un_guardian_7		;a1ca   ; atras, a 0xA15D: mira el bit 6
un_guardian_17:
	res 7,(ix+008h)		;a1cc   ; quita el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;a1d0   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a1d3   ; atras, a 0x981F
un_guardian_18:
	ld a,(088e2h)		;a1d6   ; si esta en la pantalla
	and a			;a1d9   ; es cero? (si esta en la pantalla)
	jp z,mueve_a_la_gente_3		;a1da   ; si: atras, a 0x981F
	ld hl,0d8bah		;a1dd
	call apunta_a_esta_persona		;a1e0   ; donde esta y mirando adonde va
	jp mueve_a_la_gente_3		;a1e3   ; atras, a 0x981F
un_ladron:		; Corre a seis puntos por paso
	ld hl,08923h		;a1e6
	ld (088cch),hl		;a1e9   ; guarda los pasos de quien se mueve
	call esta_en_la_pantalla		;a1ec   ; 88E2
	call le_da_un_disparo		;a1ef   ; si esta en la pantalla
	call si_se_ve_mira_si_toca		;a1f2   ; -
	ld c,(ix+002h)		;a1f5   ; en que cruce esta, a lo ancho
	ld b,(ix+004h)		;a1f8   ; en que cruce esta, a lo alto
	ld l,(ix+008h)		;a1fb   ; su barrio, si esta enfadado, hacia donde va y a que lado
	call salidas_del_cruce		;a1fe   ; de una tabla de medios bytes
	bit 6,(ix+008h)		;a201   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	ld a,(ix+000h)		;a205   ; quien es, y si se esta muriendo
	jp nz,un_ladron_12		;a208   ; no: adelante, a 0xA29C: con la ROM como dado
	cp 003h		;a20b   ; quien es, y si se esta muriendo: 3?
	jp z,un_ladron_1		;a20d   ; si: adelante, a 0xA215: su columna, mirando al norte
	call numero_al_azar		;a210   ; con la ROM como dado
	bit 0,a		;a213   ; bit 0 de A?
un_ladron_1:
	ld a,(ix+001h)		;a215   ; su columna, mirando al norte
	jr nz,un_ladron_2		;a218   ; no: adelante, a 0xA21F: mira el bit 5
	cp 080h		;a21a   ; su columna, mirando al norte: 0x80?
	jp z,elige_calle_mirando_al_norte		;a21c   ; si: para acercarse al tuareg o seguir
un_ladron_2:
	bit 5,(ix+008h)		;a21f   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,un_ladron_7		;a223   ; si: adelante, a 0xA25F
	cp 080h		;a225   ; su columna, mirando al norte: 0x80?
	jr c,un_ladron_3		;a227   ; si: adelante, a 0xA231: su columna, mirando al norte
	bit 0,c		;a229   ; bit 0 de C?
	jr z,un_ladron_4		;a22b   ; no: adelante, a 0xA23C: quita el bit 5
	cp 0e2h		;a22d   ; su columna, mirando al norte: 0xE2?
	jr nc,un_ladron_5		;a22f   ; no: adelante, a 0xA246: en que cruce esta, a lo ancho
un_ladron_3:
	add a,006h		;a231   ; su columna, mirando al norte + 6
	ld (ix+001h),a		;a233   ; guarda su columna, mirando al norte
	call da_un_paso		;a236   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a239   ; atras, a 0x981F
un_ladron_4:
	res 5,(ix+008h)		;a23c   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;a240   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a243   ; atras, a 0x981F
un_ladron_5:
	ld a,(ix+002h)		;a246   ; en que cruce esta, a lo ancho
	inc a			;a249   ; en que cruce esta, a lo ancho + 1
	cp 00ch		;a24a   ; en que cruce esta, a lo ancho: 0x0C?
	jr c,un_ladron_6		;a24c   ; si: adelante, a 0xA24F: Y no sale de su barrio
	xor a			;a24e   ; A a cero, para Y no sale de su barrio
un_ladron_6:
	ld c,a			;a24f
	call cabe_en_el_cruce_de_al_lado		;a250   ; Y no sale de su barrio
	jr c,un_ladron_4		;a253   ; si: atras, a 0xA23C: quita el bit 5
	ld (ix+002h),c		;a255   ; guarda en que cruce esta, a lo ancho
	ld (ix+001h),002h		;a258   ; su columna, mirando al norte: 2
	jp mueve_a_la_gente_3		;a25c   ; atras, a 0x981F
un_ladron_7:
	cp 082h		;a25f   ; su columna, mirando al norte: 0x82?
	jp nc,un_ladron_8		;a261   ; no: adelante, a 0xA26D: su columna, mirando al norte
	bit 1,c		;a264   ; bit 1 de C?
	jr z,un_ladron_9		;a266   ; no: adelante, a 0xA278: pone el bit 5
	cp 007h		;a268   ; su columna, mirando al norte: 7?
	jp c,un_ladron_10		;a26a   ; si: adelante, a 0xA282: en que cruce esta, a lo ancho
un_ladron_8:
	sub 006h		;a26d   ; su columna, mirando al norte - 6
	ld (ix+001h),a		;a26f   ; guarda su columna, mirando al norte
	call da_un_paso		;a272   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a275   ; atras, a 0x981F
un_ladron_9:
	set 5,(ix+008h)		;a278   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;a27c   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a27f   ; atras, a 0x981F
un_ladron_10:
	ld a,(ix+002h)		;a282   ; en que cruce esta, a lo ancho
	sub 001h		;a285   ; en que cruce esta, a lo ancho - 1
	jr nc,un_ladron_11		;a287   ; no: adelante, a 0xA28B: Y no sale de su barrio
	ld a,00bh		;a289
un_ladron_11:
	ld c,a			;a28b
	call cabe_en_el_cruce_de_al_lado		;a28c   ; Y no sale de su barrio
	jp c,un_ladron_9		;a28f   ; si: atras, a 0xA278: pone el bit 5
	ld (ix+002h),c		;a292   ; guarda en que cruce esta, a lo ancho
	ld (ix+001h),0e8h		;a295   ; su columna, mirando al norte: 0xE8
	jp mueve_a_la_gente_3		;a299   ; atras, a 0x981F
un_ladron_12:
	cp 003h		;a29c   ; quien es, y si se esta muriendo: 3?
	jp z,un_ladron_13		;a29e   ; si: adelante, a 0xA2A6: su columna, mirando al oeste
	call numero_al_azar		;a2a1   ; con la ROM como dado
	bit 0,a		;a2a4   ; bit 0 de A?
un_ladron_13:
	ld a,(ix+003h)		;a2a6   ; su columna, mirando al oeste
	jr nz,un_ladron_14		;a2a9   ; no: adelante, a 0xA2B0: mira el bit 5
	cp 080h		;a2ab   ; su columna, mirando al oeste: 0x80?
	jp z,elige_calle_mirando_al_oeste		;a2ad   ; si: para acercarse al tuareg o seguir
un_ladron_14:
	bit 5,(ix+008h)		;a2b0   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,un_ladron_19		;a2b4   ; si: adelante, a 0xA2F0
	cp 080h		;a2b6   ; su columna, mirando al oeste: 0x80?
	jr c,un_ladron_15		;a2b8   ; si: adelante, a 0xA2C2: su columna, mirando al oeste
	bit 0,c		;a2ba   ; bit 0 de C?
	jr z,un_ladron_16		;a2bc   ; no: adelante, a 0xA2CD: quita el bit 5
	cp 0e2h		;a2be   ; su columna, mirando al oeste: 0xE2?
	jr nc,un_ladron_17		;a2c0   ; no: adelante, a 0xA2D7: en que cruce esta, a lo alto
un_ladron_15:
	add a,006h		;a2c2   ; su columna, mirando al oeste + 6
	ld (ix+003h),a		;a2c4   ; guarda su columna, mirando al oeste
	call da_un_paso		;a2c7   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a2ca   ; atras, a 0x981F
un_ladron_16:
	res 5,(ix+008h)		;a2cd   ; quita el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;a2d1   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a2d4   ; atras, a 0x981F
un_ladron_17:
	ld a,(ix+004h)		;a2d7   ; en que cruce esta, a lo alto
	inc a			;a2da   ; en que cruce esta, a lo alto + 1
	cp 009h		;a2db   ; en que cruce esta, a lo alto: 9?
	jr c,un_ladron_18		;a2dd   ; si: adelante, a 0xA2E0: en que cruce esta, a lo alto
	xor a			;a2df   ; A a cero, y sin acarreo
un_ladron_18:
	ld c,a			;a2e0
	call cabe_en_el_cruce_de_al_lado_1		;a2e1   ; atras, a 0x9A65: acarreo si ya los hay
	jr c,un_ladron_16		;a2e4   ; si: atras, a 0xA2CD: quita el bit 5
	ld (ix+004h),c		;a2e6   ; guarda en que cruce esta, a lo alto
	ld (ix+003h),002h		;a2e9   ; su columna, mirando al oeste: 2
	jp mueve_a_la_gente_3		;a2ed   ; atras, a 0x981F
un_ladron_19:
	cp 082h		;a2f0   ; su columna, mirando al oeste: 0x82?
	jp nc,un_ladron_20		;a2f2   ; no: adelante, a 0xA2FE: su columna, mirando al oeste
	bit 1,c		;a2f5   ; bit 1 de C?
	jr z,un_ladron_21		;a2f7   ; no: adelante, a 0xA309: pone el bit 5
	cp 007h		;a2f9   ; su columna, mirando al oeste: 7?
	jp c,un_ladron_22		;a2fb   ; si: adelante, a 0xA313: en que cruce esta, a lo alto
un_ladron_20:
	sub 006h		;a2fe   ; su columna, mirando al oeste - 6
	ld (ix+003h),a		;a300   ; guarda su columna, mirando al oeste
	call da_un_paso		;a303   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a306   ; atras, a 0x981F
un_ladron_21:
	set 5,(ix+008h)		;a309   ; pone el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	call da_un_paso		;a30d   ; los que persiguen, ademas apuntan
	jp mueve_a_la_gente_3		;a310   ; atras, a 0x981F
un_ladron_22:
	ld a,(ix+004h)		;a313   ; en que cruce esta, a lo alto
	sub 001h		;a316   ; en que cruce esta, a lo alto - 1
	jr nc,un_ladron_23		;a318   ; no: adelante, a 0xA31C: en que cruce esta, a lo alto
	ld a,008h		;a31a
un_ladron_23:
	ld c,a			;a31c
	call cabe_en_el_cruce_de_al_lado_1		;a31d   ; atras, a 0x9A65: acarreo si ya los hay
	jp c,un_ladron_21		;a320   ; si: atras, a 0xA309: pone el bit 5
	ld (ix+004h),c		;a323   ; guarda en que cruce esta, a lo alto
	ld (ix+003h),0e8h		;a326   ; su columna, mirando al oeste: 0xE8
	jp mueve_a_la_gente_3		;a32a   ; atras, a 0x981F
el_de_la_ventana:		; Tira un tiesto cuando pasas por debajo
	ld hl,08915h		;a32d
	ld (088cch),hl		;a330   ; guarda los pasos de quien se mueve
	call esta_en_la_pantalla		;a333   ; 88E2
	ld a,(088e2h)		;a336   ; si esta en la pantalla
	and a			;a339   ; es cero? (si esta en la pantalla)
	jp z,mueve_a_la_gente_3		;a33a   ; si: atras, a 0x981F
	ld a,(ix+007h)		;a33d   ; su dinero, o lo que aguanta
	and a			;a340   ; es cero? (su dinero, o lo que aguanta)
	jr z,el_de_la_ventana_2		;a341   ; si: adelante, a 0xA350: mira el bit 7
	dec a			;a343
	ld (ix+007h),a		;a344   ; guarda su dinero, o lo que aguanta
el_de_la_ventana_1:
	ld hl,06b05h		;a347
	call pinta_la_ventana_2		;a34a   ; adelante, a 0xA3AB: su columna, mirando al norte
	jp mueve_a_la_gente_3		;a34d   ; atras, a 0x981F
el_de_la_ventana_2:
	bit 7,(ix+008h)		;a350   ; mira el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,el_de_la_ventana_3		;a354   ; no: adelante, a 0xA360: el paso, y si ya ha hablado
	call pasa_por_debajo		;a356   ; A menos de 24 puntos
	jp nc,el_de_la_ventana_1		;a359   ; no: atras, a 0xA347
	set 7,(ix+008h)		;a35c   ; pone el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
el_de_la_ventana_3:
	ld a,(ix+009h)		;a360   ; el paso, y si ya ha hablado
	inc a			;a363   ; el paso, y si ya ha hablado + 1
	cp 002h		;a364   ; el paso, y si ya ha hablado: 2?
	jr nc,el_de_la_ventana_4		;a366   ; no: adelante, a 0xA371: su linea
	ld (ix+009h),a		;a368   ; guarda el paso, y si ya ha hablado
	call pinta_la_ventana		;a36b   ; tres dibujos
	jp mueve_a_la_gente_3		;a36e   ; atras, a 0x981F
el_de_la_ventana_4:
	ld a,(ix+005h)		;a371   ; su linea
	add a,018h		;a374   ; su linea + 0x18
	ld (088e5h),a		;a376   ; guarda la linea del tiesto
	bit 6,(ix+008h)		;a379   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,el_de_la_ventana_5		;a37d   ; si: adelante, a 0xA384: su columna, mirando al norte
	ld a,(ix+003h)		;a37f   ; su columna, mirando al oeste
	jr el_de_la_ventana_6		;a382   ; adelante, a 0xA387: la columna del tiesto
el_de_la_ventana_5:
	ld a,(ix+001h)		;a384   ; su columna, mirando al norte
el_de_la_ventana_6:
	ld (088e4h),a		;a387   ; guarda la columna del tiesto
	res 7,(ix+008h)		;a38a   ; quita el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	ld (ix+007h),01eh		;a38e   ; su dinero, o lo que aguanta: 0x1E
	ld a,002h		;a392
	call pinta_la_ventana		;a394   ; tres dibujos
	ld (ix+009h),000h		;a397   ; el paso, y si ya ha hablado, a cero
	jp mueve_a_la_gente_3		;a39b   ; atras, a 0x981F
pinta_la_ventana:		; Tres dibujos
	ld hl,06a05h		;a39e   ; 0x6A05: a lo que se suma
	ld bc,00080h		;a3a1   ; 128: para sumarlo
pinta_la_ventana_1:
	and a			;a3a4   ; mira si A es cero
	jr z,pinta_la_ventana_2		;a3a5   ; si: adelante, a 0xA3AB: su columna, mirando al norte
	add hl,bc			;a3a7   ; 0x6A05: a lo que se suma + 128: para sumarlo
	dec a			;a3a8
	jr pinta_la_ventana_1		;a3a9   ; atras, a 0xA3A4
pinta_la_ventana_2:
	push hl			;a3ab   ; guarda HL mientras llama a linea_del_bufer
	ld c,(ix+001h)		;a3ac   ; su columna, mirando al norte
	bit 6,(ix+008h)		;a3af   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,pinta_la_ventana_3		;a3b3   ; si: adelante, a 0xA3B8: su linea
	ld c,(ix+003h)		;a3b5   ; su columna, mirando al oeste
pinta_la_ventana_3:
	ld b,(ix+005h)		;a3b8   ; su linea
	call linea_del_bufer		;a3bb   ; HL, los puntos de la casilla B, C
	ex de,hl			;a3be   ; HL pasa a DE: HL, los puntos de la casilla B, C
	pop hl			;a3bf   ; HL otra vez, como en 0xA3AB
	jp copia_32_por_32		;a3c0   ; cuatro bytes por linea
pasa_por_debajo:		; A menos de 24 puntos
	ld a,(088d7h)		;a3c3   ; la columna del tuareg
	bit 6,(ix+008h)		;a3c6   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr z,pasa_por_debajo_1		;a3ca   ; si: adelante, a 0xA3D1: su columna, mirando al norte
	sub (ix+003h)		;a3cc   ; su columna, mirando al oeste
	jr pasa_por_debajo_2		;a3cf   ; adelante, a 0xA3D4
pasa_por_debajo_1:
	sub (ix+001h)		;a3d1   ; su columna, mirando al norte
pasa_por_debajo_2:
	jr nc,pasa_por_debajo_3		;a3d4   ; no: adelante, a 0xA3D8
	neg		;a3d6   ; la columna del tuareg, con el signo cambiado
pasa_por_debajo_3:
	cp 018h		;a3d8   ; la columna del tuareg: 0x18?
	ret			;a3da   ; sale con las banderas de esa comparacion de pasa_por_debajo
cae_el_tiesto:		; Y si da, quita cuatro de energia
	ld a,(088e5h)		;a3db   ; la linea del tiesto
	and a			;a3de   ; es cero? (la linea del tiesto)
	ret z			;a3df   ; sale de cae_el_tiesto si es cero: la linea del tiesto
	ld a,(088e6h)		;a3e0   ; como esta de roto el tiesto
	and a			;a3e3   ; es cero? (como esta de roto el tiesto)
	jr nz,se_rompe_el_tiesto		;a3e4   ; no: cinco cuadros
	ld a,(088d7h)		;a3e6   ; la columna del tuareg
	ld c,a			;a3e9   ; la columna del tuareg, a C
	ld a,(088e4h)		;a3ea   ; la columna del tiesto
	sub c			;a3ed   ; la columna del tiesto - la columna del tuareg
	jr nc,cae_el_tiesto_1		;a3ee   ; no: adelante, a 0xA3F2: la linea del tuareg
	neg		;a3f0   ; la columna del tiesto - la columna del tuareg, con el signo cambiado
cae_el_tiesto_1:
	cp 00ch		;a3f2   ; la columna del tiesto - la columna del tuareg: 0x0C?
	jr nc,se_rompe_el_tiesto_3		;a3f4   ; no: adelante, a 0xA438: la linea del tiesto
	ld a,(088d8h)		;a3f6   ; la linea del tuareg
	ld c,a			;a3f9   ; la linea del tuareg, a C
	ld a,(088e5h)		;a3fa   ; la linea del tiesto
	sub c			;a3fd   ; la linea del tiesto - la linea del tuareg
	jr c,se_rompe_el_tiesto_3		;a3fe   ; si: adelante, a 0xA438: la linea del tiesto
	call quita_energia		;a400   ; cuatro
se_rompe_el_tiesto:		; Cinco cuadros
	ld a,(088e6h)		;a403   ; como esta de roto el tiesto
	inc a			;a406   ; como esta de roto el tiesto + 1
	cp 006h		;a407   ; como esta de roto el tiesto: 6?
	jr nc,se_rompe_el_tiesto_2		;a409   ; no: adelante, a 0xA430: la linea del tiesto
	ld (088e6h),a		;a40b   ; guarda como esta de roto el tiesto
	ld hl,08931h		;a40e   ; 0x8931: a lo que se suma
	ld de,00002h		;a411   ; 2: para sumarlo
se_rompe_el_tiesto_1:
	add hl,de			;a414   ; 0x8931: a lo que se suma + 2: para sumarlo
	dec a			;a415   ; como esta de roto el tiesto - 1
	jr nz,se_rompe_el_tiesto_1		;a416   ; no: atras, a 0xA414
	ld a,(hl)			;a418   ; lee el byte que toca
	inc hl			;a419   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;a41a   ; H, de 0x8931: a lo que se suma
	ld l,a			;a41b   ; 0x8931: a lo que se suma, a L
	ld a,(088e5h)		;a41c   ; la linea del tiesto
	ld b,a			;a41f   ; la linea del tiesto, a B
	ld a,(088e4h)		;a420   ; la columna del tiesto
	ld c,a			;a423   ; la columna del tiesto, a C
	push bc			;a424   ; guarda BC mientras llama a guarda_lo_de_detras_del_tiesto
	push hl			;a425   ; guarda HL mientras llama a guarda_lo_de_detras_del_tiesto
	call guarda_lo_de_detras_del_tiesto		;a426   ; -
	pop hl			;a429   ; HL otra vez, como en 0xA425
	pop bc			;a42a   ; BC otra vez, como en 0xA424
	ld de,00318h		;a42b
	jr se_rompe_el_tiesto_4		;a42e   ; adelante, a 0xA456: las lineas de la figura
se_rompe_el_tiesto_2:
	xor a			;a430   ; A a cero, para la linea del tiesto
	ld (088e5h),a		;a431   ; guarda la linea del tiesto
	ld (088e6h),a		;a434   ; guarda como esta de roto el tiesto
	ret			;a437   ; fin de se_rompe_el_tiesto
se_rompe_el_tiesto_3:
	ld a,(088e5h)		;a438   ; la linea del tiesto
	cp 060h		;a43b   ; la linea del tiesto: 0x60?
	jr nc,se_rompe_el_tiesto		;a43d   ; no: cinco cuadros
	add a,008h		;a43f   ; la linea del tiesto + 8
	ld (088e5h),a		;a441   ; guarda la linea del tiesto
	ld b,a			;a444   ; la linea del tiesto, a B
	ld a,(088e4h)		;a445   ; la columna del tiesto
	ld c,a			;a448   ; la columna del tiesto, a C
	push bc			;a449   ; guarda BC mientras llama a guarda_lo_de_detras_del_tiesto
	call guarda_lo_de_detras_del_tiesto		;a44a   ; -
	pop bc			;a44d   ; BC otra vez, como en 0xA449
	ld a,000h		;a44e   ; 0, para las lineas de la figura
	ld hl,069a5h		;a450
	ld de,00310h		;a453
se_rompe_el_tiesto_4:
	xor a			;a456   ; A a cero, para las lineas de la figura
	ld (09491h),a		;a457   ; guarda las lineas de la figura
	call apunta_en_orden_de_altura		;a45a   ; los de mas abajo, los ultimos
	ld a,014h		;a45d   ; 0x14, para las lineas de la figura
	ld (09491h),a		;a45f   ; guarda las lineas de la figura
	ret			;a462   ; fin de se_rompe_el_tiesto
guarda_lo_de_detras_del_tiesto:		; -
	ld a,(088e5h)		;a463   ; la linea del tiesto
	and a			;a466   ; es cero? (la linea del tiesto)
	ret z			;a467   ; sale de guarda_lo_de_detras_del_tiesto si es cero: la linea del tiesto
	ld b,a			;a468
	ld a,(088e4h)		;a469   ; la columna del tiesto
	ld c,a			;a46c   ; la columna del tiesto, a C
	call linea_del_bufer		;a46d   ; HL, los puntos de la casilla B, C
	ld de,05d75h		;a470   ; lo que tapa el tiesto
	ld c,010h		;a473
guarda_lo_de_detras_del_tiesto_1:
	ld b,003h		;a475   ; 3 vueltas
guarda_lo_de_detras_del_tiesto_2:
	ld a,(hl)			;a477   ; lee el byte que toca
	ld (de),a			;a478   ; lo guarda en lo que tapa el tiesto
	inc hl			;a479   ; HL al byte siguiente, para la proxima
	inc de			;a47a   ; DE al byte siguiente de lo que tapa el tiesto
	djnz guarda_lo_de_detras_del_tiesto_2		;a47b   ; repite desde 0xA477, 3 vueltas
	push de			;a47d   ; guarda DE: hace falta para otra cosa
	ld de,0001dh		;a47e   ; 29: para sumarlo
	add hl,de			;a481   ; HL + 29: para sumarlo
	pop de			;a482   ; DE otra vez, como en 0xA47D
	dec c			;a483
	jr nz,guarda_lo_de_detras_del_tiesto_1		;a484   ; no: atras, a 0xA475: 3 vueltas
	ret			;a486   ; fin de guarda_lo_de_detras_del_tiesto
repone_lo_de_detras_del_tiesto:		; -
	ld a,(088e5h)		;a487   ; la linea del tiesto
	and a			;a48a   ; es cero? (la linea del tiesto)
	ret z			;a48b   ; sale de repone_lo_de_detras_del_tiesto si es cero: la linea del tiesto
	ld b,a			;a48c
	ld a,(088e4h)		;a48d   ; la columna del tiesto
	ld c,a			;a490   ; la columna del tiesto, a C
	call linea_del_bufer		;a491   ; HL, los puntos de la casilla B, C
	ld de,05d75h		;a494   ; lo que tapa el tiesto
	ld c,010h		;a497
repone_lo_de_detras_del_tiesto_1:
	ld b,003h		;a499   ; 3 vueltas
repone_lo_de_detras_del_tiesto_2:
	ld a,(de)			;a49b   ; lee lo que tapa el tiesto
	ld (hl),a			;a49c   ; lo guarda donde apunta HL
	inc de			;a49d   ; DE al byte siguiente de lo que tapa el tiesto
	inc hl			;a49e   ; HL al byte siguiente, para la proxima
	djnz repone_lo_de_detras_del_tiesto_2		;a49f   ; repite desde 0xA49B, 3 vueltas
	push de			;a4a1   ; guarda DE: hace falta para otra cosa
	ld de,0001dh		;a4a2   ; 29: para sumarlo
	add hl,de			;a4a5   ; HL + 29: para sumarlo
	pop de			;a4a6   ; DE otra vez, como en 0xA4A1
	dec c			;a4a7
	jr nz,repone_lo_de_detras_del_tiesto_1		;a4a8   ; no: atras, a 0xA499: 3 vueltas
	ret			;a4aa   ; fin de repone_lo_de_detras_del_tiesto
se_pone_a_su_altura:		; Dos puntos arriba o abajo
	ld a,(088d7h)		;a4ab   ; la columna del tuareg
	bit 6,(ix+008h)		;a4ae   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,se_pone_a_su_altura_1		;a4b2   ; no: adelante, a 0xA4B9: su columna, mirando al oeste
	sub (ix+001h)		;a4b4   ; su columna, mirando al norte
	jr se_pone_a_su_altura_2		;a4b7   ; adelante, a 0xA4BC: mira el bit 5
se_pone_a_su_altura_1:
	sub (ix+003h)		;a4b9   ; su columna, mirando al oeste
se_pone_a_su_altura_2:
	jr c,se_pone_a_su_altura_3		;a4bc   ; si: adelante, a 0xA4C5: mira el bit 5
	bit 5,(ix+008h)		;a4be   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	ret z			;a4c2   ; sale de se_pone_a_su_altura si es cero: mira el bit 5
	jr se_pone_a_su_altura_4		;a4c3   ; adelante, a 0xA4CA: la linea del tuareg
se_pone_a_su_altura_3:
	bit 5,(ix+008h)		;a4c5   ; mira el bit 5: su barrio, si esta enfadado, hacia donde va y a que lado
	ret nz			;a4c9   ; sale de se_pone_a_su_altura si no es cero: mira el bit 5
se_pone_a_su_altura_4:
	ld a,(088d8h)		;a4ca   ; la linea del tuareg
	sub (ix+005h)		;a4cd   ; su linea
	jr nc,se_pone_a_su_altura_5		;a4d0   ; no: adelante, a 0xA4E3: su linea
	neg		;a4d2   ; la linea del tuareg, con el signo cambiado
	cp 002h		;a4d4   ; la linea del tuareg: 2?
	ret c			;a4d6   ; sale de se_pone_a_su_altura si es menor
	ld a,(ix+005h)		;a4d7   ; su linea
	cp 043h		;a4da   ; su linea: 0x43?
	ret c			;a4dc   ; sale de se_pone_a_su_altura si es menor (su linea)
	sub 002h		;a4dd   ; su linea - 2
	ld (ix+005h),a		;a4df   ; guarda su linea
	ret			;a4e2   ; fin de se_pone_a_su_altura
se_pone_a_su_altura_5:
	cp 002h		;a4e3   ; la linea del tuareg: 2?
	ret c			;a4e5   ; sale de se_pone_a_su_altura si es menor
	ld a,(ix+005h)		;a4e6   ; su linea
	cp 068h		;a4e9   ; su linea: 0x68?
	ret nc			;a4eb   ; sale de se_pone_a_su_altura si es mayor o igual (su linea)
	add a,002h		;a4ec   ; su linea + 2
	ld (ix+005h),a		;a4ee   ; guarda su linea
	ret			;a4f1   ; fin de se_pone_a_su_altura
dispara_a_la_izquierda:		; -
	ld c,0f8h		;a4f2
	jr un_disparo_enemigo		;a4f4   ; busca un hueco de los cinco
dispara_a_la_derecha:		; -
	ld c,008h		;a4f6
un_disparo_enemigo:		; Busca un hueco de los cinco
	ld de,00004h		;a4f8   ; 4: para sumarlo
	ld hl,05b33h		;a4fb   ; los disparos enemigos
	ld b,005h		;a4fe   ; 5 vueltas
un_disparo_enemigo_1:
	ld a,(hl)			;a500   ; lee los disparos enemigos
	and a			;a501   ; mira si A es cero
	jr z,un_disparo_enemigo_2		;a502   ; si: adelante, a 0xA508: su arma, y lo que le falta para disparar
	add hl,de			;a504   ; los disparos enemigos + 4: para sumarlo
	djnz un_disparo_enemigo_1		;a505   ; repite desde 0xA500, 5 vueltas
	ret			;a507   ; fin de un_disparo_enemigo
un_disparo_enemigo_2:
	ld a,(ix+006h)		;a508   ; su arma, y lo que le falta para disparar
	and 0f0h		;a50b   ; su arma, y lo que le falta para disparar: solo los bits de 0xF0
	ld (hl),a			;a50d   ; lo guarda donde apunta HL: su arma, y lo que le falta para disparar
	inc hl			;a50e   ; HL al byte siguiente, para la proxima
	bit 6,(ix+008h)		;a50f   ; mira el bit 6: su barrio, si esta enfadado, hacia donde va y a que lado
	jr nz,un_disparo_enemigo_3		;a513   ; no: adelante, a 0xA51A: su columna, mirando al oeste
	ld a,(ix+001h)		;a515   ; su columna, mirando al norte
	jr un_disparo_enemigo_4		;a518   ; adelante, a 0xA51D: su linea
un_disparo_enemigo_3:
	ld a,(ix+003h)		;a51a   ; su columna, mirando al oeste
un_disparo_enemigo_4:
	add a,00ch		;a51d   ; su columna, mirando al oeste + 0x0C
	ld (hl),a			;a51f   ; lo guarda donde apunta HL
	ld a,(ix+005h)		;a520   ; su linea
	inc hl			;a523   ; HL al byte siguiente, que es el que toca
	add a,014h		;a524   ; su linea + 0x14
	ld (hl),a			;a526   ; lo guarda donde apunta HL: su linea
	inc hl			;a527   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;a528   ; guarda C en los disparos enemigos
	ret			;a529   ; fin de un_disparo_enemigo
a_veces_se_da_la_vuelta:		; -
	bit 7,(ix+008h)		;a52a   ; mira el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	ret nz			;a52e   ; sale de a_veces_se_da_la_vuelta si no es cero: mira el bit 7
	ld a,(ix+006h)		;a52f   ; su arma, y lo que le falta para disparar
	and 00fh		;a532   ; su arma, y lo que le falta para disparar: solo los bits de 0x0F
	ret nz			;a534   ; sale de a_veces_se_da_la_vuelta si no es cero: su arma, y lo que le falta para disparar
	call numero_al_azar		;a535   ; con la ROM como dado
	cp 043h		;a538   ; 0x43?
	ret c			;a53a   ; sale de a_veces_se_da_la_vuelta si es menor (con la ROM como dado)
	ld a,(ix+008h)		;a53b   ; su barrio, si esta enfadado, hacia donde va y a que lado
	xor 020h		;a53e   ; su barrio, con los bits de 0x20 del reves
	ld (ix+008h),a		;a540   ; guarda su barrio, si esta enfadado, hacia donde va y a que lado
	set 7,(ix+008h)		;a543   ; pone el bit 7: su barrio, si esta enfadado, hacia donde va y a que lado
	ret			;a547   ; fin de a_veces_se_da_la_vuelta
divide_entre_tres:		; B, y el resto en A
	ld b,000h		;a548   ; 0 vueltas
divide_entre_tres_1:
	sub 003h		;a54a   ; A - 3
	jr c,divide_entre_tres_2		;a54c   ; si: adelante, a 0xA551
	inc b			;a54e   ; 0 vueltas + 1
	jr divide_entre_tres_1		;a54f   ; atras, a 0xA54A
divide_entre_tres_2:
	add a,003h		;a551   ; A + 3
	ret			;a553   ; fin de divide_entre_tres
enfada_al_barrio_de_zoraida:		; Desde el principio
	ld hl,(088c7h)		;a554   ; el barrio donde esta Zoraida
	ld a,(hl)			;a557   ; lee la casa de Zoraida
	dec a			;a558   ; la casa de Zoraida - 1
	call divide_entre_tres		;a559   ; B, y el resto en A
	ld c,b			;a55c
	inc hl			;a55d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;a55e   ; lee el byte que toca
	sub 009h		;a55f   ; A - 9
	neg		;a561   ; A, con el signo cambiado
	call divide_entre_tres		;a563   ; B, y el resto en A
	sla b		;a566   ; B: x 2
	sla b		;a568   ; B: x 2
	ld a,b			;a56a   ; BC es cero? (B, y el resto en A)
	or c			;a56b   ; cero si los dos bytes de BC lo son
	ld c,a			;a56c
	jr enfada_a_su_barrio_1		;a56d   ; adelante, a 0xA575: 153 vueltas
enfada_a_su_barrio:		; A todos los del barrio de quien ha caido
	ld a,(ix+008h)		;a56f   ; su barrio, si esta enfadado, hacia donde va y a que lado
	and 00fh		;a572   ; su barrio: solo los bits de 0x0F
	ld c,a			;a574   ; su barrio, a C
enfada_a_su_barrio_1:
	ld b,099h		;a575   ; 153 vueltas
	push ix		;a577   ; guarda IX: el bucle lo gasta
	ld ix,05303h		;a579
	ld de,0000ah		;a57d   ; 10: para sumarlo
enfada_a_su_barrio_2:
	ld a,(ix+008h)		;a580   ; su barrio, si esta enfadado, hacia donde va y a que lado
	and 00fh		;a583   ; su barrio: solo los bits de 0x0F
	cp c			;a585   ; su barrio, contra su barrio
	jr nz,enfada_a_su_barrio_3		;a586   ; no: adelante, a 0xA58C
	set 4,(ix+008h)		;a588   ; pone el bit 4: su barrio, si esta enfadado, hacia donde va y a que lado
enfada_a_su_barrio_3:
	add ix,de		;a58c   ; IX, 10 mas: a lo que sigue
	djnz enfada_a_su_barrio_2		;a58e   ; repite desde 0xA580, 153 vueltas: su barrio
	pop ix		;a590   ; IX otra vez, como en 0xA577
	ret			;a592   ; fin de enfada_a_su_barrio
mueve_a_los_de_dentro:		; Los cuatro; si no queda ninguno y es la casa, el final
	ld ix,0de5ah		;a593   ; los de dentro
	ld b,004h		;a597   ; 4 vueltas
mueve_a_los_de_dentro_1:
	push bc			;a599   ; guarda BC: hace falta para otra cosa (quien es, y si se esta muriendo)
	ld a,(ix+000h)		;a59a   ; quien es, y si se esta muriendo
	and a			;a59d   ; es cero? (quien es, y si se esta muriendo)
	jr nz,mueve_a_los_de_dentro_4		;a59e   ; no: adelante, a 0xA5BF: parpadea y ya no vuelve
mueve_a_los_de_dentro_2:
	pop bc			;a5a0   ; BC otra vez: si es de noche
	ld de,0000ah		;a5a1   ; 10: para sumarlo
	add ix,de		;a5a4   ; IX, 10 mas: a lo que sigue
	djnz mueve_a_los_de_dentro_1		;a5a6   ; repite desde 0xA599, 4 vueltas: quien es, y si se esta muriendo
	ld a,(088bdh)		;a5a8   ; si es de noche, si estas dentro, si es la casa de Zoraida y que precios se ven
	bit 5,a		;a5ab   ; bit 5 de si es de noche?
	ret z			;a5ad   ; sale de mueve_a_los_de_dentro si es cero: si es de noche
	ld de,0000ah		;a5ae   ; 10: para sumarlo
	ld hl,0de5ah		;a5b1   ; los de dentro
	ld b,004h		;a5b4   ; 4 vueltas
	xor a			;a5b6   ; A a cero, para las dos lineas y la pantalla de Zoraida
mueve_a_los_de_dentro_3:
	cp (hl)			;a5b7   ; A, contra los de dentro
	ret nz			;a5b8   ; sale de mueve_a_los_de_dentro si no es igual
	add hl,de			;a5b9   ; los de dentro + 10: para sumarlo
	djnz mueve_a_los_de_dentro_3		;a5ba   ; repite desde 0xA5B7, 4 vueltas
	jp final		;a5bc   ; las dos lineas y la pantalla de Zoraida
mueve_a_los_de_dentro_4:
	cp 007h		;a5bf   ; 7?
	jp z,uno_de_dentro_sin_arma		;a5c1   ; si: va y viene
	cp 008h		;a5c4   ; 8?
	jp z,uno_de_dentro_con_arma		;a5c6   ; si: va y viene, y dispara
	call muere_uno_de_dentro		;a5c9   ; parpadea y ya no vuelve
	jp mueve_a_los_de_dentro_2		;a5cc   ; atras, a 0xA5A0: si es de noche
uno_de_dentro_sin_arma:		; Va y viene
	ld hl,0892bh		;a5cf
	ld (088cch),hl		;a5d2   ; guarda los pasos de quien se mueve
	call mira_los_cinco_disparos		;a5d5   ; el guardian aguanta varios
	call toca_al_tuareg		;a5d8   ; segun quien sea
	ld a,(ix+004h)		;a5db   ; lo que esta quieto
	and a			;a5de   ; es cero? (lo que esta quieto)
	jr z,uno_de_dentro_sin_arma_1		;a5df   ; si: adelante, a 0xA5F9: lo que anda
	ld a,(ix+009h)		;a5e1   ; el paso
	call da_un_paso_2		;a5e4   ; atras, a 0x9B21: los pasos de quien se mueve
	dec (ix+004h)		;a5e7   ; lo que esta quieto, uno menos
	jp nz,mueve_a_los_de_dentro_2		;a5ea   ; no: atras, a 0xA5A0: si es de noche
	call numero_al_azar		;a5ed   ; con la ROM como dado
	and 00fh		;a5f0   ; A: solo los bits de 0x0F
	add a,040h		;a5f2   ; A + 0x40
	ld (ix+007h),a		;a5f4   ; guarda lo que anda
	jr mueve_a_los_de_dentro_2		;a5f7   ; atras, a 0xA5A0: si es de noche
uno_de_dentro_sin_arma_1:
	ld a,(ix+007h)		;a5f9   ; lo que anda
	and a			;a5fc   ; es cero? (lo que anda)
	jr nz,uno_de_dentro_sin_arma_4		;a5fd   ; no: adelante, a 0xA61B: lo que anda, uno menos
	ld a,(088d7h)		;a5ff   ; la columna del tuareg
	sub (ix+001h)		;a602   ; su columna
	jr nc,uno_de_dentro_sin_arma_2		;a605   ; no: adelante, a 0xA60D: pone el bit 5: hacia donde va
	res 5,(ix+008h)		;a607   ; quita el bit 5: hacia donde va
	jr uno_de_dentro_sin_arma_3		;a60b   ; adelante, a 0xA611: con la ROM como dado
uno_de_dentro_sin_arma_2:
	set 5,(ix+008h)		;a60d   ; pone el bit 5: hacia donde va
uno_de_dentro_sin_arma_3:
	call numero_al_azar		;a611   ; con la ROM como dado
	and 01fh		;a614   ; A: solo los bits de 0x1F
	ld (ix+004h),a		;a616   ; guarda lo que esta quieto
	jr uno_de_dentro_sin_arma_7		;a619   ; adelante, a 0xA654
uno_de_dentro_sin_arma_4:
	dec (ix+007h)		;a61b   ; lo que anda, uno menos
	bit 5,(ix+008h)		;a61e   ; mira el bit 5: hacia donde va
	jr nz,uno_de_dentro_sin_arma_5		;a622   ; no: adelante, a 0xA638: su columna
	ld a,(ix+001h)		;a624   ; su columna
	sub 003h		;a627   ; su columna - 3
	cp 020h		;a629   ; su columna: 0x20?
	jr c,uno_de_dentro_sin_arma_6		;a62b   ; si: adelante, a 0xA64C: hacia donde va
	ld (ix+001h),a		;a62d   ; guarda su columna
	ld (ix+003h),a		;a630   ; guarda su columna, otra vez
	call se_pone_a_su_altura		;a633   ; dos puntos arriba o abajo
	jr uno_de_dentro_sin_arma_7		;a636   ; adelante, a 0xA654
uno_de_dentro_sin_arma_5:
	ld a,(ix+001h)		;a638   ; su columna
	add a,003h		;a63b   ; su columna + 3
	cp 0e0h		;a63d   ; su columna: 0xE0?
	jr nc,uno_de_dentro_sin_arma_6		;a63f   ; no: adelante, a 0xA64C: hacia donde va
	ld (ix+001h),a		;a641   ; guarda su columna
	ld (ix+003h),a		;a644   ; guarda su columna, otra vez
	call se_pone_a_su_altura		;a647   ; dos puntos arriba o abajo
	jr uno_de_dentro_sin_arma_7		;a64a   ; adelante, a 0xA654
uno_de_dentro_sin_arma_6:
	ld a,020h		;a64c   ; 0x20, para hacia donde va
	xor (ix+008h)		;a64e   ; hacia donde va
	ld (ix+008h),a		;a651   ; guarda hacia donde va
uno_de_dentro_sin_arma_7:
	call da_un_paso_1		;a654   ; atras, a 0x9B18: el paso, y si ya ha hablado
	jp mueve_a_los_de_dentro_2		;a657   ; atras, a 0xA5A0: si es de noche
uno_de_dentro_con_arma:		; Va y viene, y dispara
	ld hl,0891bh		;a65a
	ld (088cch),hl		;a65d   ; guarda los pasos de quien se mueve
	call mira_los_cinco_disparos		;a660   ; el guardian aguanta varios
	call toca_al_tuareg		;a663   ; segun quien sea
	ld a,(ix+004h)		;a666   ; lo que esta quieto
	and a			;a669   ; es cero? (lo que esta quieto)
	jr z,uno_de_dentro_con_arma_1		;a66a   ; si: adelante, a 0xA683: lo que anda
	ld a,(ix+009h)		;a66c   ; el paso
	call da_un_paso_2		;a66f   ; atras, a 0x9B21: los pasos de quien se mueve
	dec (ix+004h)		;a672   ; lo que esta quieto, uno menos
	jr nz,uno_de_dentro_con_arma_8		;a675   ; no: adelante, a 0xA6E1: lo que le falta para disparar
	call numero_al_azar		;a677   ; con la ROM como dado
	and 00fh		;a67a   ; A: solo los bits de 0x0F
	add a,040h		;a67c   ; A + 0x40
	ld (ix+007h),a		;a67e   ; guarda lo que anda
	jr uno_de_dentro_con_arma_8		;a681   ; adelante, a 0xA6E1: lo que le falta para disparar
uno_de_dentro_con_arma_1:
	ld a,(ix+007h)		;a683   ; lo que anda
	and a			;a686   ; es cero? (lo que anda)
	jr nz,uno_de_dentro_con_arma_4		;a687   ; no: adelante, a 0xA6A5: lo que anda, uno menos
	ld a,(088d7h)		;a689   ; la columna del tuareg
	sub (ix+001h)		;a68c   ; su columna
	jr nc,uno_de_dentro_con_arma_2		;a68f   ; no: adelante, a 0xA697: pone el bit 5: hacia donde va
	res 5,(ix+008h)		;a691   ; quita el bit 5: hacia donde va
	jr uno_de_dentro_con_arma_3		;a695   ; adelante, a 0xA69B: con la ROM como dado
uno_de_dentro_con_arma_2:
	set 5,(ix+008h)		;a697   ; pone el bit 5: hacia donde va
uno_de_dentro_con_arma_3:
	call numero_al_azar		;a69b   ; con la ROM como dado
	and 01fh		;a69e   ; A: solo los bits de 0x1F
	ld (ix+004h),a		;a6a0   ; guarda lo que esta quieto
	jr uno_de_dentro_con_arma_7		;a6a3   ; adelante, a 0xA6DE: lo que le falta para disparar
uno_de_dentro_con_arma_4:
	dec (ix+007h)		;a6a5   ; lo que anda, uno menos
	bit 5,(ix+008h)		;a6a8   ; mira el bit 5: hacia donde va
	jr nz,uno_de_dentro_con_arma_5		;a6ac   ; no: adelante, a 0xA6C2: su columna
	ld a,(ix+001h)		;a6ae   ; su columna
	sub 003h		;a6b1   ; su columna - 3
	cp 020h		;a6b3   ; su columna: 0x20?
	jr c,uno_de_dentro_con_arma_6		;a6b5   ; si: adelante, a 0xA6D6: hacia donde va
	ld (ix+001h),a		;a6b7   ; guarda su columna
	ld (ix+003h),a		;a6ba   ; guarda su columna, otra vez
	call se_pone_a_su_altura		;a6bd   ; dos puntos arriba o abajo
	jr uno_de_dentro_con_arma_7		;a6c0   ; adelante, a 0xA6DE: lo que le falta para disparar
uno_de_dentro_con_arma_5:
	ld a,(ix+001h)		;a6c2   ; su columna
	add a,003h		;a6c5   ; su columna + 3
	cp 0e0h		;a6c7   ; su columna: 0xE0?
	jr nc,uno_de_dentro_con_arma_6		;a6c9   ; no: adelante, a 0xA6D6: hacia donde va
	ld (ix+001h),a		;a6cb   ; guarda su columna
	ld (ix+003h),a		;a6ce   ; guarda su columna, otra vez
	call se_pone_a_su_altura		;a6d1   ; dos puntos arriba o abajo
	jr uno_de_dentro_con_arma_7		;a6d4   ; adelante, a 0xA6DE: lo que le falta para disparar
uno_de_dentro_con_arma_6:
	ld a,020h		;a6d6   ; 0x20, para hacia donde va
	xor (ix+008h)		;a6d8   ; hacia donde va
	ld (ix+008h),a		;a6db   ; guarda hacia donde va
uno_de_dentro_con_arma_7:
	call da_un_paso_1		;a6de   ; atras, a 0x9B18: el paso, y si ya ha hablado
uno_de_dentro_con_arma_8:
	ld a,(ix+002h)		;a6e1   ; lo que le falta para disparar
	and a			;a6e4   ; es cero? (lo que le falta para disparar)
	jr z,uno_de_dentro_con_arma_9		;a6e5   ; si: adelante, a 0xA6ED: con la ROM como dado
	dec (ix+002h)		;a6e7   ; lo que le falta para disparar, uno menos
	jp mueve_a_los_de_dentro_2		;a6ea   ; atras, a 0xA5A0: si es de noche
uno_de_dentro_con_arma_9:
	call numero_al_azar		;a6ed   ; con la ROM como dado
	and 007h		;a6f0   ; A: solo los bits de 7
	add a,004h		;a6f2   ; A + 4
	ld (ix+002h),a		;a6f4   ; guarda lo que le falta para disparar
	call dispara_si_mira_al_tuareg		;a6f7   ; -
	jp mueve_a_los_de_dentro_2		;a6fa   ; atras, a 0xA5A0: si es de noche
cambia_de_arma:		; Pinta la que sea en el marcador, con sus disparos
	push af			;a6fd   ; guarda A y banderas mientras llama a rellena_un_rectangulo
	ld hl,01628h		;a6fe
	ld bc,01003h		;a701
	ld e,000h		;a704
	call rellena_un_rectangulo		;a706   ; B columnas y C lineas con el valor E
	pop af			;a709   ; A y banderas otra vez, como en 0xA6FD
	and a			;a70a   ; mira si A es cero
	jr z,cambia_de_arma_5		;a70b   ; si: adelante, a 0xA739: los disparos que quedan
	cp 0d0h		;a70d   ; 0xD0?
	jr nz,cambia_de_arma_3		;a70f   ; no: adelante, a 0xA724
	ld de,06905h		;a711
	ld a,001h		;a714   ; 1, para los disparos que quedan
cambia_de_arma_1:
	ld bc,00210h		;a716
cambia_de_arma_2:
	ld hl,01628h		;a719
	ld (088e1h),a		;a71c   ; guarda los disparos que quedan
	call pinta_por_lineas		;a71f   ; B casillas de ancho y C lineas de DE, en HL de la VRAM
	jr escribe_los_disparos_que_quedan		;a722   ; -
cambia_de_arma_3:
	cp 0e0h		;a724   ; 0xE0?
	jr nz,cambia_de_arma_4		;a726   ; no: adelante, a 0xA72F
	ld de,068c5h		;a728
	ld a,010h		;a72b
	jr cambia_de_arma_1		;a72d   ; atras, a 0xA716: los disparos que quedan
cambia_de_arma_4:
	ld de,06945h		;a72f
	ld a,040h		;a732
	ld bc,00310h		;a734
	jr cambia_de_arma_2		;a737   ; atras, a 0xA719: los disparos que quedan
cambia_de_arma_5:
	ld (088e1h),a		;a739   ; guarda los disparos que quedan
escribe_los_disparos_que_quedan:		; -
	ld a,(088e1h)		;a73c   ; los disparos que quedan
	ld hl,01768h		;a73f
	ex af,af'			;a742   ; guarda A en el otro juego
	ld a,0f1h		;a743
	ex af,af'			;a745   ; recupera el A guardado
	ld c,a			;a746   ; los disparos que quedan, a C
	srl a		;a747   ; los disparos que quedan: entre 2
	srl a		;a749   ; los disparos que quedan: entre 2
	srl a		;a74b   ; los disparos que quedan: entre 2
	srl a		;a74d   ; los disparos que quedan: entre 2
	or 030h		;a74f   ; los disparos que quedan, con los bits de 0x30 puestos
	call pinta_una_letra		;a751   ; ocho lineas y su color
	ld hl,01770h		;a754
	jp escribe_dos_cifras_1		;a757   ; atras, a 0x85DA
sin_disparos_ni_tiesto:		; Todo a cero
	ld hl,05b1fh		;a75a   ; los disparos del tuareg
	ld de,05b20h		;a75d
	ld (hl),000h		;a760   ; 0, en los disparos del tuareg
	ld bc,00027h		;a762   ; 39 bytes
	ldir		;a765   ; copia los disparos del tuareg
	xor a			;a767   ; A a cero, para la linea del tiesto
	ld (088e5h),a		;a768   ; guarda la linea del tiesto
	ld (088e6h),a		;a76b   ; guarda como esta de roto el tiesto
	ld (088c4h),a		;a76e   ; guarda la linea del bocadillo
	ret			;a771   ; fin de sin_disparos_ni_tiesto
prepara_a_la_gente:		; Y un guardian en cada casa menos en dos
	ld hl,05304h		;a772
	ld c,06ch		;a775
	ld de,00003h		;a777
prepara_a_la_gente_1:
	ld b,007h		;a77a   ; 7 vueltas
prepara_a_la_gente_2:
	ld (hl),0ffh		;a77c
	inc hl			;a77e   ; HL al byte siguiente, que es el que toca
	djnz prepara_a_la_gente_2		;a77f   ; repite desde 0xA77C, 7 vueltas
	ld a,(hl)			;a781   ; lee el byte que toca
	and 00fh		;a782   ; A: solo los bits de 0x0F
	ld (hl),a			;a784   ; lo guarda donde apunta HL
	add hl,de			;a785   ; HL + DE
	dec c			;a786
	jr nz,prepara_a_la_gente_1		;a787   ; no: atras, a 0xA77A: 7 vueltas
	ld ix,0573bh		;a789
	ld hl,050a0h		;a78d
	ld c,02dh		;a790
	ld d,000h		;a792
prepara_a_la_gente_3:
	ld (ix+000h),004h		;a794   ; quien es, y si se esta muriendo: 4
	ld (ix+005h),040h		;a798   ; su linea: 0x40
	ld a,(hl)			;a79c   ; lee el byte que toca
	dec a			;a79d
	ld (ix+002h),a		;a79e   ; guarda en que cruce esta, a lo ancho
	call divide_entre_tres		;a7a1   ; B, y el resto en A
	ld (ix+008h),b		;a7a4   ; guarda su barrio, si esta enfadado, hacia donde va y a que lado
	inc hl			;a7a7   ; HL al byte siguiente, para la proxima
	ld a,009h		;a7a8   ; 9 menos .
	sub (hl)			;a7aa   ; 9 menos . - .
	ld (ix+004h),a		;a7ab   ; guarda en que cruce esta, a lo alto
	call divide_entre_tres		;a7ae   ; B, y el resto en A
	sla b		;a7b1   ; B: x 2
	sla b		;a7b3   ; B: x 2
	ld a,b			;a7b5
	or (ix+008h)		;a7b6   ; su barrio, si esta enfadado, hacia donde va y a que lado
	ld (ix+008h),a		;a7b9   ; guarda su barrio, si esta enfadado, hacia donde va y a que lado
	inc hl			;a7bc   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;a7bd   ; lee el byte que toca
	xor 080h		;a7be   ; A, con los bits de 0x80 del reves
	srl a		;a7c0   ; A: entre 2
	or (ix+008h)		;a7c2   ; su barrio, si esta enfadado, hacia donde va y a que lado
	ld (ix+008h),a		;a7c5   ; guarda su barrio, si esta enfadado, hacia donde va y a que lado
	inc hl			;a7c8   ; HL al byte siguiente, que es el que toca
	bit 6,a		;a7c9   ; bit 6 de A?
	ld a,(hl)			;a7cb   ; lee el byte que toca
	jr nz,prepara_a_la_gente_4		;a7cc   ; no: adelante, a 0xA7D7: su columna, mirando al norte:
	ld (ix+001h),a		;a7ce   ; guarda su columna, mirando al norte
	ld (ix+003h),080h		;a7d1   ; su columna, mirando al oeste: 0x80
	jr prepara_a_la_gente_5		;a7d5   ; adelante, a 0xA7DE
prepara_a_la_gente_4:
	ld (ix+001h),080h		;a7d7   ; su columna, mirando al norte: 0x80
	ld (ix+003h),a		;a7db   ; guarda su columna, mirando al oeste
prepara_a_la_gente_5:
	ld e,006h		;a7de
	add hl,de			;a7e0   ; HL + DE
	ld e,00ah		;a7e1
	add ix,de		;a7e3   ; IX + DE
	dec c			;a7e5
	jr nz,prepara_a_la_gente_3		;a7e6   ; no: atras, a 0xA794: quien es, y si se esta muriendo: 4
	ret			;a7e8   ; fin de prepara_a_la_gente
final:		; Las dos lineas y la pantalla de Zoraida
	call empieza_la_musica		;a7e9   ; las tres voces, y la interrupcion del menu
	ld a,0c9h		;a7ec   ; 0xC9, para si corre el reloj: un RET lo para
	ld (09300h),a		;a7ee   ; guarda si corre el reloj: un RET lo para
	call borra_la_pantalla		;a7f1   ; los colores a negro
	ld de,0a83fh		;a7f4   ; ENHORABUENA
	ld hl,00a80h		;a7f7
	call escribe		;a7fa   ; un texto
	ld a,046h		;a7fd
	call espera_un_rato		;a7ff   ; A veces 16 KB
	di			;a802   ; sin interrupciones mientras: zoraida
	ld hl,0de82h		;a803   ; zoraida
	ld de,00000h		;a806
	ld bc,01800h		;a809
	call sube_a_la_vram		;a80c   ; BC bytes de la memoria
	ld hl,02000h		;a80f
	call apunta_para_escribir		;a812   ; HL, la direccion de la VRAM
	ld bc,00300h		;a815
	ld de,0f682h		;a818   ; 768
final_1:
	ld l,008h		;a81b
	ld a,(de)			;a81d   ; lee 768
final_2:
	out (098h),a		;a81e   ; a la VRAM
	ex (sp),hl			;a820   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;a821   ; tiempo muerto: el VDP no va mas deprisa
	dec l			;a822
	jr nz,final_2		;a823   ; no: atras, a 0xA81E: a la VRAM
	inc de			;a825   ; DE al byte siguiente de 768
	dec bc			;a826   ; BC, una vuelta menos
	ld a,b			;a827   ; queda algo en BC?
	or c			;a828   ; cero si los dos bytes de BC lo son
	jr nz,final_1		;a829   ; no: atras, a 0xA81B: a la VRAM
	di			;a82b   ; sin interrupciones mientras: si corre el reloj: un RET
	xor a			;a82c   ; A a cero, para si corre el reloj: un RET
	ld (09300h),a		;a82d   ; guarda si corre el reloj: un RET lo para
	ld de,08381h		;a830   ; PULSA UNA TECLA
	ld hl,01238h		;a833
	call escribe		;a836   ; un texto
	call espera_una_tecla		;a839   ; hasta que haya alguna
	jp al_menu		;a83c   ; musica, menu y preparar la partida entera

; ----------------------------------------------------------------------
; DATOS texto_enhorabuena: ENHORABUENA
;   0xa83f..0xa84c  (13 bytes)
DATA_texto_enhorabuena:
	defb 030h,0f1h,045h,04eh,048h,04fh,052h,041h,042h,055h,045h,04eh,041h	; a83f  0.ENHORABUENA

; ----------------------------------------------------------------------
; DATOS texto_has_conseguido: HAS CONSEGUIDO RESCATAR A
;   0xa84c..0xa867  (27 bytes)
DATA_texto_has_conseguido:
	defb 01fh,00eh,048h,041h,053h,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,044h,04fh	; a84c  ..HAS CONSEGUIDO
	defb 020h,052h,045h,053h,043h,041h,054h,041h,052h,020h,041h	; a85c   RESCATAR A

; ----------------------------------------------------------------------
; DATOS texto_zoraida: ZORAIDA
;   0xa867..0xa870  (9 bytes)
DATA_texto_zoraida:
	defb 012h,01fh,05ah,04fh,052h,041h,049h,044h,041h	; a867  ..ZORAIDA

; ======================================================================
; CODIGO 0xa870..0xa8e6  (118 bytes)
; ======================================================================


se_acaba_la_partida:		; Parpadea y al menu
	ld a,(088d6h)		;a870   ; los cuadros que faltan para el menu
	dec a			;a873   ; los cuadros que faltan para el menu - 1
	ld (088d6h),a		;a874   ; guarda los cuadros que faltan para el menu
	jr z,se_acaba_la_partida_1		;a877   ; si: adelante, a 0xA87F: si corre el reloj: un RET
	bit 0,a		;a879   ; bit 0 de los cuadros que faltan para el menu?
	jp z,mueve_al_tuareg_2		;a87b   ; no: atras, a 0x8C75: la columna del tuareg
	ret			;a87e   ; fin de se_acaba_la_partida
se_acaba_la_partida_1:
	ld a,0c9h		;a87f   ; 0xC9, para si corre el reloj: un RET lo para
	ld (09300h),a		;a881   ; guarda si corre el reloj: un RET lo para
	ld a,006h		;a884   ; 6, para el efecto pedido
	ld (08822h),a		;a886   ; guarda el efecto pedido
	ld a,014h		;a889
	call espera_un_rato		;a88b   ; A veces 16 KB
	call borra_la_pantalla		;a88e   ; los colores a negro
	ld hl,009d8h		;a891
	ld de,0836dh		;a894   ; INTENTALO DE NUEVO
	call escribe		;a897   ; un texto
	ld a,028h		;a89a
	call espera_un_rato		;a89c   ; A veces 16 KB
	di			;a89f   ; sin interrupciones mientras: si corre el reloj: un RET
	xor a			;a8a0   ; A a cero, para si corre el reloj: un RET
	ld (09300h),a		;a8a1   ; guarda si corre el reloj: un RET lo para
	jp al_menu		;a8a4   ; musica, menu y preparar la partida entera
empieza_a_acabarse:		; Doce cuadros
	ld a,00ch		;a8a7   ; 0x0C, para los cuadros que faltan para el menu
	ld (088d6h),a		;a8a9   ; guarda los cuadros que faltan para el menu
	ret			;a8ac   ; fin de empieza_a_acabarse
pinta_la_brujula:		; NESO u ONES
	ex af,af'			;a8ad   ; guarda A en el otro juego: a que lado mira la calle
	ld a,0f1h		;a8ae
	ex af,af'			;a8b0   ; recupera el A guardado: a que lado mira la calle
	ld a,(088deh)		;a8b1   ; a que lado mira la calle, y hacia donde no puede andar
	bit 7,a		;a8b4   ; bit 7 de a que lado mira la calle?
	jr z,pinta_la_brujula_1		;a8b6   ; no: adelante, a 0xA8BE: la letra 1
	ld ix,0a8e6h		;a8b8   ; NESO y ONES
	jr pinta_la_brujula_2		;a8bc   ; adelante, a 0xA8C2: la letra 1
pinta_la_brujula_1:
	ld ix,0a8eah		;a8be
pinta_la_brujula_2:
	ld a,(ix+000h)		;a8c2   ; la letra 1
	ld hl,014e8h		;a8c5
	call pinta_una_letra		;a8c8   ; ocho lineas y su color
	ld a,(ix+001h)		;a8cb   ; la letra 2
	ld hl,01570h		;a8ce
	call pinta_una_letra		;a8d1   ; ocho lineas y su color
	ld a,(ix+002h)		;a8d4   ; la letra 3
	ld hl,014f8h		;a8d7
	call pinta_una_letra		;a8da   ; ocho lineas y su color
	ld a,(ix+003h)		;a8dd   ; la letra 4
	ld hl,01470h		;a8e0
	jp pinta_una_letra		;a8e3   ; ocho lineas y su color

; ----------------------------------------------------------------------
; DATOS letras_de_la_brujula: NESO y ONES
;   0xa8e6..0xa8ee  (8 bytes)
DATA_letras_de_la_brujula:
	defb 04eh,045h,053h,04fh,04fh,04eh,045h,053h	; a8e6  NESOONES

; ======================================================================
; CODIGO 0xa8ee..0xa98e  (160 bytes)
; ======================================================================


pinta_el_bocadillo:		; Guarda lo de detras
	ld a,(088c4h)		;a8ee   ; la linea del bocadillo
	and a			;a8f1   ; es cero? (la linea del bocadillo)
	ret z			;a8f2   ; sale de pinta_el_bocadillo si es cero: la linea del bocadillo
	ld a,(088c0h)		;a8f3   ; lo que dura el bocadillo
	dec a			;a8f6   ; lo que dura el bocadillo - 1
	ld (088c0h),a		;a8f7   ; guarda lo que dura el bocadillo
	jr nz,pinta_el_bocadillo_1		;a8fa   ; no: adelante, a 0xA900: la columna del bocadillo
	ld (088c4h),a		;a8fc   ; guarda la linea del bocadillo
	ret			;a8ff   ; fin de pinta_el_bocadillo
pinta_el_bocadillo_1:
	ld bc,(088c3h)		;a900   ; la columna del bocadillo
	call linea_del_bufer		;a904   ; HL, los puntos de la casilla B, C
	ld de,05a1fh		;a907   ; lo que tapa el bocadillo
	push hl			;a90a   ; guarda HL mientras llama a guarda_lo_del_bocadillo
	call guarda_lo_del_bocadillo		;a90b   ; -
	pop hl			;a90e   ; HL otra vez: si es AND, OR o nada
	push hl			;a90f   ; guarda HL mientras llama a pinta_32_por_32
	ld de,06835h		;a910
	ld a,0a6h		;a913   ; 0xA6, para si es AND, OR o nada
	ld (la957h),a		;a915   ; guarda si es AND, OR o nada
	call pinta_32_por_32		;a918   ; con la operacion que diga 0xA957
	pop hl			;a91b   ; HL otra vez: que dice el bocadillo
	ld de,(088c1h)		;a91c   ; que dice el bocadillo
	ld a,0b6h		;a920   ; 0xB6, para si es AND, OR o nada
	ld (la957h),a		;a922   ; guarda si es AND, OR o nada
	call pinta_32_por_32		;a925   ; con la operacion que diga 0xA957
	xor a			;a928   ; A a cero, para si es AND, OR o nada
	ld (la957h),a		;a929   ; guarda si es AND, OR o nada
	ret			;a92c   ; fin de pinta_el_bocadillo
guarda_lo_del_bocadillo:		; -
	ld c,020h		;a92d
guarda_lo_del_bocadillo_1:
	ld b,004h		;a92f   ; 4 vueltas
guarda_lo_del_bocadillo_2:
	ld a,(hl)			;a931   ; lee el byte que toca
	ld (de),a			;a932   ; lo guarda donde apunta DE
	inc hl			;a933   ; HL al byte siguiente, para la proxima
	inc de			;a934   ; DE al byte siguiente, para la proxima
	djnz guarda_lo_del_bocadillo_2		;a935   ; repite desde 0xA931, 4 vueltas
	push de			;a937   ; guarda DE: hace falta para otra cosa
	ld de,0001ch		;a938   ; 28: para sumarlo
	add hl,de			;a93b   ; HL + 28: para sumarlo
	pop de			;a93c   ; DE otra vez, como en 0xA937
	dec c			;a93d
	jr nz,guarda_lo_del_bocadillo_1		;a93e   ; no: atras, a 0xA92F: 4 vueltas
	ret			;a940   ; fin de guarda_lo_del_bocadillo
quita_el_bocadillo:		; Repone lo de detras
	ld a,(088c4h)		;a941   ; la linea del bocadillo
	and a			;a944   ; es cero? (la linea del bocadillo)
	ret z			;a945   ; sale de quita_el_bocadillo si es cero: la linea del bocadillo
	ld de,05a1fh		;a946   ; lo que tapa el bocadillo
pinta_32_por_32:		; Con la operacion que diga 0xA957
	ld bc,(088c3h)		;a949   ; la columna del bocadillo
	push de			;a94d   ; guarda DE mientras llama a linea_del_bufer
	call linea_del_bufer		;a94e   ; HL, los puntos de la casilla B, C
	pop de			;a951   ; DE otra vez: 4 vueltas
	ld c,020h		;a952
pinta_32_por_32_1:
	ld b,004h		;a954   ; 4 vueltas
pinta_32_por_32_2:
	ld a,(de)			;a956   ; lee el byte que toca
L_A957:
	nop			;a957
	ld (hl),a			;a958   ; lo guarda donde apunta HL
	inc de			;a959   ; DE al byte siguiente, para la proxima
	inc hl			;a95a   ; HL al byte siguiente, para la proxima
	djnz pinta_32_por_32_2		;a95b   ; repite desde 0xA956, 4 vueltas
	push de			;a95d   ; guarda DE: hace falta para otra cosa
	ld de,0001ch		;a95e   ; 28: para sumarlo
	add hl,de			;a961   ; HL + 28: para sumarlo
	pop de			;a962   ; DE otra vez, como en 0xA95D
	dec c			;a963
	jr nz,pinta_32_por_32_1		;a964   ; no: atras, a 0xA954: 4 vueltas
	ret			;a966   ; fin de pinta_32_por_32
escribe_el_barrio:		; De doce
	ld a,(088d0h)		;a967   ; el cruce, a lo ancho
	dec a			;a96a   ; el cruce, a lo ancho - 1
	call divide_entre_tres		;a96b   ; B, y el resto en A
	ld c,b			;a96e
	ld a,(088d1h)		;a96f   ; el cruce, a lo alto
	dec a			;a972   ; el cruce, a lo alto - 1
	call divide_entre_tres		;a973   ; B, y el resto en A
	ld a,b			;a976
	add a,a			;a977   ; cuatro barrios por fila
	add a,a			;a978   ; y la fila entera
	add a,c			;a979
	ld b,a			;a97a
	add a,a			;a97b   ; siete bytes por nombre
	ld c,a			;a97c
	add a,a			;a97d   ; por cuatro
	add a,c			;a97e
	add a,b			;a97f
	ld e,a			;a980
	ld d,000h		;a981   ; D a cero: solo cuenta E
	ld hl,08392h		;a983   ; doce nombres de cinco letras
	add hl,de			;a986   ; doce nombres de cinco letras + DE
	ex de,hl			;a987   ; HL pasa a DE: doce nombres de cinco letras
	ld hl,012b8h		;a988
	jp escribe		;a98b   ; un texto

; ----------------------------------------------------------------------
; DATOS resto_A98E: Otra entrada del mismo motor de musica, que aqui no se usa
;   0xa98e..0xa9ba  (44 bytes)
DATA_resto_A98E:
	defb 0f5h,0d5h,0e6h,07fh,011h,02eh,000h,0cdh,07bh,0adh,011h,0b8h,06ch,019h,0e5h,07eh	; a98e  ........{...l..~
	defb 023h,0b6h,028h,012h,016h,003h,021h,0b8h,06ch,001h,02eh,000h,023h,07eh,02bh,0b6h	; a99e  #.(...!.l...#~+.
	defb 028h,007h,009h,015h,020h,0f6h,0e1h,018h,00fh,0d1h,018h,00ch	; a9ae  (... .......

; ======================================================================
; CODIGO 0xa9ba..0xadcc  (1042 bytes)
; ======================================================================


prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;a9ba   ; guarda A y banderas mientras llama a multiplica
	push de			;a9bb   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;a9bc
	call multiplica		;a9bf   ; HL = A por DE
	ld de,06cb8h		;a9c2   ; las fichas de las voces
	add hl,de			;a9c5   ; HL + las fichas de las voces
	push hl			;a9c6   ; guarda HL: el bucle lo gasta
	xor a			;a9c7   ; A a cero, y sin acarreo
	ld b,02eh		;a9c8   ; 46 vueltas
prepara_la_voz_1:
	ld (hl),a			;a9ca   ; lo guarda donde apunta HL
	inc hl			;a9cb   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_1		;a9cc   ; repite desde 0xA9CA, 46 vueltas
	pop hl			;a9ce   ; HL otra vez, como en 0xA9C6
	pop de			;a9cf   ; DE otra vez, como en 0xA9BB
	ld (hl),e			;a9d0
	inc hl			;a9d1   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;a9d2
	inc hl			;a9d3   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;a9d4
	inc hl			;a9d5   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;a9d6
	pop af			;a9d7   ; A y banderas otra vez, como en 0xA9BA
	ret			;a9d8   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;a9d9   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;a9da
	xor a			;a9dc   ; A a cero, y sin acarreo
	ld ix,06cb8h		;a9dd   ; las fichas de las voces
	ld de,06cadh		;a9e1   ; la copia de los registros del PSG
	ld hl,06cb5h		;a9e4   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;a9e7   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;a9e8   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;a9e9   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;a9ea   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (06cabh),a		;a9eb   ; guarda que voz es
	ld a,(ix+004h)		;a9ee   ; lo que queda de la nota
	or (ix+005h)		;a9f1   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;a9f4   ; no: un cuadro menos de esta nota
	xor a			;a9f7   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;a9f8   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;a9fb   ; por donde va la partitura
	ld b,(ix+003h)		;a9fe   ; por donde va, byte alto
	ld a,b			;aa01   ; BC es cero? (por donde va, byte alto)
	or c			;aa02   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;aa03   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;aa06
	cp 080h		;aa07   ; 0x80?
	jp c,es_una_nota		;aa09   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;aa0c   ; A - 0x80
	ld hl,06c8dh		;aa0e
	call elemento_de_la_tabla		;aa11   ; HL, la palabra A de la tabla HL
	jp (hl)			;aa14   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;aa15   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;aa16   ; HL, donde se guarda
	pop af			;aa19   ; A y banderas otra vez: HL, la palabra A de la tabla HL
	add a,(hl)			;aa1a
	ld hl,06bcdh		;aa1b
	call elemento_de_la_tabla		;aa1e   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;aa21   ; guarda el periodo
	ld (ix+00bh),h		;aa24   ; guarda el periodo, byte alto
	inc bc			;aa27   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;aa28   ; si hay tono o ruido
	call mezcla_del_canal		;aa2b   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;aa2e   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;aa31   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;aa35   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;aa38   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;aa3c   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;aa40   ; guarda por donde va la partitura
	ld (ix+003h),b		;aa43   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;aa46   ; la duracion de las notas
	ld h,(ix+007h)		;aa49   ; la duracion, byte alto
	ld (ix+004h),l		;aa4c   ; guarda lo que queda de la nota
	ld (ix+005h),h		;aa4f   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;aa52   ; lo que queda de la nota
	ld h,(ix+005h)		;aa55   ; lo que queda, byte alto
	dec hl			;aa58   ; HL, al byte de antes
	ld (ix+004h),l		;aa59   ; guarda lo que queda de la nota
	ld (ix+005h),h		;aa5c   ; guarda lo que queda, byte alto
	push ix		;aa5f   ; IX pasa a IY
	pop iy		;aa61   ; y ya esta en IY
	ld d,002h		;aa63
	ld c,000h		;aa65
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;aa67   ; espera del volumen
	or a			;aa6a   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;aa6b   ; si: adelante, a 0xAA74: escalones de volumen que quedan
	dec a			;aa6d   ; espera del volumen - 1
	ld (iy+00ch),a		;aa6e   ; guarda espera del volumen
	inc c			;aa71
	jr paso_de_volumen_3		;aa72   ; adelante, a 0xAA95: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;aa74   ; escalones de volumen que quedan
	or a			;aa77   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;aa78   ; si: adelante, a 0xAA90
	dec a			;aa7a   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;aa7b   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;aa7e   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;aa81   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;aa84   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;aa87   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;aa8a   ; guarda espera del volumen
	inc c			;aa8d
	jr paso_de_volumen_3		;aa8e   ; adelante, a 0xAA95: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;aa90   ; IY al byte siguiente
	dec d			;aa92
	jr nz,paso_de_volumen		;aa93   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;aa95
	or a			;aa96   ; A es cero?
	jr nz,paso_de_volumen_4		;aa97   ; no: adelante, a 0xAAA0: espera del tono
	bit 0,(ix+02dh)		;aa99   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;aa9d   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;aaa0   ; IX pasa a IY
	pop iy		;aaa2   ; y ya esta en IY
	ld d,003h		;aaa4
	ld c,000h		;aaa6
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;aaa8   ; espera del tono
	or a			;aaab   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;aaac   ; si: adelante, a 0xAAB5: escalones de tono que quedan
	dec a			;aaae   ; espera del tono - 1
	ld (iy+010h),a		;aaaf   ; guarda espera del tono
	inc c			;aab2
	jr paso_de_tono_5		;aab3   ; adelante, a 0xAB00: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;aab5   ; escalones de tono que quedan
	or a			;aab8   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;aab9   ; si: adelante, a 0xAAFB
	dec a			;aabb   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;aabc   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;aabf   ; lo que suma cada escalon de tono
	or a			;aac2   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;aac3   ; el escalon sube
	ld a,(iy+01dh)		;aac6   ; lo que suma cada escalon de tono
	cpl			;aac9
	inc a			;aaca   ; lo que suma cada escalon de tono + 1
	ld e,a			;aacb   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;aacc   ; lo que suma la envolvente al periodo
	sub e			;aacf   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;aad0   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;aad3   ; lo que suma al periodo, byte alto
	sbc a,000h		;aad6   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;aad8   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;aada   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;aadd   ; adelante, a 0xAAF2: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;aadf   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;aae2   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;aae5   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;aae8   ; lo que suma al periodo, byte alto
	adc a,000h		;aaeb   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;aaed   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;aaef   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;aaf2   ; cuadros por escalon de tono
	ld (iy+010h),a		;aaf5   ; guarda espera del tono
	inc c			;aaf8
	jr paso_de_tono_5		;aaf9   ; adelante, a 0xAB00: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;aafb   ; IY al byte siguiente
	dec d			;aafd
	jr nz,paso_de_tono		;aafe   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;ab00
	or a			;ab01   ; A es cero?
	jr nz,saca_la_voz		;ab02   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;ab04   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;ab08   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;ab0b   ; BC otra vez: el volumen
	pop de			;ab0c   ; DE otra vez: el volumen
	pop hl			;ab0d   ; HL otra vez: el volumen
	ld a,(ix+009h)		;ab0e   ; el volumen
	add a,(ix+02ah)		;ab11   ; lo que suma la envolvente al volumen
	and 00fh		;ab14   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;ab16   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;ab17   ; el periodo
	add a,(ix+02bh)		;ab1a   ; lo que suma la envolvente al periodo
	ld (de),a			;ab1d   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;ab1e   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;ab1f   ; el periodo, byte alto
	adc a,(ix+02ch)		;ab22   ; lo que suma al periodo, byte alto
	ld (de),a			;ab25   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;ab26   ; DE al byte siguiente, para la proxima
	push de			;ab27   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;ab28   ; 46: para sumarlo
	add ix,de		;ab2b   ; IX, 46 mas: a lo que sigue
	pop de			;ab2d   ; DE otra vez, como en 0xAB27
	pop af			;ab2e   ; A y banderas otra vez, como en 0xA9E7
	inc a			;ab2f
	inc hl			;ab30   ; HL al byte siguiente, para la proxima
	dec b			;ab31
	jp nz,una_voz		;ab32   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,06d42h		;ab35   ; las cuentas del ruido
	ld d,002h		;ab39
	ld c,000h		;ab3b
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;ab3d   ; espera del ruido
	or a			;ab40   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;ab41   ; si: adelante, a 0xAB4A: escalones del ruido que quedan
	dec a			;ab43   ; espera del ruido - 1
	ld (iy+000h),a		;ab44   ; guarda espera del ruido
	inc c			;ab47
	jr envolvente_del_ruido_3		;ab48   ; adelante, a 0xAB6B: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;ab4a   ; escalones del ruido que quedan
	or a			;ab4d   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;ab4e   ; si: adelante, a 0xAB66
	dec a			;ab50   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;ab51   ; guarda escalones del ruido que quedan
	ld a,(06d4eh)		;ab54   ; lo que suma su envolvente
	add a,(iy+006h)		;ab57   ; lo que suma cada escalon de ruido
	ld (06d4eh),a		;ab5a   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;ab5d   ; cuadros por escalon de ruido
	ld (iy+000h),a		;ab60   ; guarda espera del ruido
	inc c			;ab63
	jr envolvente_del_ruido_3		;ab64   ; adelante, a 0xAB6B: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;ab66   ; IY al byte siguiente
	dec d			;ab68
	jr nz,envolvente_del_ruido		;ab69   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;ab6b
	or a			;ab6c   ; A es cero?
	jr nz,envolvente_del_ruido_4		;ab6d   ; no: adelante, a 0xAB77: el ruido de base
	ld a,(06d4ch)		;ab6f   ; que envolventes se repiten
	bit 2,a		;ab72   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;ab74   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(06d4dh)		;ab77   ; el ruido de base
	ld e,a			;ab7a   ; el ruido de base, a E
	ld a,(06d4eh)		;ab7b   ; lo que suma su envolvente
	add a,e			;ab7e   ; lo que suma su envolvente + el ruido de base
	ld (06cb3h),a		;ab7f   ; guarda el periodo del ruido
	call manda_al_psg		;ab82   ; los once primeros registros, de la copia al PSG
	pop af			;ab85   ; A y banderas otra vez, como en 0xA9D9
	ret			;ab86   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;ab87   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;ab89
arranca_el_volumen_1:
	ld a,(ix+020h)		;ab8b   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;ab8e   ; guarda espera del volumen
	ld a,(ix+016h)		;ab91   ; cuantos escalones de volumen
	ld (ix+00eh),a		;ab94   ; guarda escalones de volumen que quedan
	inc ix		;ab97   ; IX al byte siguiente
	dec d			;ab99
	jr nz,arranca_el_volumen_1		;ab9a   ; no: atras, a 0xAB8B: cuadros por escalon de volumen
	pop ix		;ab9c   ; IX otra vez, como en 0xAB87
	ret			;ab9e   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;ab9f
	push ix		;aba1   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;aba3   ; cuadros por escalon de tono
	ld (ix+010h),a		;aba6   ; guarda espera del tono
	ld a,(ix+018h)		;aba9   ; cuantos escalones de tono
	ld (ix+013h),a		;abac   ; guarda escalones de tono que quedan
	inc ix		;abaf   ; IX al byte siguiente
	dec d			;abb1
	jr nz,arranca_el_tono_1		;abb2   ; no: atras, a 0xABA3: cuadros por escalon de tono
	pop ix		;abb4   ; IX otra vez, como en 0xABA1
	ret			;abb6   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;abb7
	push iy		;abb9   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,06d42h		;abbb   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;abbf   ; cuadros por escalon de ruido
	ld (iy+000h),a		;abc2   ; guarda espera del ruido
	ld a,(iy+004h)		;abc5   ; cuantos escalones de ruido
	ld (iy+002h),a		;abc8   ; guarda escalones del ruido que quedan
	inc iy		;abcb   ; IY al byte siguiente
	dec d			;abcd
	jr nz,arranca_el_ruido_1		;abce   ; no: atras, a 0xABBF: cuadros por escalon de ruido
	pop iy		;abd0   ; IY otra vez, como en 0xABB9
	ret			;abd2   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;abd3   ; BC, uno mas
	ld a,(bc)			;abd4
	ld (ix+009h),a		;abd5   ; guarda el volumen
	inc bc			;abd8   ; BC, uno mas
	jp lee_la_partitura		;abd9   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;abdc   ; BC, uno mas
	ld a,(bc)			;abdd
	ld de,(06cach)		;abde   ; el tempo
	ld d,000h		;abe2
	call multiplica		;abe4   ; HL = A por DE
	ld (ix+006h),l		;abe7   ; guarda la duracion de las notas
	ld (ix+007h),h		;abea   ; guarda la duracion, byte alto
	inc bc			;abed   ; BC, uno mas
	jp lee_la_partitura		;abee   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;abf1   ; BC, uno mas
	ld a,(bc)			;abf2
	and 009h		;abf3   ; A: solo los bits de 9
	ld (ix+008h),a		;abf5   ; guarda si hay tono o ruido
	inc bc			;abf8   ; BC, uno mas
	jp lee_la_partitura		;abf9   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;abfc   ; IX pasa a HL
	pop hl			;abfe   ; y ya esta en HL
	xor a			;abff   ; A a cero, y sin acarreo
	ld b,02eh		;ac00   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;ac02   ; lo guarda donde apunta HL
	inc hl			;ac03   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;ac04   ; repite desde 0xAC02, 46 vueltas: que voz es
	ld a,(06cabh)		;ac06   ; que voz es
	ld hl,06d4fh		;ac09   ; que voz lleva el ruido
	xor (hl)			;ac0c   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;ac0d   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,06d42h		;ac10   ; las cuentas del ruido
	ld de,06d43h		;ac13
	ld bc,0000ah		;ac16   ; 10 bytes
	ld (hl),a			;ac19   ; lo guarda en las cuentas del ruido
	ldir		;ac1a   ; copia las cuentas del ruido
	inc de			;ac1c   ; DE al byte siguiente, que es el que toca
	ld (de),a			;ac1d   ; lo guarda donde apunta DE
	jp saca_la_voz		;ac1e   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;ac21   ; BC, uno mas
	ld a,(bc)			;ac22
	push bc			;ac23   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;ac24
	call multiplica		;ac27   ; HL = A por DE
	ld bc,00bb8h		;ac2a
	push hl			;ac2d   ; HL pasa a DE
	pop de			;ac2e   ; y ya esta en DE
	call divide		;ac2f   ; BC entre DE
	ld a,c			;ac32
	ld (06cach),a		;ac33   ; guarda el tempo
	pop bc			;ac36   ; BC otra vez, como en 0xAC23
	inc bc			;ac37   ; BC, uno mas
	jp lee_la_partitura		;ac38   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;ac3b   ; BC, uno mas
	ld a,(bc)			;ac3c
	push af			;ac3d   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;ac3e   ; A: solo los bits de 0x1F
	ld (06d4dh),a		;ac40   ; guarda el ruido de base
	call arranca_el_ruido		;ac43   ; carga las dos partes de la envolvente del ruido
	pop af			;ac46   ; A y banderas otra vez: salta
	inc bc			;ac47   ; BC, uno mas
	or a			;ac48   ; sin acarreo
	jp m,lee_la_partitura		;ac49   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;ac4c   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;ac4f   ; BC, uno mas
	jp deja_la_partitura		;ac50   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;ac53   ; el principio de la partitura
	ld b,(ix+001h)		;ac56   ; el principio, byte alto
	ld (ix+002h),c		;ac59   ; guarda por donde va la partitura
	ld (ix+003h),b		;ac5c   ; guarda por donde va, byte alto
	jp lee_la_partitura		;ac5f   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;ac62   ; BC, uno mas
	ld a,(bc)			;ac63
	inc bc			;ac64   ; BC, uno mas
	ld de,00000h		;ac65
orden_ligadura_1:
	push af			;ac68   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;ac69
	push de			;ac6a   ; guarda DE mientras llama a multiplica
	ld de,(06cach)		;ac6b   ; el tempo
	ld d,000h		;ac6f
	call multiplica		;ac71   ; HL = A por DE
	pop de			;ac74   ; DE otra vez, como en 0xAC6A
	add hl,de			;ac75   ; HL + DE
	ex de,hl			;ac76   ; HL pasa a DE, y al reves
	inc bc			;ac77   ; BC, uno mas
	pop af			;ac78   ; A y banderas otra vez: la duracion de las notas
	dec a			;ac79
	jr nz,orden_ligadura_1		;ac7a   ; no: atras, a 0xAC68: el tempo
	ld (ix+006h),l		;ac7c   ; guarda la duracion de las notas
	ld (ix+007h),h		;ac7f   ; guarda la duracion, byte alto
	jp lee_la_partitura		;ac82   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;ac85   ; BC, uno mas
	ld a,(bc)			;ac86
	ld e,a			;ac87
	or (ix+02dh)		;ac88   ; que envolventes dan vueltas
	ld (ix+02dh),a		;ac8b   ; guarda que envolventes dan vueltas
	ld a,(06d4ch)		;ac8e   ; que envolventes se repiten
	or e			;ac91   ; que envolventes se repiten, junto con E
	ld (06d4ch),a		;ac92   ; guarda que envolventes se repiten
	inc bc			;ac95   ; BC, uno mas
	jp lee_la_partitura		;ac96   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;ac99   ; BC, uno mas
	res 0,(ix+02dh)		;ac9a   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;ac9e   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;aca2
	ld de,0000fh		;aca3
	call multiplica		;aca6   ; HL = A por DE
	ld de,06d59h		;aca9   ; 27993: para sumarlo
	add hl,de			;acac   ; HL + 27993: para sumarlo
	push ix		;acad   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;acaf
orden_instrumento_1:
	ld a,(hl)			;acb1   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;acb2   ; guarda cuantos escalones de volumen
	inc hl			;acb5   ; HL al byte siguiente, para la proxima
	inc ix		;acb6   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;acb8
	jp nz,orden_instrumento_1		;acb9   ; no: atras, a 0xACB1: cuantos escalones de volumen
	pop ix		;acbc   ; IX otra vez: espera del volumen, a cero
	inc bc			;acbe   ; BC, uno mas
	ld (ix+00ch),000h		;acbf   ; espera del volumen, a cero
	ld (ix+00dh),000h		;acc3   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;acc7   ; espera del tono, a cero
	ld (ix+011h),000h		;accb   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;accf   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;acd3   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;acd7   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;acdb   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;acdf   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;ace2   ; BC, uno mas
	ld a,(06d4ch)		;ace3   ; que envolventes se repiten
	res 2,a		;ace6   ; quita el bit 2 de que envolventes se repiten
	ld (06d4ch),a		;ace8   ; guarda que envolventes se repiten
	ld a,(bc)			;aceb
	ld de,00006h		;acec
	call multiplica		;acef   ; HL = A por DE
	ld de,06e1ch		;acf2   ; 28188: para sumarlo
	add hl,de			;acf5   ; HL + 28188: para sumarlo
	ld iy,06d42h		;acf6   ; las cuentas del ruido
	ld (iy+000h),000h		;acfa   ; espera del ruido, a cero
	ld (iy+001h),000h		;acfe   ; espera del ruido, parte 2, a cero
	ld d,006h		;ad02
orden_instrumento_de_ruido_1:
	ld a,(hl)			;ad04   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;ad05   ; guarda cuantos escalones de ruido
	inc hl			;ad08   ; HL al byte siguiente, para la proxima
	inc iy		;ad09   ; IY al byte siguiente
	dec d			;ad0b
	jr nz,orden_instrumento_de_ruido_1		;ad0c   ; no: atras, a 0xAD04: cuantos escalones de ruido
	xor a			;ad0e   ; A a cero, para lo que suma su envolvente
	ld (06d4eh),a		;ad0f   ; guarda lo que suma su envolvente
	inc bc			;ad12   ; BC, uno mas
	ld a,(06cabh)		;ad13   ; que voz es
	ld (06d4fh),a		;ad16   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;ad19   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;ad1c   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;ad1d
	ld e,a			;ad1e
	ld d,009h		;ad1f
	ld a,(06cabh)		;ad21   ; que voz es
mezcla_del_canal_1:
	dec a			;ad24   ; que voz es - 1
	jp m,mezcla_del_canal_2		;ad25   ; ya esta en la voz que toca
	scf			;ad28   ; acarreo: mezcla_del_canal dice que no
	rl e		;ad29   ; E: a la izquierda, con el acarreo
	sla d		;ad2b   ; D: x 2
	jr mezcla_del_canal_1		;ad2d   ; atras, a 0xAD24: ya esta en la voz que toca
mezcla_del_canal_2:
	ld a,(06cb4h)		;ad2f   ; la mezcla de los canales
	or d			;ad32   ; la mezcla de los canales, junto con D
	and e			;ad33   ; la mezcla de los canales, solo lo comun con E
	ld (06cb4h),a		;ad34   ; guarda la mezcla de los canales
	pop de			;ad37   ; DE otra vez, como en 0xAD1C
	ret			;ad38   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(06cabh)		;ad39   ; que voz es
	inc bc			;ad3c   ; BC, uno mas
	add a,a			;ad3d   ; x 2: que voz es
	ld l,a			;ad3e   ; que voz es + que voz es, a L
	ld h,000h		;ad3f
	ld a,(bc)			;ad41
	inc bc			;ad42   ; BC, uno mas
	ld de,06d50h		;ad43   ; por donde seguir en cada voz
	add hl,de			;ad46   ; HL + por donde seguir en cada voz
	ld (hl),c			;ad47   ; guarda C en por donde seguir en cada voz
	inc hl			;ad48   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;ad49   ; guarda B en por donde seguir en cada voz
	ld hl,06e28h		;ad4a
	call elemento_de_la_tabla		;ad4d   ; HL, la palabra A de la tabla HL
	ld b,h			;ad50
	ld c,l			;ad51
	jp lee_la_partitura		;ad52   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(06cabh)		;ad55   ; que voz es
	add a,a			;ad58   ; x 2: que voz es
	ld l,a			;ad59   ; que voz es + que voz es, a L
	ld h,000h		;ad5a
	ld de,06d50h		;ad5c   ; por donde seguir en cada voz
	add hl,de			;ad5f   ; HL + por donde seguir en cada voz
	ld c,(hl)			;ad60   ; C, byte bajo de la direccion leida
	inc hl			;ad61   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;ad62   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;ad63   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;ad66   ; BC, uno mas
	call transporte_de_la_voz		;ad67   ; HL, donde se guarda
	ld a,(bc)			;ad6a
	inc bc			;ad6b   ; BC, uno mas
	ld (hl),a			;ad6c   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;ad6d   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(06cabh)		;ad70   ; que voz es
	ld l,a			;ad73   ; que voz es, a L
	ld h,000h		;ad74
	ld de,06d56h		;ad76   ; el transporte de cada voz
	add hl,de			;ad79   ; HL + el transporte de cada voz
	ret			;ad7a   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;ad7b
	and a			;ad7e   ; mira si A es cero
	ret z			;ad7f   ; sale de multiplica si es cero
	push bc			;ad80   ; guarda BC: el bucle lo gasta
	ld b,008h		;ad81   ; 8 vueltas
multiplica_1:
	srl a		;ad83   ; A: entre 2
	jr nc,multiplica_2		;ad85   ; no: adelante, a 0xAD88
	add hl,de			;ad87   ; HL + DE
multiplica_2:
	sla e		;ad88   ; E: x 2
	rl d		;ad8a   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;ad8c   ; repite desde 0xAD83, 8 vueltas
	pop bc			;ad8e   ; BC otra vez, como en 0xAD80
	ret			;ad8f   ; fin de multiplica
divide:		; BC entre DE
	push af			;ad90   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;ad91
	ld a,b			;ad94
	ld b,010h		;ad95   ; 16 vueltas
divide_1:
	rl c		;ad97   ; C: a la izquierda, con el acarreo
	rla			;ad99   ; A: a la izquierda, con el acarreo
	adc hl,hl		;ad9a   ; HL + HL
	sbc hl,de		;ad9c   ; HL - DE
	jr nc,divide_2		;ad9e   ; no: adelante, a 0xADA1
	add hl,de			;ada0   ; HL + DE
divide_2:
	ccf			;ada1   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;ada2   ; repite desde 0xAD97, 16 vueltas
	rl c		;ada4   ; C: a la izquierda, con el acarreo
	rla			;ada6   ; A: a la izquierda, con el acarreo
	ld b,a			;ada7
	pop af			;ada8   ; A y banderas otra vez, como en 0xAD90
	ret			;ada9   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;adaa   ; guarda A y banderas: hace falta para otra cosa (cada elemento ocupa dos bytes)
	add a,a			;adab   ; cada elemento ocupa dos bytes
	add a,l			;adac
	ld l,a			;adad
	jr nc,elemento_de_la_tabla_1		;adae   ; no: adelante, a 0xADB1
	inc h			;adb0
elemento_de_la_tabla_1:
	ld a,(hl)			;adb1   ; lee el byte que toca
	inc hl			;adb2   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;adb3
	ld l,a			;adb4
	pop af			;adb5   ; A y banderas otra vez, como en 0xADAA
	ret			;adb6   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,06cadh		;adb7   ; la copia de los registros del PSG
	ld a,000h		;adba
	ld d,00bh		;adbc
manda_al_psg_1:
	push af			;adbe   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;adbf   ; C, de la copia de los registros del PSG
	out (0a0h),a		;adc0   ; elige el registro del PSG
	ld a,c			;adc2   ; la copia de los registros del PSG, a A
	out (0a1h),a		;adc3   ; su valor
	pop af			;adc5   ; A y banderas otra vez, como en 0xADBE
	inc a			;adc6
	inc hl			;adc7   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;adc8
	jr nz,manda_al_psg_1		;adc9   ; no: atras, a 0xADBE: elige el registro del PSG
	ret			;adcb   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS bloques_grandes: Cincuenta y cuatro, de 32 por 32: 128 bytes de puntos
;   y 16 de colores
;   0xadcc..0xcc2c  (7776 bytes)
DATA_bloques_grandes:
	defb 0bbh,000h,000h,001h,07fh,000h,000h,001h,0afh,000h,000h,001h,057h,000h,000h,000h	; adcc  ............W...
	defb 0bbh,000h,000h,001h,05fh,000h,000h,001h,0afh,000h,000h,001h,057h,000h,000h,001h	; addc  ...._.......W...
	defb 0bfh,000h,000h,001h,05bh,000h,000h,000h,0bfh,000h,000h,001h,05fh,000h,000h,001h	; adec  ....[......._...
	defb 0afh,000h,000h,000h,05fh,000h,000h,001h,0bfh,000h,000h,001h,057h,000h,000h,001h	; adfc  ...._.......W...
	defb 0bbh,000h,000h,001h,05fh,000h,000h,001h,0afh,000h,000h,021h,057h,000h,000h,020h	; ae0c  ...._......!W.. 
	defb 0bfh,000h,000h,071h,05fh,000h,000h,070h,0ebh,000h,000h,0f9h,057h,000h,000h,071h	; ae1c  ...q_..p....W..q
	defb 0bfh,000h,000h,071h,05bh,000h,000h,0f9h,0afh,000h,000h,0f9h,07fh,080h,010h,070h	; ae2c  ...q[..........p
	defb 0afh,0e0h,07ch,071h,057h,0e0h,0feh,071h,0bfh,0e1h,0ffh,0f5h,057h,0f9h,0ffh,0ffh	; ae3c  ..|qW..q....W...
	defb 01ah,01bh,01bh,01bh,01ah,01ah,01ah,01ah,01ah,016h,016h,016h,01ah,016h,016h,016h	; ae4c  ................
	defb 0bfh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,0aeh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; ae5c  ....W...........
	defb 0aeh,0ffh,0ffh,0ffh,05bh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,056h,0ffh,0ffh,0ffh	; ae6c  ....[.......V...
	defb 0efh,0ffh,0ffh,0bfh,05eh,0ffh,0bfh,0ffh,0bfh,0fdh,0eeh,0fdh,056h,0ffh,0ddh,0d7h	; ae7c  ....^.......V...
	defb 0afh,0bah,0aah,0abh,05fh,055h,055h,055h,0bah,0aah,0a2h,00bh,057h,044h,010h,041h	; ae8c  ...._UUU....WD.A
	defb 0beh,080h,084h,003h,05eh,020h,041h,021h,0afh,002h,010h,001h,05ch,008h,084h,009h	; ae9c  ....^ A!....\...
	defb 0bch,040h,040h,041h,058h,080h,001h,000h,0b8h,008h,080h,009h,0f4h,000h,008h,001h	; aeac  .@@AX...........
	defb 0b1h,000h,010h,081h,060h,002h,000h,003h,0e0h,000h,000h,001h,060h,000h,000h,001h	; aebc  ....`.......`...
	defb 0c0h,080h,001h,000h,0a0h,020h,010h,021h,090h,000h,000h,001h,000h,004h,000h,005h	; aecc  ..... .!........
	defb 01ah,01bh,01bh,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01bh,01bh,01bh,01bh	; aedc  ................
	defb 019h,04ch,019h,04ch,025h,0d2h,025h,0d2h,057h,0f5h,057h,0f5h,04fh,0f9h,04fh,0f9h	; aeec  .L.L%.%.W.W.O.O.
	defb 0bfh,0eeh,0bfh,0eeh,09fh,054h,09fh,054h,0feh,0abh,0feh,0abh,03fh,056h,03fh,056h	; aefc  .....T.T....?V?V
	defb 09eh,0ach,09eh,0ach,0fdh,057h,0fdh,057h,00eh,0a8h,00eh,0a8h,05fh,059h,05fh,059h	; af0c  .....W.W...._Y_Y
	defb 0feh,0afh,0feh,0afh,0ffh,056h,0ffh,056h,07eh,0aah,07eh,0aah,0fdh,056h,0fdh,056h	; af1c  .....V.V~.~..V.V
	defb 07eh,0aah,07eh,0aah,0bdh,056h,0bdh,056h,07eh,0aah,07eh,0aah,0bdh,056h,0bdh,056h	; af2c  ~.~..V.V~.~..V.V
	defb 07eh,0aah,07eh,0aah,0bdh,056h,0bdh,056h,07eh,0aah,07eh,0aah,0bdh,056h,0bdh,056h	; af3c  ~.~..V.V~.~..V.V
	defb 07eh,0aah,07eh,0aah,0bfh,0feh,0bfh,0fch,060h,000h,060h,011h,000h,041h,000h,000h	; af4c  ~.~.....`.`..A..
	defb 000h,000h,001h,000h,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; af5c  ................
	defb 01bh,01eh,01bh,01eh,01bh,01eh,01bh,01eh,01bh,01eh,01bh,01eh,01bh,01bh,01bh,01bh	; af6c  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,000h,000h,048h	; af7c  ...............H
	defb 080h,000h,000h,040h,008h,001h,000h,000h,000h,027h,0c2h,000h,000h,04fh,0e0h,000h	; af8c  ...@.....'...O..
	defb 040h,01fh,0f1h,002h,000h,01fh,0f0h,000h,008h,03fh,0f8h,000h,000h,03fh,0f8h,000h	; af9c  @........?...?..
	defb 000h,01fh,0f0h,020h,080h,09fh,0f0h,040h,000h,00fh,0e4h,008h,000h,007h,0c0h,000h	; afac  ... ...@........
	defb 084h,00fh,0c8h,000h,000h,007h,0d0h,001h,000h,00fh,0c8h,000h,000h,047h,0d0h,000h	; afbc  .............G..
	defb 030h,00fh,0c0h,000h,000h,087h,0c1h,010h,000h,01ch,010h,000h,000h,020h,008h,001h	; afcc  0............ ..
	defb 004h,021h,05ch,001h,040h,02ah,0ach,000h,000h,01fh,0fch,080h,000h,00fh,0f8h,008h	; afdc  .!\.@*..........
	defb 002h,000h,000h,000h,000h,000h,000h,001h,080h,000h,000h,000h,010h,050h,020h,020h	; afec  .............P  
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; affc  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,000h,000h,048h	; b00c  ...............H
	defb 080h,000h,000h,040h,008h,000h,000h,000h,000h,020h,002h,000h,000h,040h,080h,000h	; b01c  ...@..... ...@..
	defb 040h,000h,001h,002h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,008h,000h	; b02c  @...............
	defb 000h,002h,000h,020h,000h,082h,000h,040h,070h,000h,080h,00eh,07fh,080h,000h,0feh	; b03c  ... ...@p.......
	defb 040h,07fh,0ffh,002h,050h,000h,000h,002h,040h,008h,000h,013h,050h,000h,000h,023h	; b04c  @...P...@...P..#
	defb 048h,000h,000h,003h,0d9h,000h,000h,093h,0d4h,040h,004h,001h,0dah,014h,000h,011h	; b05c  H........@......
	defb 0cch,001h,0c0h,001h,0eeh,000h,000h,021h,0e7h,000h,000h,041h,0e1h,0d2h,001h,001h	; b06c  .......!...A....
	defb 0f8h,000h,000h,000h,07fh,068h,060h,028h,080h,080h,080h,080h,0c1h,0c1h,0c1h,0c1h	; b07c  .....h`(........
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,016h,016h,016h,016h,016h,016h,016h,016h	; b08c  ................
	defb 000h,000h,000h,000h,010h,06fh,0f3h,004h,038h,0f6h,0afh,08eh,075h,0c5h,063h,0ddh	; b09c  .....o..8...u.c.
	defb 067h,0c2h,0c2h,0d9h,065h,063h,045h,079h,0cah,0a3h,0c6h,0b0h,015h,05fh,0fdh,068h	; b0ac  g...ecEy....._.h
	defb 0f2h,0ffh,0feh,0cfh,021h,0ffh,0d7h,086h,040h,0feh,06fh,002h,0f1h,0f5h,0d5h,08eh	; b0bc  ....!...@.o.....
	defb 06dh,0fbh,0bbh,0bbh,0d7h,0fdh,07dh,055h,0abh,0e6h,0e6h,0ebh,0d7h,0ddh,05dh,055h	; b0cc  m.....}U......]U
	defb 0ffh,0fbh,0bbh,0ffh,083h,0d7h,0d7h,0c1h,083h,0eeh,06eh,041h,085h,0ffh,0ffh,0e1h	; b0dc  ..........nA....
	defb 05bh,0cah,000h,0bbh,075h,0e0h,026h,0d6h,06ah,0e4h,001h,0aah,0f7h,07fh,0feh,0d7h	; b0ec  [...u.&.j.......
	defb 02ch,07fh,0feh,03ch,010h,07fh,0feh,008h,02ch,07fh,0feh,03ch,0d6h,0ffh,0ffh,056h	; b0fc  ,..<....,..<...V
	defb 06bh,0ffh,0ffh,0abh,0bdh,0ffh,0ffh,0ddh,087h,0ffh,0ffh,0e1h,083h,0ffh,0ffh,0c1h	; b10c  k...............
	defb 017h,017h,017h,017h,017h,01ah,01ah,017h,017h,01ah,01bh,017h,017h,01ah,01bh,017h	; b11c  ................
	defb 0bbh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0aeh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh	; b12c  ............W...
	defb 0bah,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0aeh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh	; b13c  ...._.......W...
	defb 0bfh,0ffh,0ffh,0ffh,05bh,0ffh,0ffh,0ffh,0aeh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; b14c  ....[...........
	defb 0afh,0ffh,0ffh,0ffh,056h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,056h,0ffh,0ffh,0ffh	; b15c  ....V.......V...
	defb 0bbh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0adh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh	; b16c  ............W...
	defb 0beh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,05eh,0ffh,0ffh,0ffh	; b17c  ...._.......^...
	defb 0bfh,0ffh,0ffh,0ffh,0d6h,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; b18c  ................
	defb 0abh,0ffh,0ffh,0ffh,05eh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,056h,0ffh,0ffh,0ffh	; b19c  ....^.......V...
	defb 01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah	; b1ac  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,000h,000h,048h	; b1bc  ...............H
	defb 080h,000h,000h,040h,008h,000h,000h,000h,000h,020h,002h,000h,000h,040h,080h,000h	; b1cc  ...@..... ...@..
	defb 040h,000h,001h,002h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,008h,000h	; b1dc  @...............
	defb 000h,002h,000h,020h,080h,082h,000h,040h,000h,000h,080h,008h,000h,000h,000h,000h	; b1ec  ... ...@........
	defb 084h,000h,000h,000h,000h,000h,004h,001h,000h,001h,000h,000h,000h,040h,000h,000h	; b1fc  .............@..
	defb 030h,000h,000h,000h,000h,080h,001h,010h,000h,008h,000h,000h,000h,000h,020h,001h	; b20c  0............. .
	defb 004h,000h,064h,001h,040h,000h,000h,000h,000h,000h,000h,080h,000h,008h,000h,008h	; b21c  ..d.@...........
	defb 002h,004h,000h,000h,000h,000h,008h,001h,080h,000h,000h,000h,010h,050h,020h,020h	; b22c  .............P  
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; b23c  ................
	defb 000h,000h,000h,000h,010h,060h,083h,004h,038h,0f1h,0c7h,08eh,075h,0cbh,0aeh,05dh	; b24c  .....`..8...u..]
	defb 065h,08bh,02ch,059h,065h,08bh,02ch,059h,0c3h,006h,018h,030h,000h,000h,000h,000h	; b25c  e.,Ye.,Y...0....
	defb 0ffh,0ffh,0ffh,0ffh,002h,002h,002h,002h,002h,002h,002h,002h,0feh,0feh,0feh,0feh	; b26c  ................
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0efh,0efh,0efh,0efh	; b27c              ....
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,0feh,0feh,0feh,0feh	; b28c  ................
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0efh,0efh,0efh,0efh	; b29c              ....
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,0feh,0feh,0feh,0feh	; b2ac  ................
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0ffh,0ffh,0ffh,0ffh	; b2bc              ....
	defb 017h,017h,017h,017h,01eh,01fh,01eh,01fh,01fh,01eh,01fh,01eh,01eh,01fh,01eh,01fh	; b2cc  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,000h,000h,048h	; b2dc  ...............H
	defb 080h,000h,000h,040h,008h,000h,000h,000h,000h,020h,002h,000h,000h,040h,080h,000h	; b2ec  ...@..... ...@..
	defb 040h,000h,001h,002h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,008h,000h	; b2fc  @...............
	defb 000h,002h,000h,020h,080h,082h,000h,040h,000h,000h,080h,008h,000h,000h,000h,000h	; b30c  ... ...@........
	defb 0ffh,0ffh,0ffh,0ffh,080h,000h,000h,001h,088h,009h,050h,011h,088h,088h,015h,051h	; b31c  ..........P....Q
	defb 088h,02bh,0d4h,011h,08ah,029h,014h,051h,091h,0d0h,0e9h,0a1h,080h,000h,000h,001h	; b32c  .+...).Q........
	defb 080h,000h,000h,001h,08ch,044h,04ch,041h,08ah,0a8h,0aah,0a1h,08ah,0a4h,0aah,0a1h	; b33c  .....DLA........
	defb 08ch,0a2h,0eah,0e1h,088h,04ch,0ach,0a1h,080h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh	; b34c  .....L..........
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; b35c  ................
	defb 0bfh,0ffh,0ffh,0ffh,09fh,0ffh,0ffh,0dbh,09fh,0ffh,0ffh,0edh,09fh,0ffh,0ffh,0dbh	; b36c  ................
	defb 09fh,0ffh,0ffh,0ceh,0dfh,0ffh,0ffh,0dbh,05fh,0ffh,0ffh,0ceh,05fh,0ffh,0ffh,0cbh	; b37c  ........_..._...
	defb 05fh,0ffh,0ffh,0cah,05fh,0ffh,0ffh,0c2h,05fh,0ffh,0ffh,0cah,05fh,0ffh,0ffh,0c2h	; b38c  _..._..._..._...
	defb 06fh,0ffh,0ffh,0ceh,03fh,0ffh,0ffh,0c4h,02fh,0ffh,0dfh,0cch,03fh,0ffh,07fh,0c4h	; b39c  o...?.../...?...
	defb 0afh,0f6h,0ebh,0cch,03fh,0ffh,055h,0c5h,02fh,06ah,0abh,0cch,037h,0f5h,055h,044h	; b3ac  ....?.U./j..7.UD
	defb 01fh,0eah,0aah,04ch,017h,0d5h,050h,0d8h,01fh,0aah,0a8h,048h,017h,055h,050h,049h	; b3bc  ...L..P....H.UPI
	defb 01fh,0aah,082h,049h,057h,055h,040h,008h,01eh,0aah,000h,048h,01bh,054h,000h,018h	; b3cc  ...IWU@....H.T..
	defb 01fh,0ffh,0fah,0d0h,01bh,0feh,000h,011h,09fh,0c0h,000h,010h,01ah,000h,000h,014h	; b3dc  ................
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01bh,01bh,01ah	; b3ec  ................
	defb 083h,0ffh,0ffh,0c1h,0ffh,0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ebh,0d7h,0ffh,0ffh,0d5h	; b3fc  ................
	defb 0abh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0ffh,083h,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0c1h	; b40c  ................
	defb 083h,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0c1h,0ffh,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0d5h	; b41c  ................
	defb 0abh,0ffh,0ffh,0ebh,0d7h,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0ffh,083h,0ffh,0ffh,0c1h	; b42c  ................
	defb 083h,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0c1h,0ffh,0ffh,0ffh,0ffh	; b43c  ................
	defb 0abh,0ffh,0ffh,0ebh,0d7h,0ffh,0ffh,0d5h,0abh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0ffh	; b44c  ................
	defb 083h,0ffh,0ffh,0c1h,083h,088h,000h,041h,083h,0c0h,050h,041h,083h,081h,002h,041h	; b45c  .......A..PA...A
	defb 0ffh,0ffh,0ffh,0ffh,0d7h,0ffh,0e0h,055h,0abh,0feh,000h,06bh,0ffh,0e0h,000h,07fh	; b46c  .......U...k....
	defb 017h,01ah,01bh,017h,017h,01ah,01bh,017h,017h,01ah,01bh,017h,017h,01ah,01bh,017h	; b47c  ................
	defb 004h,00ch,0c0h,000h,000h,073h,038h,002h,01fh,08fh,0c7h,0f0h,060h,07fh,0f8h,00ch	; b48c  .....s8.....`...
	defb 09fh,0ffh,0ffh,0f3h,03fh,0ffh,0e7h,0fdh,07fh,0ffh,081h,0feh,0bfh,0fch,000h,03eh	; b49c  ....?..........>
	defb 07fh,000h,000h,002h,0bch,000h,000h,002h,078h,000h,000h,002h,0b8h,000h,000h,002h	; b4ac  ........x.......
	defb 078h,000h,000h,002h,0bdh,055h,055h,056h,07ah,028h,0a2h,08ah,0bch,092h,049h,026h	; b4bc  x....UUVz(....I&
	defb 079h,024h,092h,04ah,0bah,08ah,028h,0a2h,07dh,055h,055h,056h,0b8h,000h,000h,002h	; b4cc  y$.J..(.}UUV....
	defb 078h,000h,000h,002h,0b8h,000h,000h,002h,078h,000h,000h,002h,0b8h,000h,000h,002h	; b4dc  x.......x.......
	defb 078h,000h,000h,002h,0ffh,0ffh,0ffh,0feh,000h,010h,000h,081h,000h,004h,000h,008h	; b4ec  x...............
	defb 010h,000h,000h,000h,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4fc  ................
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; b50c  ................
	defb 004h,000h,002h,000h,000h,080h,001h,000h,000h,001h,000h,000h,000h,003h,080h,048h	; b51c  ...............H
	defb 080h,01fh,0f0h,040h,008h,07eh,0bch,000h,000h,0fdh,0dah,000h,000h,0eah,0a8h,000h	; b52c  ...@.~..........
	defb 040h,0f7h,072h,002h,000h,0eah,0a8h,000h,008h,0fdh,0dah,000h,000h,0eah,0a8h,000h	; b53c  @.r.............
	defb 000h,0f7h,072h,020h,080h,0eah,0a8h,040h,000h,0fdh,0dah,008h,000h,0eah,0a8h,000h	; b54c  ..r ...@........
	defb 084h,0f7h,072h,000h,000h,0eah,0a8h,001h,000h,0fdh,0dah,000h,000h,0eah,0a8h,000h	; b55c  ..r.............
	defb 030h,0f7h,072h,000h,000h,0eah,0a8h,010h,000h,0fdh,0dah,000h,000h,0eah,0a8h,001h	; b56c  0.r.............
	defb 004h,0f7h,072h,001h,040h,0eah,0a8h,080h,000h,0fdh,0dah,000h,000h,0f0h,000h,008h	; b57c  ..r.@...........
	defb 002h,0feh,0aah,000h,000h,000h,000h,001h,080h,000h,000h,000h,010h,050h,020h,020h	; b58c  .............P  
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; b59c  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,003h,080h,048h	; b5ac  ...............H
	defb 080h,01eh,070h,040h,008h,064h,04ch,000h,000h,080h,002h,000h,000h,0e0h,00eh,000h	; b5bc  ..p@.dL.........
	defb 040h,09fh,0f6h,002h,000h,060h,01fh,000h,008h,08fh,0fbh,000h,000h,0c0h,06fh,080h	; b5cc  @....`........o.
	defb 000h,092h,0bbh,080h,080h,0c1h,06fh,080h,000h,0a2h,0bbh,0c8h,001h,0c1h,06fh,0c0h	; b5dc  ......o.......o.
	defb 085h,0b0h,0ddh,0c0h,001h,041h,037h,0e1h,001h,082h,0ddh,0c0h,003h,040h,0b7h,0e0h	; b5ec  .....A7......@..
	defb 032h,081h,06eh,0e0h,003h,060h,09bh,0f0h,002h,080h,06eh,0e0h,003h,000h,09bh,0f1h	; b5fc  2.n..`....n.....
	defb 006h,081h,06eh,0f1h,043h,040h,0bfh,0f0h,001h,084h,05fh,0f0h,001h,001h,037h,0f8h	; b60c  ..n.C@...._...7.
	defb 001h,0a2h,05dh,0f8h,000h,0c1h,03fh,0f9h,080h,090h,0dbh,0fch,010h,045h,06fh,0fch	; b61c  ..]...?......Eo.
	defb 01ah,01ah,01ah,01ah,01ah,01bh,01ah,01ah,01ah,01bh,01ah,01ah,01ah,01bh,01ah,01ah	; b62c  ................
	defb 004h,000h,002h,000h,000h,080h,001h,000h,000h,00fh,0f0h,000h,000h,07fh,0feh,008h	; b63c  ................
	defb 081h,0fdh,057h,080h,00bh,0feh,0eeh,0c0h,007h,0d5h,055h,060h,00fh,0bbh,0bbh,0b0h	; b64c  ..W.......U`....
	defb 05fh,055h,055h,05ah,01eh,0eeh,0eeh,0e8h,03fh,055h,055h,05ch,03fh,0bbh,0bbh,0bch	; b65c  _UUZ....?UU\?...
	defb 03dh,055h,055h,054h,07eh,0eeh,0eeh,0eeh,07dh,055h,055h,056h,07fh,0ffh,0ffh,0feh	; b66c  =UUT~...}UUV....
	defb 074h,000h,020h,002h,070h,0b0h,001h,002h,070h,001h,000h,042h,07fh,0ffh,0ffh,0feh	; b67c  t. .p...p..B....
	defb 07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0fch,03fh,0ffh,0ffh,0fch,03fh,0ffh,0ffh,0fdh	; b68c  ........?...?...
	defb 01fh,0ffh,0ffh,0f9h,05fh,0ffh,0ffh,0f8h,00fh,0ffh,0ffh,0f0h,007h,0ffh,0ffh,0e4h	; b69c  ...._...........
	defb 00fh,0ffh,0ffh,0e0h,007h,0ffh,0ffh,0e9h,08fh,0ffh,0ffh,0e0h,017h,0ffh,0ffh,0e8h	; b6ac  ................
	defb 01ah,01ah,01ah,01ah,01ah,01bh,01bh,01bh,01ah,01bh,01bh,01bh,01ah,01bh,01bh,01ah	; b6bc  ................
	defb 000h,001h,080h,000h,010h,062h,0c3h,004h,038h,0f4h,067h,08eh,075h,0c8h,03eh,05dh	; b6cc  .....b..8.g.u.>]
	defb 065h,090h,01ch,059h,065h,0e0h,00fh,059h,0c3h,080h,083h,0f0h,00eh,020h,0a0h,0f8h	; b6dc  e..Ye..Y..... ..
	defb 0f0h,02ah,084h,01fh,040h,020h,0a4h,006h,080h,0a4h,0a4h,002h,001h,05bh,058h,001h	; b6ec  .*..@ .......[X.
	defb 000h,000h,000h,001h,004h,099h,0ddh,001h,007h,0a4h,099h,001h,004h,0a4h,091h,001h	; b6fc  ................
	defb 004h,098h,09dh,0c1h,000h,000h,000h,001h,0b3h,05dh,09eh,09bh,000h,000h,000h,001h	; b70c  .........]......
	defb 029h,029h,029h,029h,0abh,0abh,0abh,0abh,0efh,0efh,0efh,0efh,0ffh,0ffh,0ffh,0ffh	; b71c  ))))............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0d7h,0ffh,0ffh,0ebh	; b72c  ................
	defb 0abh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0ffh,083h,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0c1h	; b73c  ................
	defb 017h,012h,01ch,017h,012h,012h,012h,01ch,012h,012h,012h,012h,017h,01bh,01bh,017h	; b74c  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,000h,000h,048h	; b75c  ...............H
	defb 080h,000h,000h,040h,008h,000h,000h,000h,000h,020h,002h,000h,0ffh,0ffh,0ffh,0ffh	; b76c  ...@..... ......
	defb 080h,000h,000h,001h,080h,020h,010h,001h,092h,020h,010h,011h,08ch,031h,09ah,091h	; b77c  ..... ... ...1..
	defb 081h,034h,018h,019h,081h,034h,019h,019h,091h,0b6h,019h,099h,09bh,0b6h,03bh,099h	; b78c  .4...4........;.
	defb 08eh,0dbh,0eeh,0f1h,080h,000h,000h,001h,080h,000h,000h,001h,084h,0cah,0ech,091h	; b79c  ................
	defb 08ah,0aeh,0cah,0a9h,08eh,0cah,08ch,0b9h,08ah,0aah,0eah,0a9h,080h,000h,000h,001h	; b7ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,040h,000h,000h,000h,000h,000h,000h,080h,000h,008h,000h,008h	; b7bc  ....@...........
	defb 002h,004h,000h,000h,000h,000h,008h,001h,080h,000h,000h,000h,010h,050h,020h,020h	; b7cc  .............P  
	defb 01ah,01ah,01ah,01ah,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01ah,01ah,01ah,01ah	; b7dc  ................
	defb 001h,0f0h,00fh,080h,00eh,00fh,0f0h,070h,031h,0ffh,0ffh,08ch,04fh,0ffh,0ffh,0f2h	; b7ec  .......p1...O...
	defb 0bfh,0ffh,0ffh,0fdh,03fh,0fch,001h,0fdh,07fh,0c0h,000h,00eh,07eh,000h,000h,002h	; b7fc  ....?.......~...
	defb 038h,000h,000h,004h,058h,000h,000h,009h,0bch,000h,000h,00ah,0feh,000h,000h,005h	; b80c  8...X...........
	defb 07eh,000h,000h,002h,0bfh,055h,055h,056h,07ah,088h,0a8h,08ah,0bch,052h,045h,026h	; b81c  ~....UUVz....RE&
	defb 079h,025h,012h,052h,0bah,088h,0a8h,08ah,07dh,055h,055h,056h,0b8h,000h,000h,002h	; b82c  y%.R....}UUV....
	defb 078h,000h,000h,002h,0b8h,000h,000h,002h,078h,000h,000h,002h,0b8h,000h,000h,002h	; b83c  x.......x.......
	defb 078h,000h,000h,002h,0ffh,0ffh,0ffh,0feh,000h,000h,004h,001h,000h,004h,010h,000h	; b84c  x...............
	defb 000h,040h,000h,040h,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b85c  .@.@............
	defb 017h,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01fh,01fh,01fh,01fh,01eh,01eh,01eh,01eh	; b86c  ................
	defb 000h,001h,080h,000h,010h,066h,063h,004h,038h,0f9h,09fh,08eh,075h,0e7h,0e6h,05dh	; b87c  .....fc.8...u..]
	defb 065h,0dfh,0dah,059h,065h,0dfh,0b9h,059h,0c3h,0bdh,055h,030h,000h,0beh,0edh,000h	; b88c  e..Ye..Y..U0....
	defb 0ffh,0bdh,055h,0ffh,002h,0ddh,0bah,002h,002h,02ah,0d4h,002h,0feh,0edh,076h,0feh	; b89c  ..U......*....v.
	defb 020h,05eh,0d2h,020h,020h,05fh,0bah,020h,020h,05fh,052h,020h,0efh,0deh,0ebh,0efh	; b8ac   ^.  _.  _R ....
	defb 002h,05dh,052h,002h,002h,05dh,0bah,002h,002h,05eh,0d2h,002h,0feh,0ddh,06ah,0feh	; b8bc  .]R..]...^....j.
	defb 020h,05eh,0d2h,020h,020h,05dh,0bah,020h,020h,05dh,052h,020h,0efh,0deh,0ebh,0efh	; b8cc   ^.  ].  ]R ....
	defb 002h,05dh,052h,002h,002h,05dh,0bah,002h,002h,05eh,0d2h,002h,0feh,0ddh,06ah,0feh	; b8dc  .]R..]...^....j.
	defb 020h,040h,002h,020h,020h,07fh,0feh,020h,020h,020h,020h,020h,0ffh,0ffh,0ffh,0ffh	; b8ec   @.  ..     ....
	defb 017h,017h,017h,017h,01eh,01eh,01fh,01fh,01fh,01eh,01fh,01eh,01eh,01eh,01fh,01fh	; b8fc  ................
	defb 000h,01eh,07eh,000h,01eh,063h,083h,09ch,033h,080h,0e8h,0e2h,021h,02ah,054h,095h	; b90c  ..~..c..3...!*T.
	defb 040h,05fh,07ah,0abh,05eh,031h,0e4h,01fh,0f1h,061h,0e2h,066h,040h,004h,0c2h,083h	; b91c  @_z.^1...a.f@...
	defb 084h,07ah,0f8h,013h,08ah,07fh,0d6h,029h,096h,0ffh,0e2h,055h,08ch,0ceh,0f7h,029h	; b92c  .z.....)...U...)
	defb 09ch,0d4h,04fh,035h,0ach,0e2h,0ach,0b9h,09dh,099h,09ch,0bbh,0bfh,0f2h,0dfh,0ffh	; b93c  ..O5............
	defb 07bh,00ch,0fah,076h,032h,007h,07ah,002h,002h,004h,072h,002h,0feh,0ffh,03eh,0feh	; b94c  {..v2.z...r...>.
	defb 020h,02eh,0b0h,020h,020h,02ah,030h,020h,020h,07fh,0feh,020h,0efh,0c0h,00bh,0efh	; b95c   ..  *0  .. ....
	defb 002h,06bh,0ffh,002h,002h,040h,09fh,002h,002h,050h,02bh,002h,0feh,0c0h,09fh,0feh	; b96c  .k...@...P+.....
	defb 020h,050h,02bh,0a0h,020h,040h,09fh,0a0h,020h,050h,03bh,0a0h,0ffh,0e8h,057h,0ffh	; b97c   P+. @.. P;...W.
	defb 012h,012h,012h,012h,012h,01ah,01ah,012h,01fh,01eh,01bh,01eh,01eh,01fh,01eh,01fh	; b98c  ................
	defb 00fh,0ffh,0ffh,0e0h,007h,0ffh,0ffh,0e0h,00fh,0ffh,0ffh,0e8h,007h,0ffh,0ffh,0e4h	; b99c  ................
	defb 08fh,0ffh,0ffh,0e8h,007h,0ffh,0ffh,0e0h,00fh,0ffh,0ffh,0e0h,007h,0ffh,0ffh,0e8h	; b9ac  ................
	defb 04fh,0ffh,0ffh,0e2h,007h,0ffh,0ffh,0e0h,00fh,0ffh,0ffh,0e8h,007h,0ffh,0ffh,0e0h	; b9bc  O...............
	defb 00fh,0ffh,0ffh,0e8h,087h,0ffh,0ffh,0e0h,00fh,0ffh,0ffh,0e8h,007h,0ffh,0ffh,0e0h	; b9cc  ................
	defb 08fh,0ffh,0ffh,0a0h,007h,0ffh,0fdh,069h,00fh,0ffh,0fah,0a0h,007h,0ffh,0f5h,068h	; b9dc  .......i.......h
	defb 02fh,0ffh,0fah,0a0h,007h,0ffh,0d5h,060h,00fh,0feh,0aah,0a8h,007h,0fdh,055h,069h	; b9ec  /......`......Ui
	defb 00fh,0feh,0aah,0a1h,047h,0fdh,055h,060h,00fh,000h,000h,028h,007h,0b8h,080h,024h	; b9fc  ....G.U`...(...$
	defb 00fh,000h,022h,028h,007h,0ffh,0ffh,0e1h,08fh,0fdh,000h,020h,017h,0a0h,000h,028h	; ba0c  .."(....... ...(
	defb 01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01ah,01bh,01ah	; ba1c  ................
	defb 000h,001h,0c0h,000h,010h,066h,073h,004h,038h,0f8h,01fh,08eh,075h,0e0h,006h,05dh	; ba2c  .....fs.8...u..]
	defb 065h,0c0h,003h,059h,065h,080h,001h,059h,0c3h,090h,009h,0f0h,00fh,014h,028h,0f8h	; ba3c  e..Ye..Y......(.
	defb 0f0h,051h,0aah,01fh,040h,014h,029h,006h,080h,054h,0a9h,002h,001h,0abh,056h,001h	; ba4c  .Q..@.)..T....V.
	defb 000h,000h,000h,001h,06fh,0f5h,072h,0bdh,05dh,02bh,06dh,0e9h,068h,0afh,077h,0e9h	; ba5c  ....o.r.]+m.h.w.
	defb 05fh,0aah,0adh,0a9h,000h,000h,000h,001h,0b3h,05dh,09eh,09bh,000h,000h,000h,001h	; ba6c  _........]......
	defb 001h,001h,001h,001h,0abh,0abh,0abh,0abh,0efh,0efh,0efh,0efh,0ffh,0ffh,0ffh,0ffh	; ba7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0d7h,0ffh,0ffh,0ebh	; ba8c  ................
	defb 0abh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0ffh,083h,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0c1h	; ba9c  ................
	defb 017h,01bh,01ah,017h,01bh,01bh,01bh,01ah,01bh,01bh,01bh,01bh,017h,01bh,01bh,017h	; baac  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,000h,000h,048h	; babc  ...............H
	defb 080h,000h,000h,040h,008h,000h,000h,000h,000h,020h,002h,000h,000h,040h,080h,000h	; bacc  ...@..... ...@..
	defb 040h,000h,001h,002h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,008h,000h	; badc  @...............
	defb 000h,002h,000h,020h,080h,082h,000h,040h,000h,000h,080h,008h,000h,000h,000h,000h	; baec  ... ...@........
	defb 0ffh,0ffh,0ffh,0ffh,080h,000h,000h,001h,08ah,001h,000h,009h,080h,009h,004h,009h	; bafc  ................
	defb 080h,081h,014h,049h,090h,089h,045h,049h,090h,0a9h,045h,049h,08fh,056h,03ah,0b1h	; bb0c  ...I..EI..EI.V:.
	defb 080h,000h,000h,001h,080h,000h,000h,001h,082h,0bbh,025h,001h,083h,0b2h,057h,001h	; bb1c  ..........%...W.
	defb 082h,0a1h,057h,001h,082h,0bbh,025h,001h,080h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh	; bb2c  ..W...%.........
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; bb3c  ................
	defb 000h,000h,000h,000h,000h,040h,042h,022h,00ah,045h,042h,002h,0a8h,042h,04ah,02ah	; bb4c  .....@B".EB..BJ*
	defb 00ah,050h,04ah,08ah,08ah,050h,04ah,08ah,075h,08fh,0b5h,074h,000h,000h,000h,000h	; bb5c  .PJ..PJ.u..t....
	defb 0ffh,0ffh,0ffh,0ffh,055h,055h,055h,055h,022h,022h,022h,022h,044h,044h,044h,044h	; bb6c  ....UUUU""""DDDD
	defb 088h,088h,088h,088h,015h,015h,015h,015h,0a2h,0a2h,0a2h,0a2h,044h,044h,044h,044h	; bb7c  ............DDDD
	defb 088h,088h,088h,088h,055h,055h,055h,055h,022h,022h,022h,022h,044h,044h,044h,044h	; bb8c  ....UUUU""""DDDD
	defb 088h,088h,088h,088h,015h,015h,015h,015h,0a2h,0a2h,0a2h,0a2h,044h,044h,044h,044h	; bb9c  ............DDDD
	defb 088h,088h,088h,088h,055h,055h,055h,055h,022h,022h,022h,022h,044h,044h,044h,044h	; bbac  ....UUUU""""DDDD
	defb 088h,088h,088h,088h,015h,015h,015h,015h,0a2h,0a2h,0a2h,0a2h,0ffh,0ffh,0ffh,0ffh	; bbbc  ................
	defb 018h,018h,018h,018h,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh	; bbcc  ................
	defb 000h,001h,000h,000h,000h,041h,002h,022h,00ah,042h,082h,002h,0a8h,044h,04ah,02ah	; bbdc  .....A.".B...DJ*
	defb 00ah,059h,03ah,08ah,08ah,061h,00ah,08ah,075h,0c9h,027h,074h,003h,00ah,0a1h,080h	; bbec  .Y:..a..u.'t....
	defb 0fch,048h,048h,07fh,058h,011h,031h,015h,035h,063h,089h,00eh,062h,08fh,0e3h,046h	; bbfc  .HH.X.1.5c..b..F
	defb 0c1h,03fh,0f8h,08ah,05ah,07fh,0feh,013h,084h,0ffh,0ffh,061h,095h,0ffh,0ffh,095h	; bc0c  .?..Z......a....
	defb 0a1h,0ffh,0ffh,0a1h,0a3h,0ffh,0ffh,0ddh,0abh,0ffh,0ffh,0c1h,083h,0ffh,0ffh,0c9h	; bc1c  ................
	defb 0b3h,0ffh,0ffh,0d5h,08bh,0ffh,0ffh,0d1h,0b3h,0ffh,0ffh,0c9h,08bh,0ffh,0ffh,0d1h	; bc2c  ................
	defb 08bh,0ffh,0ffh,0cdh,093h,0ffh,0ffh,0c1h,081h,0ffh,0ffh,091h,091h,0ffh,0ffh,0a1h	; bc3c  ................
	defb 0cch,0ffh,0ffh,01bh,042h,07fh,0feh,003h,0ech,07fh,0feh,046h,0e2h,07fh,0feh,037h	; bc4c  ....B......F...7
	defb 018h,018h,018h,018h,018h,018h,018h,018h,018h,01bh,01bh,018h,018h,018h,018h,018h	; bc5c  ................
	defb 0f8h,000h,000h,000h,0e8h,000h,000h,001h,0f8h,000h,000h,000h,0f8h,000h,000h,00fh	; bc6c  ................
	defb 0f8h,000h,000h,075h,0e8h,000h,003h,0a8h,0f8h,000h,00dh,040h,0d8h,000h,03fh,080h	; bc7c  ...u.......@..?.
	defb 0f8h,000h,07eh,0ffh,0e8h,000h,0f4h,000h,0f8h,001h,0e8h,000h,0f8h,003h,0feh,0aah	; bc8c  ..~.............
	defb 0d8h,007h,0a0h,000h,0f8h,00fh,052h,044h,0e8h,01fh,080h,000h,0f8h,03fh,0f5h,055h	; bc9c  ......RD.....?.U
	defb 0f8h,07eh,080h,000h,0e8h,07dh,000h,000h,0f8h,0fah,000h,000h,0d9h,0ffh,0aah,0aah	; bcac  .~...}..........
	defb 0f9h,0f4h,000h,000h,0ebh,0e8h,091h,008h,0fbh,0f0h,000h,000h,0f7h,0fdh,055h,055h	; bcbc  ..............UU
	defb 0f7h,0d0h,000h,000h,0efh,0a0h,000h,000h,0efh,0d0h,000h,000h,0efh,0fah,0aah,0aah	; bccc  ................
	defb 0dfh,040h,000h,000h,0dfh,084h,044h,010h,0ffh,040h,000h,000h,0ffh,0ffh,0ffh,0ffh	; bcdc  .@....D..@......
	defb 01bh,01bh,01bh,01bh,01ah,01ah,018h,018h,016h,018h,018h,018h,018h,018h,018h,018h	; bcec  ................
	defb 0aah,08ah,0aah,0aah,057h,0d5h,076h,059h,0abh,0abh,0eah,0bah,075h,0ffh,0f7h,0ddh	; bcfc  ....W.vY....u...
	defb 0bfh,08ch,03eh,0feh,0ffh,019h,015h,067h,0aeh,028h,0aah,0cah,054h,059h,055h,055h	; bd0c  ..>....g.(..TYUU
	defb 0feh,02ah,0abh,0ffh,016h,05dh,057h,0dch,0aah,0afh,0ffh,0c8h,057h,07ch,017h,019h	; bd1c  .*...]W.....W|..
	defb 0aeh,0a8h,0aah,03ah,057h,05dh,056h,059h,0bfh,0ffh,0aah,0aah,058h,071h,097h,05dh	; bd2c  ...:W]VY....Xq.]
	defb 0f2h,0a2h,0afh,0ffh,015h,065h,0d7h,017h,0bah,0abh,0feh,02ah,05fh,0ffh,01fh,096h	; bd3c  .....e.....*_...
	defb 0bch,00ah,02ch,0aeh,0f8h,056h,079h,0ffh,0aah,0aeh,0bah,0b8h,05fh,0fch,059h,051h	; bd4c  ..,..Vy....._.YQ
	defb 0b8h,0c0h,0bah,0f2h,075h,055h,07dh,075h,0b2h,0ffh,0f7h,0fah,075h,040h,067h,01dh	; bd5c  ....uU}u....u@g.
	defb 0ffh,0c2h,0aah,02fh,005h,095h,066h,05ch,0aah,0aah,0eah,028h,055h,0d7h,077h,05ch	; bd6c  .../..f\...(U.w\
	defb 01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah	; bd7c  ................
	defb 0aah,0abh,0eah,0aah,057h,0dch,0b6h,059h,0abh,0b9h,05ah,0bah,075h,0f4h,0ffh,0ddh	; bd8c  ....W..Y..Z.u...
	defb 0bfh,027h,0a6h,0feh,0ffh,06bh,0efh,067h,0aeh,0d7h,0e6h,0cah,055h,04fh,0fah,055h	; bd9c  .'...k.g....UO.U
	defb 0ffh,0dfh,077h,0ffh,016h,07eh,01bh,0dch,0aah,0e7h,0e7h,008h,057h,057h,066h,019h	; bdac  ..w..~......WWf.
	defb 0aeh,0cfh,06ah,0bah,057h,05fh,077h,059h,0bfh,0ech,01ah,0aah,058h,05fh,0f7h,05dh	; bdbc  ..j.W_wY....X_.]
	defb 0f2h,0ffh,07fh,0ffh,015h,0cfh,072h,017h,0bah,0dfh,076h,02ah,05fh,0cch,01ah,096h	; bdcc  ......r...v*_...
	defb 0bch,05fh,0f7h,0aeh,0f8h,06fh,07bh,0ffh,0aah,0dfh,077h,0b8h,05fh,0ffh,0ffh,0d1h	; bddc  ._...o{...w._...
	defb 0b8h,0c0h,0aeh,0f2h,075h,085h,057h,075h,0b2h,08ah,0eeh,0fah,075h,0d5h,0ffh,09dh	; bdec  ....u.Wu....u...
	defb 0ffh,0ffh,0ffh,02fh,005h,095h,066h,05ch,0aah,0aah,0eah,028h,055h,0d7h,077h,05ch	; bdfc  .../..f\...(U.w\
	defb 01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah	; be0c  ................
	defb 0aah,08ah,0aah,0aah,057h,0d5h,076h,059h,0abh,0afh,0eah,0bah,075h,0ffh,0ffh,05dh	; be1c  ....W.vY....u..]
	defb 0bfh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0e7h,0afh,0ffh,0ffh,0cah,05fh,0ffh,07bh,0f5h	; be2c  ............_.{.
	defb 0ffh,0eeh,0f7h,0ffh,03fh,0deh,073h,0fch,0bfh,0ceh,0f7h,0f8h,07fh,0deh,073h,0ddh	; be3c  ....?.s.......s.
	defb 0ffh,0ceh,0f7h,0beh,07fh,0deh,073h,09dh,0ffh,0ceh,0f7h,0beh,0fdh,0deh,073h,09fh	; be4c  ......s.......s.
	defb 0fbh,0ceh,0f7h,0bfh,0f1h,018h,042h,013h,0fbh,0deh,0f7h,0beh,0fbh,0deh,0f7h,0bfh	; be5c  ......B.........
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,07fh,0ffh,0ffh,0fdh	; be6c  ................
	defb 0bfh,0ffh,0ffh,0fah,07fh,0ffh,0ffh,0fdh,0bfh,0ffh,0ffh,0fah,07fh,0ffh,0ffh,0fdh	; be7c  ................
	defb 0ffh,0ffh,0ffh,0f7h,00fh,0ffh,0ffh,0fch,0afh,0ffh,0ffh,0e8h,05fh,0ffh,0ffh,0f4h	; be8c  ............_...
	defb 01ah,01bh,01ah,01bh,01ah,017h,017h,01ah,017h,017h,017h,017h,01bh,01bh,01bh,01ah	; be9c  ................
	defb 000h,0b3h,0d6h,000h,000h,06ch,03bh,022h,00ah,053h,0cdh,002h,0a8h,0afh,0f6h,02ah	; beac  .....l;".S.....*
	defb 00ah,0deh,0bbh,08ah,08ah,05eh,0bah,08ah,075h,0b9h,0cdh,074h,000h,0beh,0b5h,000h	; bebc  .....^..u..t....
	defb 0ffh,0b9h,0cdh,0ffh,055h,0beh,0b5h,055h,022h,0beh,0b5h,022h,044h,059h,04ah,044h	; becc  ....U..U".."DYJD
	defb 088h,05eh,0bah,088h,015h,0deh,0b3h,015h,0a2h,0bdh,0cdh,0a2h,044h,0beh,0b5h,044h	; bedc  .^..........D..D
	defb 088h,0b9h,0c9h,088h,055h,0beh,0b5h,055h,022h,0beh,0b5h,022h,044h,0b9h,049h,044h	; beec  ....U..U".."D.ID
	defb 088h,0beh,0b5h,088h,015h,0beh,0b5h,015h,0a2h,0b9h,0c9h,0a2h,044h,0beh,0bdh,044h	; befc  ............D..D
	defb 088h,0b9h,0c9h,088h,055h,0beh,0b5h,055h,022h,0beh,0b5h,022h,044h,0bfh,049h,044h	; bf0c  ....U..U".."D.ID
	defb 088h,080h,001h,088h,015h,0ffh,0ffh,015h,0a2h,022h,022h,0a2h,0ffh,0ffh,0ffh,0ffh	; bf1c  ........."".....
	defb 018h,01ah,01ah,018h,01ah,01ah,01ah,01bh,01bh,01ah,01ah,01ah,01ah,01ah,01ah,01bh	; bf2c  ................
	defb 0d8h,0ffh,0ffh,023h,085h,0ffh,0ffh,0a1h,0a5h,0ffh,0ffh,09dh,085h,0ffh,0ffh,0a1h	; bf3c  ...#............
	defb 099h,0ffh,0ffh,0a1h,085h,0ffh,0ffh,099h,0b9h,0ffh,0ffh,081h,085h,0ffh,0ffh,091h	; bf4c  ................
	defb 0a5h,0ffh,0ffh,0a1h,0a5h,0ffh,0ffh,0a9h,089h,0ffh,0ffh,0a1h,081h,0ffh,0ffh,09dh	; bf5c  ................
	defb 0b9h,0ffh,0ffh,0a1h,085h,0ffh,0ffh,095h,099h,0ffh,0ffh,0a1h,085h,0ffh,0ffh,099h	; bf6c  ................
	defb 095h,0ffh,0ffh,081h,085h,0ffh,0ffh,0a1h,0a9h,0ffh,0ffh,09dh,085h,0ffh,0ffh,0a1h	; bf7c  ................
	defb 0b9h,0ffh,0feh,099h,085h,0ffh,0fdh,0a1h,095h,0ffh,0fah,0a5h,081h,0ffh,0d5h,0a1h	; bf8c  ................
	defb 095h,0ffh,0aah,095h,085h,0ffh,0ffh,0a1h,085h,0c1h,000h,09dh,099h,0ech,021h,0a1h	; bf9c  ..............!.
	defb 085h,0c0h,008h,0a1h,0b9h,0ffh,0ffh,099h,081h,0ffh,040h,081h,0ffh,0e8h,000h,0ffh	; bfac  ..........@.....
	defb 018h,01bh,01bh,018h,018h,01bh,01bh,018h,018h,01bh,01bh,018h,018h,01ah,01bh,018h	; bfbc  ................
	defb 040h,000h,000h,001h,0c0h,000h,000h,001h,080h,000h,000h,001h,0f8h,000h,000h,001h	; bfcc  @...............
	defb 0ffh,000h,000h,001h,07fh,0e0h,000h,001h,0afh,0f8h,000h,001h,05fh,0feh,000h,001h	; bfdc  ............_...
	defb 0f5h,0ffh,000h,001h,00bh,0ffh,080h,001h,005h,07fh,0c0h,001h,0bfh,0ffh,0e0h,001h	; bfec  ................
	defb 005h,05fh,0f0h,000h,026h,0efh,0f8h,001h,001h,057h,0fch,000h,05fh,0ffh,0feh,001h	; bffc  ._..&....W.._...
	defb 000h,055h,0ffh,000h,000h,0aah,0ffh,001h,000h,055h,0ffh,081h,0afh,0ffh,0ffh,0c1h	; c00c  .U.......U......
	defb 000h,015h,07fh,0c0h,021h,03bh,0bfh,0e1h,000h,015h,05fh,0e0h,057h,0ffh,0ffh,0f1h	; c01c  ....!;...._.W...
	defb 000h,015h,05fh,0f0h,000h,00ah,0afh,0f9h,000h,015h,05fh,0f9h,0afh,0ffh,0ffh,0f9h	; c02c  .._......._.....
	defb 000h,005h,057h,0fch,010h,04eh,0efh,0fdh,000h,005h,057h,0ffh,0ffh,0ffh,0ffh,0ffh	; c03c  ..W..N....W.....
	defb 01bh,01bh,01bh,01bh,01dh,01dh,01ah,01ah,01dh,01dh,01dh,016h,01dh,01dh,01dh,01dh	; c04c  ................
	defb 080h,002h,080h,002h,040h,005h,060h,005h,0e0h,00bh,0f0h,00ah,070h,01fh,0f8h,00dh	; c05c  ....@.`.....p...
	defb 0b8h,00ch,038h,01eh,0f8h,019h,01ch,017h,0bch,028h,0ach,02ah,05ch,059h,05eh,015h	; c06c  ..8......(.*\Y^.
	defb 0feh,02ah,0aeh,07fh,01eh,05dh,056h,05ch,0aeh,0afh,0ffh,0c8h,057h,07ch,017h,0b9h	; c07c  .*...]V\....W|..
	defb 0afh,028h,0abh,09ah,05fh,09dh,057h,0d9h,0bfh,09fh,0afh,0cah,05fh,0b1h,097h,0ddh	; c08c  .(.._.W....._...
	defb 0f7h,022h,0abh,09fh,018h,065h,0dch,037h,0bah,0abh,0ffh,0eah,05fh,0ffh,01fh,096h	; c09c  ."...e.7...._...
	defb 0bch,00ah,02ch,0aeh,0f8h,056h,079h,0ffh,0aah,0aeh,0bah,0b8h,05fh,0fch,059h,051h	; c0ac  ..,..Vy....._.YQ
	defb 0b8h,0c0h,0bah,0f2h,075h,055h,07dh,075h,0b2h,0ffh,0f7h,0fah,075h,040h,067h,01dh	; c0bc  ....uU}u....u@g.
	defb 0ffh,0c2h,0aah,02fh,005h,095h,066h,05ch,0aah,0aah,0eah,028h,055h,0d7h,077h,05ch	; c0cc  .../..f\...(U.w\
	defb 01bh,01bh,01bh,01bh,01ah,01ah,01ah,01ah,01ah,01bh,01ah,01bh,01bh,01ah,01bh,01ah	; c0dc  ................
	defb 0aah,0fah,0bfh,0aah,057h,0d5h,055h,059h,0abh,09bh,0b3h,0bah,075h,08eh,0f7h,0ddh	; c0ec  ....W.UY....u...
	defb 0bfh,09fh,0e3h,0feh,0ffh,0c9h,027h,067h,0afh,0e1h,00fh,0cah,055h,00fh,0e1h,0d5h	; c0fc  ......'g....U...
	defb 0ffh,027h,049h,0ffh,017h,0ebh,0ffh,09ch,0aah,0bch,01fh,088h,057h,071h,057h,019h	; c10c  .'I.........WqW.
	defb 0aeh,0a2h,00bh,03ah,057h,064h,0f7h,0d9h,0bfh,0c9h,0abh,0aah,058h,041h,0d5h,0ddh	; c11c  ...:Wd......XA..
	defb 0f2h,0c3h,0abh,0ffh,015h,051h,055h,0d7h,0bah,0c3h,0abh,0eah,05fh,0d0h,0d5h,0d6h	; c12c  .....QU....._...
	defb 0bch,06ah,00bh,0eeh,0f8h,077h,057h,0ffh,0aah,0fbh,0efh,0b8h,05fh,0cdh,05dh,0d1h	; c13c  .j...wW....._.].
	defb 0bbh,017h,0fah,0f2h,076h,02fh,0f9h,075h,0b6h,05fh,0f8h,0bah,074h,0b8h,06dh,07dh	; c14c  ....v/.u._..t.m}
	defb 0fdh,07ah,0a4h,0bfh,018h,0f5h,066h,05ch,0b3h,0eah,0ebh,0aeh,05fh,0d7h,075h,0ffh	; c15c  .z....f\...._.u.
	defb 01ah,01ah,01ah,01bh,01bh,01bh,01ah,01ah,01ah,01ah,01ah,01bh,01bh,01ah,01bh,01ah	; c16c  ................
	defb 0bfh,0ffh,0ffh,0fah,05fh,0ffh,0ffh,0f9h,0bfh,0ffh,0ffh,0fah,07fh,0ffh,0ffh,0fdh	; c17c  ...._...........
	defb 0bfh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0fah,07fh,0ffh,0ffh,0fdh	; c18c  ................
	defb 0ffh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0fch,0bfh,0ffh,0ffh,0f8h,05fh,0ffh,0ffh,0f9h	; c19c  ...._......._...
	defb 0bfh,0ffh,0ffh,0fah,07fh,0ffh,0ffh,0f9h,0bfh,0ffh,0ffh,0fah,07fh,0ffh,0ffh,0fdh	; c1ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0e9h,05fh,0ffh,0ffh,05ah	; c1bc  ...._......._..Z
	defb 0bfh,0ffh,0feh,0adh,0ffh,0ffh,0f5h,05fh,0bfh,0ffh,0eah,0a8h,05fh,0ffh,0d5h,059h	; c1cc  ......._...._..Y
	defb 0bfh,0ffh,0aah,0aah,07fh,0fdh,055h,05dh,0bfh,0ffh,0ffh,0fah,07fh,0b7h,0ddh,05dh	; c1dc  ......U].......]
	defb 0feh,0dah,0aah,02fh,01fh,0ffh,0f5h,05ch,0bfh,0ffh,080h,000h,05fh,0a0h,000h,004h	; c1ec  .../...\...._...
	defb 01ah,01bh,01bh,01bh,01ah,01bh,01bh,01bh,01ah,01bh,01bh,01bh,01ah,01bh,01bh,01bh	; c1fc  ................
	defb 0bfh,0fah,0aah,0abh,0ebh,0afh,077h,077h,0d5h,0d7h,0ddh,0ddh,0aah,0eah,0b6h,0b7h	; c20c  ......ww........
	defb 0d5h,063h,0ddh,0ddh,0aah,0a1h,076h,077h,055h,051h,0adh,0adh,0aah,0b1h,0f7h,077h	; c21c  .c....vwUQ.....w
	defb 055h,050h,0aah,0abh,0aah,0b0h,0f7h,077h,055h,050h,0ddh,0ddh,0aah,0b0h,0b6h,0b7h	; c22c  UP.....wUP......
	defb 055h,061h,0ddh,0ddh,0aah,0a1h,076h,077h,055h,061h,0adh,0adh,0aah,0c3h,077h,077h	; c23c  Ua....vwUa....ww
	defb 055h,07eh,0aah,0abh,0aah,0abh,077h,077h,055h,075h,0ddh,0ddh,0aah,0abh,0b6h,0b7h	; c24c  U~....wwUu......
	defb 055h,055h,0ddh,0ddh,0aah,0bah,0f6h,077h,055h,050h,0adh,0adh,0aah,0b0h,0f7h,077h	; c25c  UU.....wUP.....w
	defb 015h,050h,0aah,0abh,02ah,0b0h,0f7h,077h,015h,050h,0ddh,0ddh,00ah,0b0h,0b6h,0b7h	; c26c  .P..*..w.P......
	defb 015h,050h,0ddh,0ddh,00ah,0b0h,0f6h,077h,005h,050h,0adh,0adh,002h,0b0h,0f7h,077h	; c27c  .P.....w.P.....w
	defb 01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah	; c28c  ................
	defb 0aah,0aah,0aah,0abh,0f7h,077h,077h,077h,0ddh,0ddh,0ddh,0ddh,0b6h,0b6h,0b6h,0b7h	; c29c  .....www........
	defb 0ddh,0ddh,0ddh,0ddh,0f6h,076h,076h,077h,0adh,0adh,0adh,0adh,0f7h,077h,077h,077h	; c2ac  .....vvw.....www
	defb 0aah,0aah,0aah,0abh,0f7h,077h,077h,077h,0ddh,0ddh,0ddh,0ddh,0b6h,0b6h,0b6h,0b7h	; c2bc  .....www........
	defb 0ddh,0ddh,0ddh,0ddh,0f6h,076h,076h,077h,0adh,0adh,0adh,0adh,0f7h,077h,077h,077h	; c2cc  .....vvw.....www
	defb 0aah,0aah,0aah,0abh,0f7h,077h,077h,077h,0ddh,0ddh,0ddh,0ddh,0b6h,0b6h,0b6h,0b7h	; c2dc  .....www........
	defb 0ddh,0ddh,0ddh,0ddh,0f6h,076h,076h,077h,0adh,0adh,0adh,0adh,0f7h,077h,077h,077h	; c2ec  .....vvw.....www
	defb 0aah,0aah,0aah,0abh,0f7h,077h,077h,077h,0ddh,0ddh,0ddh,0ddh,0b6h,0b6h,0b6h,0b7h	; c2fc  .....www........
	defb 0ddh,0ddh,0ddh,0ddh,0f6h,076h,076h,077h,0adh,0adh,0adh,0adh,0f7h,077h,077h,077h	; c30c  .....vvw.....www
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah	; c31c  ................
	defb 000h,000h,000h,000h,000h,040h,002h,022h,00ah,041h,082h,002h,0a8h,043h,0c2h,02ah	; c32c  .....@.".A...C.*
	defb 00ah,046h,062h,08ah,08ah,04ch,032h,08ah,075h,089h,091h,074h,000h,01bh,0d8h,000h	; c33c  .Fb..L2.u..t....
	defb 0ffh,0f6h,0afh,0ffh,055h,077h,06dh,055h,022h,06eh,0b6h,022h,045h,0cfh,0f3h,0c4h	; c34c  ....UwmU"n."E...
	defb 08bh,03ch,03ch,0c8h,016h,0f8h,09bh,071h,0adh,0f2h,02dh,0b2h,05bh,050h,0aah,0dch	; c35c  .<<....q..-.[P..
	defb 09bh,0b4h,0adh,058h,01dh,054h,0aah,0b5h,026h,0fbh,05fh,062h,047h,03ch,03ch,0c4h	; c36c  ...X.T..&._bG<<.
	defb 089h,0cfh,0f3h,088h,011h,06dh,056h,055h,0a2h,0b6h,0ach,022h,044h,055h,068h,044h	; c37c  .....mVU..."DUhD
	defb 088h,09ah,0d8h,088h,055h,05dh,0b1h,055h,022h,026h,06ah,022h,044h,047h,0c4h,044h	; c38c  ....U].U"&j"DG.D
	defb 088h,089h,088h,088h,015h,011h,015h,015h,0a2h,0a2h,0a2h,0a2h,0ffh,0ffh,0ffh,0ffh	; c39c  ................
	defb 018h,018h,018h,018h,01ah,01bh,01bh,01bh,01bh,01bh,01bh,01ah,01ah,01bh,01ah,01bh	; c3ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3bc  ................
	defb 03fh,0ffh,0ffh,0ffh,020h,000h,000h,000h,040h,000h,000h,000h,040h,000h,000h,000h	; c3cc  ?... ...@...@...
	defb 080h,000h,000h,000h,080h,000h,000h,000h,0d5h,055h,055h,055h,0aah,0aah,0aah,0aah	; c3dc  .........UUU....
	defb 0ffh,0ffh,0ffh,0ffh,07ch,000h,000h,001h,058h,002h,0e0h,001h,059h,077h,00fh,0e1h	; c3ec  ....|...X...Yw..
	defb 059h,086h,001h,0bdh,053h,000h,001h,00dh,050h,000h,000h,001h,05dh,055h,055h,055h	; c3fc  Y...S...P...]UUU
	defb 040h,000h,000h,000h,05fh,0ffh,0ffh,0ffh,05ch,000h,000h,001h,05ch,001h,0a0h,001h	; c40c  @..._...\...\...
	defb 058h,03fh,0ffh,0f1h,058h,04fh,0fch,001h,058h,03ah,060h,001h,050h,0c0h,0c0h,001h	; c41c  X?..XO..X:`.P...
	defb 050h,000h,000h,001h,05dh,055h,055h,055h,040h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; c42c  P...]UUU@.......
	defb 01bh,01bh,01bh,01bh,01ah,01ah,01ah,01ah,01ah,017h,015h,017h,017h,015h,017h,01ah	; c43c  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c44c  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,001h,000h,000h,000h,003h,000h,000h,000h,002h	; c45c  ................
	defb 000h,000h,000h,007h,000h,000h,000h,005h,055h,055h,055h,05fh,0aah,0aah,0aah,0abh	; c46c  ........UUU_....
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,01fh,060h,07fh,03ch,017h,061h,0f0h,00eh,017h	; c47c  ........`.<.a...
	defb 063h,0a0h,003h,017h,047h,000h,003h,017h,040h,000h,000h,017h,075h,055h,055h,057h	; c48c  c...G...@...uUUW
	defb 000h,000h,000h,007h,07fh,0ffh,0ffh,0f7h,070h,000h,000h,017h,070h,03eh,000h,017h	; c49c  ........p...p>..
	defb 071h,0cfh,0ffh,097h,061h,0ffh,0bch,017h,063h,0cch,070h,017h,043h,007h,060h,016h	; c4ac  q...a...c.p.C.`.
	defb 040h,002h,000h,016h,075h,055h,055h,056h,000h,000h,000h,004h,0ffh,0ffh,0ffh,0fch	; c4bc  @...uUUV........
	defb 01bh,01bh,01bh,01bh,01ah,01ah,01ah,01ah,01ah,017h,015h,017h,017h,015h,017h,01ah	; c4cc  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,014h,007h,0bfh,0ffh,0ffh,0f7h	; c4dc  ................
	defb 0bah,022h,022h,017h,0fah,022h,022h,01fh,0bah,022h,022h,017h,0bbh,0bbh,0bbh,0f7h	; c4ec  ."".."".."".....
	defb 0bfh,0ffh,0ffh,0f7h,0b2h,022h,022h,017h,0bfh,0ffh,0ffh,0f7h,0bah,022h,022h,017h	; c4fc  .....""......"".
	defb 0bbh,033h,033h,017h,0bbh,033h,033h,017h,0bbh,033h,033h,017h,0fbh,033h,033h,017h	; c50c  .33..33..33..33.
	defb 0bbh,033h,033h,017h,0fbh,033h,033h,017h,0bbh,033h,033h,017h,0bbh,0bbh,0bbh,09fh	; c51c  .33..33..33.....
	defb 0bbh,033h,033h,017h,0bdh,099h,099h,0b7h,0bfh,0ffh,0ffh,0f7h,0b1h,099h,099h,097h	; c52c  .33.............
	defb 0bfh,0ffh,0ffh,0f7h,0b9h,0ddh,0ddh,0d7h,0b9h,0ddh,0ddh,0d7h,0f9h,0ddh,0ddh,0d7h	; c53c  ................
	defb 0b9h,099h,099h,097h,0bdh,055h,055h,077h,0bfh,0ffh,0ffh,0f7h,080h,000h,082h,087h	; c54c  .....UUw........
	defb 01ah,01ah,01ah,01ah,01ah,01bh,01bh,01bh,01ah,01bh,01bh,01bh,01ah,01bh,01bh,01bh	; c55c  ................
	defb 000h,050h,0aah,0abh,000h,0b0h,0f7h,076h,000h,050h,0ddh,0dch,000h,030h,0b6h,0b8h	; c56c  .P.....v.P...0..
	defb 000h,050h,0ddh,0f0h,000h,030h,0f6h,060h,000h,010h,0adh,0c0h,000h,030h,0f7h,080h	; c57c  .P...0.`.....0..
	defb 000h,010h,0abh,000h,000h,010h,0f6h,000h,000h,010h,0dch,000h,000h,010h,0b8h,000h	; c58c  ................
	defb 000h,010h,0f0h,000h,000h,010h,0e0h,000h,000h,010h,0c0h,000h,000h,01fh,080h,000h	; c59c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5dc  ................
	defb 01bh,01bh,01ah,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; c5ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c60c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c61c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c62c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c63c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c64c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c65c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c66c  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; c67c  ................
	defb 000h,058h,01bh,000h,000h,0e2h,047h,022h,008h,04dh,0b2h,002h,0a8h,088h,011h,02ah	; c68c  .X....G".M.....*
	defb 008h,0b3h,0cdh,00ah,089h,024h,024h,08ah,075h,049h,092h,0b4h,003h,013h,0c8h,0c0h	; c69c  .....$$.uI......
	defb 0fch,027h,0e4h,03fh,059h,044h,022h,099h,036h,040h,042h,06eh,06ah,082h,0c1h,054h	; c6ac  .'.?YD".6@Bnj..T
	defb 0aah,082h,041h,056h,044h,080h,081h,023h,0d9h,001h,040h,09ah,055h,002h,0c0h,0aah	; c6bc  ..AVD..#..@.U...
	defb 0d5h,000h,080h,0aah,049h,002h,0c0h,093h,055h,021h,044h,0aah,055h,003h,041h,0aah	; c6cc  ....I...U!D.U.A.
	defb 0e9h,049h,090h,096h,05fh,003h,040h,0aah,09fh,0efh,0f5h,0fbh,080h,000h,000h,001h	; c6dc  .I.._.@.........
	defb 095h,055h,011h,02bh,00ah,082h,000h,005h,085h,000h,000h,013h,008h,000h,009h,005h	; c6ec  .U.+............
	defb 084h,008h,002h,02bh,080h,000h,040h,015h,000h,000h,010h,0abh,094h,0ceh,08dh,0ffh	; c6fc  ...+..@.........
	defb 018h,017h,017h,018h,017h,01fh,01eh,017h,017h,01fh,01eh,017h,01fh,01fh,01fh,01eh	; c70c  ................
	defb 0eah,0aah,0aah,0aah,077h,077h,077h,077h,03dh,0ddh,0ddh,0ddh,01eh,0b6h,0b6h,0b6h	; c71c  ....wwww=.......
	defb 00dh,0ddh,0ddh,0ddh,006h,076h,076h,076h,003h,0adh,0adh,0adh,001h,0f7h,077h,077h	; c72c  .....vvv......ww
	defb 000h,0eah,0aah,0aah,000h,077h,077h,077h,000h,03dh,0ddh,0ddh,000h,01eh,0b6h,0b6h	; c73c  .....www.=......
	defb 000h,00dh,0ddh,0ddh,000h,006h,076h,076h,000h,003h,0adh,0adh,000h,001h,0f7h,077h	; c74c  ......vv.......w
	defb 000h,000h,0eah,0aah,000h,000h,077h,077h,000h,000h,03dh,0ddh,000h,000h,01eh,0b6h	; c75c  ......ww..=.....
	defb 000h,000h,00dh,0ddh,000h,000h,006h,076h,000h,000h,003h,0adh,000h,000h,001h,0f7h	; c76c  .......v........
	defb 000h,000h,000h,0eah,000h,000h,000h,077h,000h,000h,000h,03dh,000h,000h,000h,01eh	; c77c  .......w...=....
	defb 000h,000h,000h,00dh,000h,000h,000h,006h,000h,000h,000h,003h,000h,000h,000h,001h	; c78c  ................
	defb 01bh,01ah,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01bh,01ah,01bh,01bh,01bh,01bh	; c79c  ................
	defb 06ah,004h,020h,056h,042h,05ah,05ah,042h,056h,030h,00ch,06ah,04ah,022h,044h,052h	; c7ac  j. VBZZBV0.jJ"DR
	defb 04ah,021h,084h,052h,056h,022h,044h,06ah,042h,044h,022h,042h,042h,081h,001h,042h	; c7bc  J!.RV"DjBD"BB..B
	defb 052h,051h,0cah,04ah,06ah,023h,084h,056h,052h,050h,08ah,04ah,042h,084h,021h,042h	; c7cc  RQ.Jj#.VRP.JB.!B
	defb 042h,042h,042h,042h,056h,021h,084h,06ah,04ah,022h,044h,052h,04ah,030h,00ch,052h	; c7dc  BBBBV!.jJ"DRJ0.R
	defb 056h,05ah,05ah,06ah,042h,004h,020h,042h,042h,004h,020h,042h,06ah,022h,044h,056h	; c7ec  VZZjB. BB. Bj"DV
	defb 052h,011h,088h,04ah,052h,082h,041h,04ah,06ah,044h,022h,056h,042h,028h,014h,042h	; c7fc  R..JR.AJjD"VB(.B
	defb 042h,000h,000h,042h,043h,0ffh,0ffh,0c2h,048h,000h,000h,012h,054h,050h,085h,02ah	; c80c  B..BC...H...TP.*
	defb 048h,021h,042h,012h,040h,050h,085h,002h,07fh,0ffh,0ffh,0feh,000h,000h,000h,000h	; c81c  H!B.@P..........
	defb 0ach,0b2h,0b2h,0ach,0ach,0b2h,0b2h,0ach,0ach,0b2h,0b2h,0ach,0ach,0ach,0ach,0ach	; c82c  ................
	defb 042h,048h,012h,042h,042h,089h,091h,042h,066h,008h,010h,066h,05ah,02ah,054h,05ah	; c83c  BH.BB..Bf..fZ*TZ
	defb 066h,044h,022h,066h,042h,012h,048h,042h,042h,009h,090h,042h,042h,012h,048h,042h	; c84c  fD"fB.HBB..BB.HB
	defb 052h,0a5h,0a5h,04ah,06ah,048h,012h,056h,052h,0a5h,0a5h,04ah,042h,012h,048h,042h	; c85c  R..JjH.VR..JB.HB
	defb 042h,009h,090h,042h,042h,012h,048h,042h,066h,044h,022h,066h,05ah,02ah,054h,05ah	; c86c  B..BB.HBfD"fZ*TZ
	defb 066h,008h,010h,066h,042h,089h,091h,042h,042h,048h,012h,042h,042h,08ah,051h,042h	; c87c  f..fB..BBH.BB.QB
	defb 066h,011h,088h,066h,05ah,052h,04ah,05ah,066h,024h,024h,066h,042h,000h,000h,042h	; c88c  f..fZRJZf$$fB..B
	defb 042h,000h,000h,042h,043h,0ffh,0ffh,0c2h,054h,028h,00ah,02ah,048h,010h,084h,012h	; c89c  B..BC...T(.*H...
	defb 054h,011h,044h,02ah,040h,028h,08ah,002h,07fh,0ffh,0ffh,0feh,000h,000h,000h,000h	; c8ac  T.D*@(..........
	defb 0adh,0b8h,0b8h,0adh,0adh,0b8h,0b8h,0adh,0adh,0b8h,0b8h,0adh,0adh,0adh,0adh,0adh	; c8bc  ................
	defb 004h,000h,002h,000h,000h,082h,001h,000h,000h,000h,000h,000h,000h,000h,000h,048h	; c8cc  ...............H
	defb 080h,000h,000h,040h,008h,000h,000h,000h,000h,020h,002h,000h,000h,040h,00fh,080h	; c8dc  ...@..... ...@..
	defb 040h,000h,098h,0e2h,000h,000h,012h,0f0h,008h,000h,071h,0f8h,000h,000h,09ah,078h	; c8ec  @.........q....x
	defb 000h,001h,014h,0bch,080h,083h,02ch,07ch,000h,001h,01ch,0bch,000h,003h,0ffh,0fch	; c8fc  ......,|........
	defb 084h,074h,012h,025h,000h,08dh,016h,064h,000h,09fh,032h,026h,001h,0f1h,012h,0a6h	; c90c  .t.%...d..2&....
	defb 031h,092h,092h,026h,001h,01ch,012h,0b7h,003h,032h,016h,0a7h,000h,0ffh,012h,027h	; c91c  1..&.....2.....'
	defb 002h,001h,05ah,027h,040h,01bh,013h,027h,002h,045h,052h,027h,001h,01bh,052h,02fh	; c92c  ..Z'@..'.ER'..R/
	defb 000h,045h,052h,067h,001h,01bh,016h,027h,080h,04dh,012h,027h,010h,0bfh,052h,027h	; c93c  .ERg...'.M.'..R'
	defb 01ah,01ah,01ah,01ah,01ah,01ah,012h,01ah,01ah,018h,01bh,01bh,01ah,01bh,01bh,01bh	; c94c  ................
	defb 03fh,03fh,002h,000h,0c1h,0c3h,081h,000h,09eh,09eh,0c0h,000h,0b9h,0b9h,0c0h,048h	; c95c  ??.............H
	defb 097h,09fh,0c0h,040h,0c8h,0c8h,0c0h,000h,0a0h,0a0h,0fch,000h,0c1h,0d1h,0ffh,000h	; c96c  ...@............
	defb 0a0h,0a0h,0d9h,082h,0c1h,0d1h,0beh,080h,0a8h,0a0h,0cbh,080h,041h,041h,085h,080h	; c97c  ............AA..
	defb 060h,0e0h,0cbh,0a0h,041h,041h,087h,0c0h,060h,0e0h,08bh,088h,041h,049h,0c7h,0c0h	; c98c  `...AA..`...AI..
	defb 042h,0c2h,083h,0c0h,061h,061h,087h,0c1h,042h,0c2h,08bh,0c0h,041h,081h,087h,0e0h	; c99c  B...aa..B...A...
	defb 052h,082h,083h,0e0h,041h,085h,087h,0f0h,042h,083h,007h,0e0h,081h,081h,00fh,0e1h	; c9ac  R...A...B.......
	defb 082h,083h,006h,0e1h,085h,085h,08fh,0f0h,0c3h,083h,006h,0f0h,085h,005h,08fh,0f8h	; c9bc  ................
	defb 083h,023h,017h,0f0h,085h,005h,00fh,0f9h,08bh,08bh,017h,0f8h,05fh,05fh,08fh,0fch	; c9cc  .#..........__..
	defb 012h,01ch,01ah,01ah,012h,01ch,015h,01ah,012h,01ch,015h,01ah,012h,01ch,015h,01ah	; c9dc  ................
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h	; c9ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h	; c9fc  ................
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h	; ca0c  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,001h	; ca1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,060h,001h,000h,000h,0f0h,001h	; ca2c  ..........`.....
	defb 000h,000h,0f0h,001h,000h,001h,0f8h,001h,000h,001h,0f8h,003h,000h,001h,0f8h,003h	; ca3c  ................
	defb 000h,001h,0f8h,003h,000h,0e1h,0f8h,003h,001h,0f1h,0f8h,01bh,007h,0ffh,0f8h,03fh	; ca4c  ...............?
	defb 0e7h,0ffh,0f8h,07fh,0e7h,0ffh,0feh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca5c  ................
	defb 01bh,01bh,01bh,01bh,01ah,01ah,01ah,01ah,016h,016h,016h,016h,016h,016h,016h,016h	; ca6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ca8c  ................
	defb 0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0bfh,0ffh,0ffh,0fdh,0eeh,0fdh,0ffh,0ffh,0ddh,0d7h	; ca9c  ................
	defb 0ffh,0bah,0aah,0abh,0ffh,0d5h,055h,055h,0ffh,02ah,0a2h,00ah,0fch,044h,010h,041h	; caac  ......UU.*...D.A
	defb 0f4h,000h,084h,003h,0c1h,020h,041h,021h,090h,002h,010h,001h,084h,008h,084h,009h	; cabc  ..... A!........
	defb 040h,040h,040h,040h,001h,000h,001h,001h,080h,008h,080h,009h,008h,000h,008h,001h	; cacc  @@@@............
	defb 010h,080h,010h,081h,000h,002h,000h,003h,000h,000h,000h,001h,000h,000h,000h,001h	; cadc  ................
	defb 001h,000h,001h,000h,010h,020h,010h,021h,000h,000h,000h,001h,000h,004h,000h,005h	; caec  ..... .!........
	defb 01bh,01ah,01bh,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01bh,01bh,01bh,01bh	; cafc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb5c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb6c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb7c  ................
	defb 01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah,01ah,01bh,01bh,01ah	; cb8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,042h,081h,001h,080h,010h,007h,0e0h,030h,020h,01bh,09ch,00ch	; cb9c  ....B......0 ...
	defb 043h,0d0h,0feh,084h,044h,02dh,07dh,042h,002h,0e3h,097h,002h,046h,061h,02fh,082h	; cbac  C...D-}B....Fa/.
	defb 049h,0d2h,086h,0c2h,06ch,032h,07dh,0c7h,053h,0e1h,087h,08eh,084h,000h,07eh,037h	; cbbc  I...l2}.S.....~7
	defb 081h,040h,000h,0efh,080h,00ah,0aeh,017h,080h,000h,000h,02fh,084h,000h,000h,017h	; cbcc  .@........./....
	defb 000h,000h,000h,00fh,084h,000h,000h,017h,000h,000h,008h,00bh,00ch,000h,000h,007h	; cbdc  ................
	defb 008h,000h,000h,00bh,08ch,020h,000h,007h,0c8h,000h,000h,003h,0fch,020h,004h,007h	; cbec  ..... ....... ..
	defb 078h,020h,080h,003h,094h,030h,004h,045h,0f8h,030h,083h,0e3h,07eh,03dh,0c7h,0bfh	; cbfc  x ...0.E.0..~=..
	defb 01fh,0efh,07eh,05dh,013h,0f7h,0bdh,0e7h,08ch,07dh,0e3h,0beh,003h,0e7h,0bfh,000h	; cc0c  ..~].....}......
	defb 01fh,01fh,01fh,01eh,01fh,01fh,01fh,01eh,01fh,01fh,01fh,01eh,01eh,01fh,01eh,01eh	; cc1c  ................

; ----------------------------------------------------------------------
; DATOS bloques_chicos: Cinco, de 16 por 16: 32 bytes de puntos y 4 de colores
;   0xcc2c..0xcce0  (180 bytes)
DATA_bloques_chicos:
	defb 0ffh,0ffh,004h,000h,000h,002h,000h,000h,020h,000h,000h,020h,055h,055h,0ffh,0ffh	; cc2c  ........ .. UU..
	defb 0aah,0aah,055h,055h,0aah,0aah,05dh,0d7h,0f7h,0bfh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; cc3c  ..UU..].........
	defb 01ah,01ah,01ah,01ah,0ffh,0fch,000h,026h,000h,003h,000h,005h,004h,007h,000h,007h	; cc4c  .......&........
	defb 054h,017h,0feh,00bh,0ach,00fh,054h,00fh,0bch,017h,0fah,01dh,0d8h,01fh,0f8h,02fh	; cc5c  T.....T......../
	defb 0f0h,03bh,0f0h,0bdh,01ah,01ah,01ah,01ah,01fh,0ffh,020h,000h,020h,008h,024h,000h	; cc6c  .;........ . .$.
	defb 020h,020h,040h,000h,041h,055h,063h,0ffh,041h,0aah,043h,055h,045h,0aah,083h,075h	; cc7c    @.AUc.A.CUE..u
	defb 087h,0ffh,0c3h,0bfh,087h,0ffh,093h,0ffh,01ah,01ah,01ah,01ah,000h,000h,000h,000h	; cc8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cc9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01bh,01bh,01bh,01bh	; ccac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ccbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cccc  ................
	defb 011h,011h,011h,011h	; ccdc

; ----------------------------------------------------------------------
; DATOS fachadas: Cien: dos bloques de ancho por tres de alto
;   0xcce0..0xcf38  (600 bytes)
DATA_fachadas:
	defb 002h,002h,013h,005h,008h,00bh,002h,008h,013h,008h,008h,008h,013h,012h,013h,010h	; cce0  ................
	defb 014h,00bh,012h,013h,013h,013h,014h,008h,013h,013h,012h,016h,014h,00bh,013h,013h	; ccf0  ................
	defb 012h,012h,014h,008h,007h,007h,003h,00fh,007h,015h,007h,007h,003h,003h,031h,007h	; cd00  ..............1.
	defb 00dh,00ch,00dh,00fh,007h,015h,00ch,00dh,00dh,00dh,007h,007h,00dh,009h,00dh,004h	; cd10  ................
	defb 007h,00ah,00dh,00dh,003h,00dh,007h,007h,003h,003h,011h,004h,007h,00ah,00dh,017h	; cd20  ................
	defb 00dh,004h,007h,00ah,003h,003h,003h,004h,030h,00ah,01eh,01ah,026h,019h,018h,01fh	; cd30  ........0...&...
	defb 020h,01eh,019h,026h,01fh,02ch,01ch,021h,01ch,01dh,01bh,023h,021h,01ch,022h,01ch	; cd40   ..&.,.!...#!.".
	defb 01bh,01bh,000h,003h,006h,003h,001h,007h,000h,013h,006h,013h,001h,008h,000h,01eh	; cd50  ................
	defb 006h,01eh,001h,018h,000h,01ch,006h,01ch,001h,01bh,032h,003h,034h,003h,033h,007h	; cd60  ..........2.4.3.
	defb 032h,013h,034h,013h,033h,008h,032h,01eh,034h,01eh,033h,018h,032h,01ch,034h,01ch	; cd70  2.4.3.2.4.3.2.4.
	defb 033h,01bh,025h,007h,024h,007h,02ah,02bh,025h,008h,024h,008h,02ah,02bh,025h,018h	; cd80  3.%.$.*+%.$.*+%.
	defb 024h,018h,02ah,02bh,025h,01bh,024h,01bh,02ah,02bh,003h,003h,007h,007h,02bh,02bh	; cd90  $.*+%.$.*+....++
	defb 02fh,013h,008h,008h,02bh,02bh,00dh,02fh,007h,007h,02bh,02bh,02eh,026h,018h,018h	; cda0  /...++./..++.&..
	defb 02bh,02bh,02eh,022h,01bh,01bh,02bh,02bh,029h,003h,029h,029h,027h,028h,003h,029h	; cdb0  ++."..++).))'(.)
	defb 007h,029h,027h,028h,007h,025h,007h,025h,02bh,02dh,008h,025h,008h,025h,02bh,02dh	; cdc0  .)'(.%.%+-.%.%+-
	defb 018h,025h,018h,025h,02bh,02dh,01bh,025h,01bh,025h,02bh,02dh,013h,013h,013h,013h	; cdd0  .%.%+-.%.%+-....
	defb 008h,014h,012h,012h,013h,013h,008h,008h,007h,007h,003h,003h,007h,00eh,00ch,00ch	; cde0  ................
	defb 00dh,00dh,007h,007h,011h,007h,004h,007h,00ah,007h,034h,034h,034h,034h,034h,034h	; cdf0  ..........444444
	defb 002h,002h,005h,013h,00bh,008h,002h,002h,013h,013h,008h,008h,01ch,01ch,01ch,01ch	; ce00  ................
	defb 01bh,01bh,01ch,01bh,01bh,022h,01bh,01bh,01eh,026h,018h,018h,018h,018h,01eh,01eh	; ce10  ....."...&......
	defb 026h,018h,018h,02ch,026h,01eh,019h,01eh,01fh,018h,01eh,026h,019h,018h,01fh,018h	; ce20  &..,&......&....
	defb 000h,026h,006h,018h,001h,018h,000h,002h,006h,013h,001h,008h,013h,012h,013h,013h	; ce30  .&..............
	defb 008h,008h,000h,034h,006h,034h,001h,034h,000h,00ch,006h,00dh,001h,007h,00dh,00dh	; ce40  ...4.4.4........
	defb 00dh,00dh,007h,007h,000h,00dh,006h,00dh,001h,007h,01ah,020h,01eh,019h,02ch,01fh	; ce50  ........... ..,.
	defb 002h,002h,00dh,007h,00eh,007h,00dh,00dh,00ch,00ch,007h,007h,013h,013h,008h,008h	; ce60  ................
	defb 008h,008h,013h,013h,008h,013h,008h,014h,002h,002h,013h,013h,008h,014h,00dh,00dh	; ce70  ................
	defb 00fh,007h,015h,00eh,00dh,00dh,007h,007h,030h,007h,018h,018h,026h,01eh,018h,018h	; ce80  ........0...&...
	defb 022h,022h,01dh,01ch,023h,01bh,013h,034h,008h,034h,008h,034h,01eh,034h,018h,034h	; ce90  ""..#..4.4.4.4.4
	defb 018h,034h,007h,034h,007h,034h,007h,034h,01ah,020h,026h,01eh,018h,018h,000h,013h	; cea0  .4.4.4.4. &.....
	defb 006h,008h,01bh,008h,00ch,00ch,003h,007h,007h,00eh,000h,00ch,006h,00dh,001h,007h	; ceb0  ................
	defb 00ch,00ch,004h,003h,00ah,007h,00ch,00ch,00fh,007h,015h,007h,012h,012h,005h,008h	; cec0  ................
	defb 00bh,014h,000h,01bh,006h,01ch,01bh,01bh,002h,002h,00dh,007h,007h,007h,00ch,002h	; ced0  ................
	defb 00dh,00dh,007h,007h,012h,012h,010h,013h,00bh,014h,002h,002h,016h,013h,00bh,008h	; cee0  ................
	defb 013h,008h,008h,013h,014h,014h,00dh,007h,003h,003h,00eh,030h,021h,021h,022h,01ch	; cef0  ...........0!!".
	defb 01bh,01ch,021h,021h,01dh,01ch,023h,01bh,021h,021h,01ch,022h,01bh,01bh,007h,007h	; cf00  ..!!..#.!!."....
	defb 004h,003h,00ah,031h,00dh,00dh,00fh,002h,015h,007h,002h,00dh,002h,00dh,007h,00eh	; cf10  ...1............
	defb 00ch,00ch,002h,002h,007h,007h,021h,021h,022h,022h,01bh,01bh,01ah,020h,019h,01eh	; cf20  ......!!""... ..
	defb 01fh,02ch,026h,018h,018h,01eh,018h,02ch	; cf30  .,&....,

; ----------------------------------------------------------------------
; DATOS resto_CF38: Sin uso
;   0xcf38..0xcf44  (12 bytes)
DATA_resto_CF38:
	defb 02fh,008h,008h,014h,035h,02bh,00dh,00dh,007h,007h,035h,02bh	; cf38  /...5+....5+

; ----------------------------------------------------------------------
; DATOS hoteles: Seis: columna, fila, lado, puerta y precio
;   0xcf44..0xcf62  (30 bytes)
DATA_hoteles:
	defb 00ah,001h,000h,060h,040h,002h,002h,080h,020h,090h,008h,003h,080h,020h,090h,003h	; cf44  ...`@... .... ..
	defb 006h,080h,060h,090h,00ch,006h,080h,020h,040h,007h,008h,080h,0c0h,090h	; cf54  ..`.... @.....

; ----------------------------------------------------------------------
; DATOS casas_de_comidas: Cinco: columna, fila, lado, puerta y precio
;   0xcf62..0xcf7b  (25 bytes)
DATA_casas_de_comidas:
	defb 00ch,002h,000h,060h,030h,003h,003h,000h,020h,090h,006h,005h,080h,020h,090h,009h	; cf62  ...`0... .... ..
	defb 006h,080h,060h,030h,002h,008h,080h,060h,030h	; cf72  ..`0...`0

; ----------------------------------------------------------------------
; DATOS armerias: Nueve: columna, fila, lado, puerta y tres precios
;   0xcf7b..0xcfba  (63 bytes)
DATA_armerias:
	defb 007h,002h,080h,0c0h,050h,070h,090h,001h,003h,080h,0a0h,060h,070h,095h,006h,003h	; cf7b  ....Pp.....`p...
	defb 000h,040h,020h,090h,099h,00bh,003h,000h,060h,015h,085h,099h,004h,002h,080h,020h	; cf8b  .@ .....`...... 
	defb 010h,050h,070h,003h,005h,080h,060h,020h,070h,093h,00ah,006h,000h,0c0h,010h,050h	; cf9b  .Pp...` p......P
	defb 090h,006h,008h,000h,0c0h,010h,040h,090h,00ah,008h,080h,0c0h,017h,040h,095h	; cfab  ......@......@.

; ----------------------------------------------------------------------
; DATOS armeria_por_dentro: Cuatro fachadas, suelo y salidas
;   0xcfba..0xcfc0  (6 bytes)
DATA_armeria_por_dentro:
	defb 01bh,024h,025h,026h,006h,0ffh	; cfba

; ----------------------------------------------------------------------
; DATOS casa_de_comidas_por_dentro: Cuatro fachadas, suelo y salidas
;   0xcfc0..0xcfc6  (6 bytes)
DATA_casa_de_comidas_por_dentro:
	defb 01ch,064h,064h,027h,006h,0ffh	; cfc0

; ----------------------------------------------------------------------
; DATOS otra_casa_de_comidas_por_dentro: La de las caras o la de las baratas
;   0xcfc6..0xcfcc  (6 bytes)
DATA_otra_casa_de_comidas_por_dentro:
	defb 01bh,065h,065h,026h,006h,0ffh	; cfc6

; ----------------------------------------------------------------------
; DATOS ciudad: Nueve filas de 24 fichas: doce cruces mirando al norte y los
;   doce mirando al oeste
;   0xcfcc..0xd4dc  (1296 bytes)
DATA_ciudad:
	defb 000h,001h,014h,02ah,000h,00fh,02bh,003h,014h,030h,000h,00fh,02bh,02ah,016h,012h	; cfcc  ...*..+..0..+*..
	defb 000h,00fh,012h,05ah,012h,012h,000h,00bh,012h,05ch,05ch,033h,000h,00bh,012h,012h	; cfdc  ...Z.....\\3....
	defb 015h,00fh,000h,00fh,010h,034h,015h,04ch,000h,00fh,035h,034h,038h,034h,000h,00fh	; cfec  .....4.L..5484..
	defb 047h,034h,013h,02ch,000h,00fh,040h,03dh,02dh,02dh,000h,00bh,02dh,04eh,013h,02dh	; cffc  G4.,..@=--..-N.-
	defb 000h,00fh,008h,009h,039h,058h,001h,007h,043h,058h,039h,044h,000h,00fh,044h,031h	; d00c  ....9X..CX9D..D1
	defb 014h,03ah,000h,00fh,02bh,03ah,039h,001h,000h,00fh,007h,03dh,03bh,02fh,004h,00eh	; d01c  .:..+:9....=;/..
	defb 02ah,03ah,03bh,02fh,004h,00eh,035h,034h,016h,033h,000h,00fh,035h,036h,038h,04ch	; d02c  *:;/..54.3..568L
	defb 000h,00fh,02dh,04eh,015h,04ch,000h,00fh,00eh,02ch,038h,035h,000h,00fh,00bh,00ah	; d03c  ..-N.L...,85....
	defb 03bh,02fh,004h,00eh,02ch,03dh,03ch,009h,000h,00fh,02fh,02fh,017h,009h,002h,00dh	; d04c  ;/..,=<...//....
	defb 02fh,02fh,018h,02bh,003h,005h,002h,003h,014h,02bh,000h,00fh,000h,005h,013h,007h	; d05c  //.+.....+......
	defb 000h,00fh,00ch,00bh,014h,005h,000h,00fh,02ah,031h,03bh,02fh,004h,00eh,02fh,02fh	; d06c  ........*1;/..//
	defb 02fh,02fh,000h,000h,02fh,02fh,017h,02eh,003h,005h,02dh,007h,013h,00bh,001h,007h	; d07c  //..//....-.....
	defb 03dh,040h,013h,00bh,000h,00fh,00bh,02dh,03eh,009h,000h,00fh,046h,045h,03bh,02fh	; d08c  =@.....->...FE;/
	defb 005h,006h,02fh,02fh,02fh,02fh,000h,000h,02fh,02fh,02bh,003h,002h,009h,02dh,009h	; d09c  ..////..//+...-.
	defb 014h,02bh,000h,00fh,044h,030h,039h,03ah,000h,00fh,011h,012h,013h,02ch,000h,00fh	; d0ac  .+..D09:.....,..
	defb 04ch,035h,039h,001h,001h,007h,001h,044h,047h,047h,001h,003h,02fh,02fh,035h,04ch	; d0bc  L59....DGG..//5L
	defb 002h,009h,02fh,02fh,017h,02dh,002h,00dh,02dh,03dh,013h,007h,000h,00fh,04ch,034h	; d0cc  ..//.-..-=....L4
	defb 03eh,040h,000h,00fh,02fh,02fh,017h,046h,003h,005h,009h,00dh,04bh,02fh,005h,002h	; d0dc  >@..//.F....K/..
	defb 02fh,02fh,00ch,02dh,002h,009h,02dh,00bh,014h,030h,000h,00fh,03ah,02bh,03bh,02fh	; d0ec  //.-..-..0..:+;/
	defb 004h,00eh,02fh,02fh,02fh,02fh,000h,000h,02fh,02fh,02fh,02fh,000h,000h,02fh,02fh	; d0fc  ..////..////..//
	defb 019h,062h,002h,00dh,000h,001h,02ah,02bh,000h,00bh,002h,02bh,049h,02fh,004h,00ah	; d10c  .b....*+...+I/..
	defb 02fh,02fh,019h,036h,003h,005h,04ch,035h,013h,00bh,000h,00fh,00eh,007h,04bh,02fh	; d11c  //.6..L5......K/
	defb 004h,00ah,02fh,02fh,02fh,02fh,000h,000h,035h,034h,04ah,02fh,004h,00ah,040h,02dh	; d12c  ..////..54J/..@-
	defb 013h,02dh,000h,00fh,004h,005h,014h,044h,001h,007h,012h,033h,05ch,05ch,001h,003h	; d13c  .-.....D...3\\..
	defb 035h,062h,034h,04ch,001h,003h,02dh,02eh,04dh,031h,000h,00bh,063h,037h,03bh,02fh	; d14c  5b4L..-.M1..c7;/
	defb 004h,00eh,00bh,02dh,03bh,02fh,005h,006h,02fh,02fh,02dh,045h,002h,009h,040h,02dh	; d15c  ...-;/..//-E..@-
	defb 015h,034h,000h,00fh,00bh,00ch,03bh,02fh,005h,006h,02dh,02ch,009h,00bh,001h,003h	; d16c  .4....;/..-,....
	defb 034h,035h,03bh,02fh,004h,00eh,02fh,02fh,02fh,02fh,000h,000h,02fh,02fh,01ah,012h	; d17c  45;/..////..//..
	defb 002h,00dh,012h,012h,013h,007h,000h,00fh,006h,007h,03ch,04eh,000h,00fh,04eh,02dh	; d18c  ..........<N..N-
	defb 015h,034h,000h,00fh,04ch,037h,03bh,02fh,004h,00eh,02fh,02fh,02fh,02fh,000h,000h	; d19c  .4..L7;/..////..
	defb 02fh,02fh,02dh,02dh,002h,009h,04eh,02dh,03bh,02fh,005h,006h,02fh,02fh,017h,046h	; d1ac  //--..N-;/..//.F
	defb 002h,00dh,046h,045h,038h,035h,000h,00fh,02bh,003h,038h,035h,001h,007h,02fh,02fh	; d1bc  ..FE85..+.85..//
	defb 02dh,009h,003h,001h,04dh,030h,02ah,005h,000h,00bh,034h,035h,016h,033h,000h,00fh	; d1cc  -...M0*...45.3..
	defb 02ah,02bh,015h,034h,000h,00fh,044h,005h,03ch,02dh,000h,00fh,007h,00bh,015h,034h	; d1dc  *+.4..D.<-.....4
	defb 001h,007h,03dh,02dh,007h,02ch,001h,003h,041h,046h,04bh,02fh,004h,00ah,02fh,02fh	; d1ec  ..=-.,..AFK/..//
	defb 017h,04eh,003h,005h,02dh,04eh,046h,02dh,000h,00bh,04ch,047h,03ch,02dh,000h,00fh	; d1fc  .N..-NF-..LG<-..
	defb 043h,042h,03eh,03dh,001h,007h,02dh,009h,04eh,009h,000h,00bh,00bh,00ch,015h,04ch	; d20c  CB>=..-.N......L
	defb 001h,007h,047h,035h,014h,005h,001h,007h,000h,001h,014h,02bh,001h,007h,004h,005h	; d21c  ..G5.......+....
	defb 03ch,03dh,000h,00fh,04eh,03dh,03bh,02fh,004h,00eh,02fh,02fh,02fh,02fh,000h,000h	; d22c  <=..N=;/..////..
	defb 02fh,02fh,019h,04ch,003h,005h,034h,035h,04ah,02fh,004h,00ah,02fh,02fh,019h,047h	; d23c  //.L..45J/..//.G
	defb 002h,00dh,035h,036h,014h,02bh,000h,00fh,02fh,02fh,018h,02bh,002h,00dh,005h,005h	; d24c  ..56.+..//.+....
	defb 03bh,02fh,004h,00eh,02fh,02fh,017h,02dh,002h,00dh,02fh,02fh,019h,034h,002h,00dh	; d25c  ;/..//.-..//.4..
	defb 02fh,02fh,018h,02ah,002h,00dh,032h,033h,039h,031h,000h,00fh,040h,055h,03ch,03dh	; d26c  //.*..2391..@U<=
	defb 001h,007h,03dh,045h,04eh,046h,001h,003h,02fh,02fh,04eh,041h,002h,009h,04eh,060h	; d27c  ..=ENF..//NA..N`
	defb 03bh,02fh,005h,006h,02dh,046h,03dh,060h,000h,00bh,02dh,03dh,015h,035h,000h,00fh	; d28c  ;/..-F=`..-=.5..
	defb 02ah,058h,02bh,052h,000h,00bh,02ah,043h,014h,058h,000h,00fh,02bh,002h,003h,02bh	; d29c  *X+R..*C.X..+..+
	defb 000h,00bh,003h,003h,053h,012h,000h,00bh,05ah,05bh,05ch,033h,001h,003h,011h,033h	; d2ac  ....S...Z[\3...3
	defb 03bh,02fh,005h,006h,02fh,02fh,02fh,02fh,000h,000h,02fh,02fh,017h,02dh,003h,005h	; d2bc  ;/..////..//.-..
	defb 03dh,00dh,040h,02dh,001h,003h,04eh,02dh,03bh,02fh,004h,00eh,02fh,02fh,009h,02dh	; d2cc  =.@-..N-;/..//.-
	defb 002h,00dh,00ah,00bh,014h,02bh,000h,00fh,04ch,047h,03bh,02fh,004h,00eh,042h,043h	; d2dc  .....+..LG;/..BC
	defb 039h,001h,000h,00fh,041h,03dh,03bh,02fh,004h,00eh,040h,02dh,03bh,02fh,004h,00eh	; d2ec  9...A=;/..@-;/..
	defb 02fh,02fh,02fh,02fh,000h,000h,02fh,02fh,01ah,012h,003h,005h,046h,050h,02dh,009h	; d2fc  ////..//....FP-.
	defb 001h,003h,02fh,02fh,041h,03dh,002h,009h,02fh,02fh,02fh,02fh,000h,000h,04eh,02dh	; d30c  ..//A=..////..N-
	defb 013h,02eh,001h,007h,05fh,060h,008h,009h,000h,00bh,02bh,03ah,03ch,03dh,000h,00fh	; d31c  ...._`....+:<=..
	defb 035h,034h,039h,044h,000h,00fh,02ah,031h,03ch,03dh,001h,007h,02dh,060h,013h,00bh	; d32c  549D..*1<=..-`..
	defb 001h,007h,03dh,02ch,03bh,02fh,004h,00eh,02fh,02fh,02dh,03dh,002h,009h,03dh,051h	; d33c  ..=,;/..//-=..=Q
	defb 060h,03dh,000h,00bh,04eh,046h,013h,007h,000h,00fh,02ch,059h,006h,007h,000h,00bh	; d34c  `=..NF....,Y....
	defb 02ch,046h,04bh,02fh,004h,00ah,02fh,02fh,017h,04eh,002h,00dh,04eh,050h,039h,03ah	; d35c  ,FK/..//.N..NP9:
	defb 000h,00fh,02bh,03ah,015h,035h,001h,007h,032h,012h,015h,047h,000h,00fh,02fh,02fh	; d36c  ..+:.5..2..G..//
	defb 018h,042h,002h,00dh,02fh,02fh,017h,041h,002h,00dh,04eh,051h,03eh,055h,001h,007h	; d37c  .B..//.A..NQ>U..
	defb 044h,043h,049h,02fh,004h,00ah,055h,055h,03bh,02fh,004h,00eh,054h,055h,03ch,060h	; d38c  DCI/..UU;/..TU<`
	defb 000h,00fh,03ah,058h,03bh,02fh,004h,00eh,02bh,052h,03bh,02fh,005h,006h,02dh,03dh	; d39c  ..:X;/..+R;/..-=
	defb 054h,055h,000h,00bh,041h,055h,03ch,03dh,000h,00fh,02fh,02fh,018h,02ah,002h,00dh	; d3ac  TU..AU<=..//.*..
	defb 012h,033h,013h,02ch,000h,00fh,02ch,00dh,00bh,02ch,001h,003h,02ch,02dh,041h,02dh	; d3bc  .3.,..,..,..,-A-
	defb 001h,003h,02dh,040h,03bh,02fh,005h,006h,02fh,02fh,017h,03dh,002h,00dh,03dh,00bh	; d3cc  ..-@;/..//.=..=.
	defb 04fh,02ch,000h,00fh,02ch,007h,039h,056h,001h,007h,044h,02ah,014h,005h,001h,007h	; d3dc  O,..,.9V..D*....
	defb 02ah,042h,03bh,02fh,004h,00eh,02fh,02fh,017h,02eh,002h,00dh,060h,02dh,016h,033h	; d3ec  *B;/..//....`-.3
	defb 000h,00fh,012h,011h,012h,033h,001h,003h,012h,033h,016h,05bh,000h,00fh,02fh,02fh	; d3fc  .....3...3.[..//
	defb 02fh,02fh,000h,000h,02fh,02fh,02fh,02fh,000h,000h,02fh,02fh,017h,00bh,003h,005h	; d40c  //..////..//....
	defb 031h,02ah,02bh,003h,000h,00bh,02dh,02ch,013h,02eh,000h,00fh,02fh,02fh,03ch,009h	; d41c  1*+...-,....//<.
	defb 002h,00dh,02fh,02fh,018h,02bh,002h,00dh,058h,042h,014h,052h,001h,007h,02ch,008h	; d42c  ..//.+..XB.R..,.
	defb 040h,041h,000h,00bh,009h,00bh,013h,007h,000h,00fh,02fh,02fh,02fh,02fh,000h,000h	; d43c  @A........////..
	defb 033h,032h,014h,030h,000h,00fh,031h,03ah,044h,043h,000h,00bh,044h,000h,043h,042h	; d44c  32.0..1:DC..D.CB
	defb 000h,00bh,058h,03ah,02bh,02ah,001h,003h,02bh,02ah,03eh,045h,001h,007h,04eh,055h	; d45c  ..X:+*..+*>E..NU
	defb 039h,03ah,000h,00fh,042h,052h,03ah,058h,000h,00bh,03ah,001h,003h,005h,000h,00bh	; d46c  9:..BR:X..:.....
	defb 005h,030h,03eh,041h,000h,00fh,04eh,054h,03eh,055h,001h,007h,046h,00eh,016h,05ch	; d47c  .0>A..NT>U..F..\
	defb 000h,00fh,05ch,033h,032h,05ch,000h,00bh,001h,003h,016h,012h,000h,00fh,003h,005h	; d48c  ..\32\..........
	defb 03bh,02fh,004h,00eh,03ah,042h,03bh,02fh,004h,00eh,000h,000h,03bh,02fh,000h,000h	; d49c  ;/..:B;/....;/..
	defb 02fh,02fh,018h,02ah,002h,00dh,032h,032h,03ch,045h,000h,00fh,04ch,047h,03bh,02fh	; d4ac  //.*..22<E..LG;/
	defb 004h,00eh,035h,034h,03bh,02fh,004h,00eh,035h,047h,014h,03ah,000h,00fh,02fh,02fh	; d4bc  ..54;/..5G.:..//
	defb 017h,02ch,002h,00dh,02dh,03dh,03eh,041h,000h,00fh,04eh,05fh,03bh,02fh,004h,00eh	; d4cc  .,..-=>A..N_;/..

; ----------------------------------------------------------------------
; DATOS casas_por_dentro: Cinco, de seis bytes; se usan cuatro
;   0xd4dc..0xd4fa  (30 bytes)
DATA_casas_por_dentro:
	defb 01ch,020h,020h,027h,006h,003h,01bh,021h,01fh,026h,006h,003h,01dh,022h,022h,028h	; d4dc  .  '...!.&...""(
	defb 006h,003h,01eh,023h,023h,029h,006h,003h,01bh,024h,025h,026h,006h,003h	; d4ec  ...##)...$%&..

; ----------------------------------------------------------------------
; DATOS ladron_y_guardian: Siete dibujos de 24 por 40, con su mascara
;   0xd4fa..0xdb8a  (1680 bytes)
DATA_ladron_y_guardian:
	defb 0ffh,0f1h,0ffh,000h,000h,000h,0ffh,0ceh,0ffh,000h,00eh,000h,0ffh,0b1h,07fh,000h	; d4fa  ................
	defb 031h,000h,0ffh,06fh,0bfh,000h,06fh,080h,0ffh,070h,0bfh,000h,070h,080h,0ffh,046h	; d50a  1..o..o..p..p..F
	defb 0bfh,000h,046h,080h,0ffh,04fh,07fh,000h,04fh,000h,0feh,089h,07fh,000h,089h,000h	; d51a  ..F..O..O.......
	defb 0feh,08bh,07fh,000h,08bh,000h,0feh,0c7h,07fh,000h,0c7h,000h,0fdh,078h,0bfh,001h	; d52a  .............x..
	defb 078h,080h,0fdh,096h,0bfh,001h,096h,080h,0fdh,07bh,07fh,001h,07bh,000h,0fdh,0edh	; d53a  x........{..{...
	defb 07fh,001h,0edh,000h,0fdh,0c5h,07fh,001h,0c5h,000h,0feh,0edh,07fh,000h,0edh,000h	; d54a  ................
	defb 0feh,0fdh,07fh,000h,0fdh,000h,0feh,0d5h,07fh,000h,0d5h,000h,0feh,0c7h,07fh,000h	; d55a  ................
	defb 0c7h,000h,0feh,0cfh,07fh,000h,0cfh,000h,0feh,0e3h,0bfh,000h,0e3h,080h,0feh,0e1h	; d56a  ................
	defb 0dfh,000h,0e1h,0c0h,0feh,0b2h,0efh,000h,0b2h,0e0h,0feh,0ech,0efh,000h,0ech,0e0h	; d57a  ................
	defb 0feh,09fh,097h,000h,09fh,090h,0feh,081h,06fh,000h,081h,000h,0feh,082h,0ffh,000h	; d58a  ........o.......
	defb 082h,000h,0ffh,042h,0ffh,000h,042h,000h,0ffh,062h,0ffh,000h,062h,000h,0ffh,042h	; d59a  ...B..B..b..b..B
	defb 0ffh,000h,042h,000h,0ffh,042h,0ffh,000h,042h,000h,0ffh,046h,0ffh,000h,046h,000h	; d5aa  ..B..B..B..F..F.
	defb 0ffh,04dh,0ffh,000h,04ch,000h,0ffh,045h,0ffh,000h,044h,000h,0ffh,07dh,0ffh,000h	; d5ba  .M..L..E..D..}..
	defb 07ch,000h,0ffh,075h,0ffh,000h,074h,000h,0ffh,074h,0ffh,000h,074h,000h,0ffh,07fh	; d5ca  |..u..t..t..t...
	defb 07fh,000h,07fh,000h,0ffh,07ch,0bfh,000h,07ch,080h,0ffh,077h,0bfh,000h,077h,080h	; d5da  .....|..|..w..w.
	defb 0ffh,0f1h,0ffh,000h,000h,000h,0ffh,0ceh,0ffh,000h,00eh,000h,0ffh,0b1h,07fh,000h	; d5ea  ................
	defb 031h,000h,0ffh,06fh,0bfh,000h,06fh,080h,0ffh,070h,0bfh,000h,070h,080h,0ffh,046h	; d5fa  1..o..o..p..p..F
	defb 0bfh,000h,046h,080h,0ffh,04fh,07fh,000h,04fh,000h,0feh,089h,07fh,000h,089h,000h	; d60a  ..F..O..O.......
	defb 0feh,08bh,07fh,000h,08bh,000h,0ffh,04fh,07fh,000h,04fh,000h,0feh,0b0h,0bfh,000h	; d61a  .......O..O.....
	defb 0b0h,080h,0fdh,027h,0bfh,001h,027h,080h,0fdh,07dh,07fh,001h,07dh,000h,0fdh,0cdh	; d62a  ...'..'..}..}...
	defb 0bfh,001h,0cdh,080h,0feh,087h,0bfh,000h,087h,080h,0fdh,0ceh,0b7h,001h,0ceh,080h	; d63a  ................
	defb 0fdh,0feh,08bh,001h,0feh,088h,0fdh,0b7h,0fdh,001h,0b7h,0fch,0feh,0c8h,0f3h,000h	; d64a  ................
	defb 0c8h,0f0h,0feh,0c0h,0afh,000h,0c0h,0a0h,0feh,0e0h,0afh,000h,0e0h,0a0h,0feh,09fh	; d65a  ................
	defb 0efh,000h,09fh,0e0h,0feh,0f1h,0dfh,000h,0f1h,0c0h,0feh,08fh,0bfh,000h,08fh,080h	; d66a  ................
	defb 0feh,080h,0bfh,000h,080h,080h,0ffh,042h,05fh,000h,042h,040h,0ffh,042h,05fh,000h	; d67a  .......B_.B@.B_.
	defb 042h,040h,0ffh,0a1h,02fh,000h,021h,020h,0ffh,0b1h,02fh,000h,031h,020h,0ffh,0b1h	; d68a  B@../.! ../.1 ..
	defb 02fh,000h,031h,020h,0ffh,0a3h,05fh,000h,023h,040h,0ffh,0a6h,0bfh,000h,026h,080h	; d69a  /.1 .._.#@....&.
	defb 0ffh,073h,07fh,000h,073h,000h,0ffh,07eh,0ffh,000h,07eh,000h,0ffh,07eh,0ffh,000h	; d6aa  .s..s..~..~..~..
	defb 07eh,000h,0ffh,075h,0ffh,000h,074h,000h,0ffh,0b5h,0ffh,000h,034h,000h,0ffh,0beh	; d6ba  ~..u..t.....4...
	defb 0ffh,000h,03eh,000h,0ffh,0bdh,07fh,000h,03dh,000h,0ffh,0cfh,07fh,000h,00fh,000h	; d6ca  ..>.....=.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f1h,0ffh,000h,000h,000h,0ffh,0ceh,0ffh,000h	; d6da  ................
	defb 00eh,000h,0ffh,0b1h,07fh,000h,031h,000h,0ffh,06fh,0bfh,000h,06fh,080h,0ffh,070h	; d6ea  ......1..o..o..p
	defb 0bfh,000h,070h,080h,0ffh,046h,0bfh,000h,046h,080h,0feh,08fh,07fh,000h,08fh,000h	; d6fa  ..p..F..F.......
	defb 0feh,089h,07fh,000h,089h,000h,0feh,08bh,07fh,000h,08bh,000h,0feh,0c7h,07fh,000h	; d70a  ................
	defb 0c7h,000h,0feh,0b0h,0bfh,000h,0b0h,080h,0fdh,04eh,0bfh,001h,04eh,080h,0fdh,07dh	; d71a  .........N..N..}
	defb 06fh,001h,07dh,000h,0fah,0e6h,093h,002h,0e6h,090h,0fbh,0c6h,0bdh,003h,0c6h,0bch	; d72a  o.}.............
	defb 0fah,0efh,0fbh,002h,0efh,0f8h,0f4h,0dbh,0ebh,004h,0dbh,0e8h,0f4h,0e7h,02bh,004h	; d73a  ..............+.
	defb 0e7h,028h,0fah,0a2h,037h,002h,0a2h,030h,0fdh,0b2h,02fh,001h,0b2h,020h,0feh,058h	; d74a  .(..7..0../.. .X
	defb 0dfh,000h,058h,0c0h,0ffh,07fh,0bfh,000h,07fh,080h,0ffh,042h,0bfh,000h,042h,080h	; d75a  ..X........B..B.
	defb 0ffh,07fh,0bfh,000h,07fh,080h,0ffh,040h,0bfh,000h,040h,080h,0ffh,041h,0bfh,000h	; d76a  .......@..@..A..
	defb 041h,080h,0ffh,041h,05fh,000h,041h,040h,0feh,081h,05fh,000h,081h,040h,0feh,082h	; d77a  A..A_.A@.._..@..
	defb 02fh,000h,082h,020h,0fch,082h,02fh,000h,082h,020h,0c3h,0c7h,017h,003h,0c7h,010h	; d78a  /.. ../.. ......
	defb 0bfh,009h,097h,03fh,009h,090h,0bch,095h,017h,03ch,091h,010h,0d7h,0eeh,0f7h,017h	; d79a  ...?.....<......
	defb 0e0h,0f0h,0b8h,01eh,0d7h,038h,000h,0d0h,0abh,0feh,0d3h,028h,000h,0d0h,0b7h,0feh	; d7aa  .....8.....(....
	defb 0edh,030h,000h,0ech,08fh,0feh,0feh,000h,000h,0feh,0ffh,0feh,0deh,000h,000h,0deh	; d7ba  .0..............
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f1h,0ffh,000h	; d7ca  ................
	defb 000h,000h,0ffh,0ceh,0ffh,000h,00eh,000h,0ffh,0b1h,07fh,000h,031h,000h,0ffh,06fh	; d7da  ............1..o
	defb 0bfh,000h,06fh,080h,0ffh,070h,0bfh,000h,070h,080h,0ffh,046h,0bfh,000h,046h,080h	; d7ea  ..o..p..p..F..F.
	defb 0ffh,04fh,07fh,000h,04fh,000h,0feh,089h,07fh,000h,089h,000h,0feh,08bh,07fh,000h	; d7fa  .O..O...........
	defb 08bh,000h,0feh,0c7h,07fh,000h,0c7h,000h,0fdh,078h,0bfh,001h,078h,080h,0fdh,01eh	; d80a  .........x..x...
	defb 0bfh,001h,01eh,080h,0fah,079h,07fh,002h,079h,000h,0fbh,0e5h,08fh,003h,0e5h,080h	; d81a  .....y..y.......
	defb 0fdh,0c4h,0b7h,001h,0c4h,0b0h,0feh,06ch,0ebh,000h,06ch,0e8h,0feh,0bch,0abh,000h	; d82a  .......l..l.....
	defb 0bch,0a8h,0feh,089h,0b7h,000h,089h,0b0h,0fdh,011h,0cfh,001h,011h,0c0h,0fdh,03eh	; d83a  ...............>
	defb 0bfh,001h,03eh,080h,0fdh,007h,0bfh,001h,007h,080h,0feh,085h,0dfh,000h,085h,0c0h	; d84a  ..>.............
	defb 0feh,0f9h,0afh,000h,0f9h,0a0h,0ffh,04fh,08fh,000h,04fh,080h,0ffh,060h,0bfh,000h	; d85a  .......O..O..`..
	defb 060h,080h,0ffh,0a0h,05fh,000h,020h,040h,0ffh,070h,02fh,000h,070h,020h,0ffh,05ch	; d86a  `..._. @.p/.p .\
	defb 02fh,000h,05ch,020h,080h,0c8h,017h,000h,0c8h,010h,07fh,046h,097h,07fh,046h,090h	; d87a  /.\ .......F..F.
	defb 07eh,009h,0d7h,07eh,009h,0d0h,032h,016h,097h,032h,010h,090h,06fh,0eeh,0f7h,06fh	; d88a  ~..~..2..2..o..o
	defb 0e0h,0f0h,070h,01eh,0d7h,070h,000h,0d0h,06fh,0feh,0f7h,060h,000h,0f0h,01fh,0feh	; d89a  ..p..p..o..`....
	defb 0ebh,000h,000h,0e8h,0ffh,0feh,0f5h,000h,000h,0f4h,0ffh,0feh,0ddh,000h,000h,0dch	; d8aa  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h,0ffh,000h	; d8ba  ................
	defb 000h,000h,0ffh,0bbh,0ffh,000h,038h,000h,0ffh,045h,0ffh,000h,044h,000h,0feh,0aeh	; d8ca  ......8..E..D...
	defb 0ffh,000h,0aeh,000h,0feh,0f2h,0ffh,000h,0f2h,000h,0fch,0feh,0ffh,000h,0feh,000h	; d8da  ................
	defb 0fbh,07fh,07fh,003h,07fh,000h,0f4h,01ch,0bfh,004h,01ch,080h,0e8h,000h,05fh,008h	; d8ea  .............._.
	defb 000h,040h,0e8h,001h,05fh,008h,001h,040h,0d8h,044h,0c7h,018h,044h,0c0h,0d4h,082h	; d8fa  .@.._..@.D..D...
	defb 0bbh,014h,082h,0b8h,0d1h,082h,0edh,011h,082h,0ech,0d0h,082h,085h,010h,082h,084h	; d90a  ................
	defb 0d1h,03dh,0a5h,011h,03dh,0a4h,0ebh,081h,0fbh,00bh,081h,0f8h,0e8h,0c3h,007h,008h	; d91a  .=..=...........
	defb 0c3h,000h,0f4h,0b7h,07fh,004h,0b7h,000h,0fbh,04ah,0ffh,003h,04ah,000h,0fdh,08dh	; d92a  .........J..J...
	defb 07fh,001h,08dh,000h,0fdh,099h,07fh,001h,099h,000h,0fbh,076h,0ffh,003h,076h,000h	; d93a  ...........v..v.
	defb 0fah,082h,0ffh,002h,082h,000h,0fah,081h,07fh,002h,081h,000h,0fdh,0c1h,07fh,001h	; d94a  ................
	defb 0c1h,000h,0fdh,060h,0bfh,001h,060h,080h,0feh,0b8h,0bfh,000h,038h,080h,0ffh,0b1h	; d95a  ...`..`.....8...
	defb 0bfh,000h,031h,080h,0ffh,0b0h,0bfh,000h,030h,080h,0ffh,050h,0bfh,000h,050h,080h	; d96a  ..1.....0..P..P.
	defb 0feh,090h,0bfh,000h,090h,080h,0fch,088h,0bfh,000h,088h,080h,0fbh,01ah,0bfh,003h	; d97a  ................
	defb 01ah,080h,0f5h,05dh,09fh,005h,05dh,080h,0f5h,0afh,0efh,005h,0afh,0e0h,0f7h,0cbh	; d98a  ...]..].........
	defb 0afh,007h,0cbh,0a0h,0fah,0cdh,0dfh,002h,0cdh,0c0h,0fbh,0d6h,03fh,003h,0c6h,000h	; d99a  ............?...
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h,0ffh,000h	; d9aa  ................
	defb 000h,000h,0ffh,0bbh,0ffh,000h,038h,000h,0ffh,045h,0ffh,000h,044h,000h,0feh,0aeh	; d9ba  ......8..E..D...
	defb 0ffh,000h,0aeh,000h,0feh,0f2h,0ffh,000h,0f2h,000h,0fch,0feh,0ffh,000h,0feh,000h	; d9ca  ................
	defb 0fbh,07eh,0ffh,003h,07eh,000h,0f4h,01fh,07fh,004h,01fh,000h,0e8h,001h,0bfh,008h	; d9da  .~..~...........
	defb 001h,080h,0e8h,040h,0bfh,008h,040h,080h,0d8h,044h,0bfh,018h,044h,080h,0d5h,082h	; d9ea  ...@..@..D..D...
	defb 0bfh,015h,082h,080h,0d0h,082h,0bfh,010h,082h,080h,0d3h,0ceh,09fh,013h,0ceh,080h	; d9fa  ................
	defb 0d4h,073h,0efh,014h,073h,0e0h,0d0h,021h,037h,010h,021h,030h,0e8h,051h,097h,008h	; da0a  .s..s..!7.!0.Q..
	defb 051h,090h,0f7h,0f3h,0b7h,007h,0f3h,0b0h,0f9h,05fh,06fh,001h,05fh,060h,0fah,0fbh	; da1a  Q........_o._`..
	defb 01fh,002h,0fbh,000h,0fah,086h,0ffh,002h,086h,000h,0fah,086h,0ffh,002h,086h,000h	; da2a  ................
	defb 0fbh,002h,0ffh,003h,002h,000h,0fdh,002h,0ffh,001h,002h,000h,0fdh,082h,0ffh,001h	; da3a  ................
	defb 082h,000h,0feh,082h,0ffh,000h,082h,000h,0feh,085h,0ffh,000h,084h,000h,0feh,0c5h	; da4a  ................
	defb 0ffh,000h,0c4h,000h,0feh,08dh,0ffh,000h,08ch,000h,0feh,08bh,0ffh,000h,088h,000h	; da5a  ................
	defb 0feh,08bh,0ffh,000h,088h,000h,0feh,08bh,0ffh,000h,088h,000h,0feh,0abh,0ffh,000h	; da6a  ................
	defb 0a8h,000h,0feh,0dbh,0ffh,000h,0d8h,000h,0ffh,07bh,0ffh,000h,078h,000h,0feh,0dch	; da7a  .........{..x...
	defb 0ffh,000h,0dch,000h,0feh,0b3h,07fh,000h,0b3h,000h,0feh,0ffh,07fh,000h,0ffh,000h	; da8a  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h,0ffh,000h	; da9a  ................
	defb 000h,000h,0ffh,0bbh,0ffh,000h,038h,000h,0ffh,045h,0ffh,000h,044h,000h,0feh,0aeh	; daaa  ......8..E..D...
	defb 0ffh,000h,0aeh,000h,0feh,0f2h,0ffh,000h,0f2h,000h,0feh,0feh,0ffh,000h,0feh,000h	; daba  ................
	defb 0fdh,0beh,0ffh,001h,0beh,000h,0fah,05eh,0ffh,002h,05eh,000h,0f4h,001h,07fh,004h	; daca  .......^..^.....
	defb 001h,000h,0f4h,021h,07fh,004h,021h,000h,0f6h,022h,0bfh,006h,022h,080h,0e8h,0cch	; dada  ...!..!..".."...
	defb 0bfh,008h,0cch,080h,0e8h,052h,0bfh,008h,052h,080h,0e8h,0f1h,0bfh,008h,0f1h,080h	; daea  .....R..R.......
	defb 0edh,053h,0bfh,00dh,053h,080h,0e8h,02fh,07fh,008h,02fh,000h,0f4h,03dh,07fh,004h	; dafa  .S..S../../..=..
	defb 03dh,000h,0f4h,0f3h,0bfh,004h,0f3h,080h,0fbh,08ch,0bfh,003h,08ch,080h,0fah,072h	; db0a  =..............r
	defb 0bfh,002h,072h,080h,0fah,0c9h,07fh,002h,0c9h,000h,0fah,087h,07fh,002h,087h,000h	; db1a  ..r.............
	defb 0fah,086h,0bfh,002h,086h,080h,0fdh,004h,0bfh,001h,004h,080h,0fdh,004h,05fh,001h	; db2a  .............._.
	defb 004h,040h,0fdh,084h,05fh,001h,084h,040h,0feh,084h,05fh,000h,084h,040h,0feh,0cch	; db3a  .@.._..@.._..@..
	defb 02fh,000h,0cch,020h,0feh,0ceh,02fh,000h,0ceh,020h,0feh,09dh,02fh,000h,09dh,020h	; db4a  /.. ../.. ../.. 
	defb 0fdh,00ah,02fh,001h,00ah,020h,0fdh,00ah,02fh,001h,00ah,020h,0fah,092h,0afh,002h	; db5a  ../.. ../.. ....
	defb 092h,0a0h,0fbh,0d3h,06fh,003h,0d3h,060h,0f6h,0edh,0cfh,006h,0e1h,0c0h,0f5h,0cbh	; db6a  ....o..`........
	defb 073h,005h,0c3h,070h,0fbh,0b2h,0cdh,003h,0b2h,0cch,0fch,0f3h,0fdh,000h,0f3h,0fch	; db7a  s..p............

; ----------------------------------------------------------------------
; DATOS confidente: Tres de 24 por 40
;   0xdb8a..0xde5a  (720 bytes)
DATA_confidente:
	defb 0ffh,0e1h,0ffh,000h,000h,000h,0ffh,0deh,0ffh,000h,01eh,000h,0ffh,0b1h,07fh,000h	; db8a  ................
	defb 031h,000h,0ffh,07fh,0bfh,000h,07fh,080h,0feh,0c1h,0bfh,000h,0c1h,080h,0feh,0e3h	; db9a  1...............
	defb 05fh,000h,0e3h,040h,0ffh,043h,07fh,000h,043h,040h,0ffh,053h,0dfh,000h,053h,0c0h	; dbaa  _..@.C..C@.S..S.
	defb 0feh,0e2h,0bfh,000h,0e2h,080h,0feh,0b3h,0bfh,000h,0b3h,080h,0fdh,08ch,0dfh,001h	; dbba  ................
	defb 08ch,0c0h,0fdh,063h,05fh,001h,063h,040h,0fah,0fch,0dfh,002h,0fch,0c0h,0fah,093h	; dbca  ...c_.c@........
	defb 0bfh,002h,093h,080h,0fbh,009h,0bfh,003h,009h,080h,0f5h,009h,0bfh,005h,009h,080h	; dbda  ................
	defb 0f5h,009h,0bfh,005h,009h,080h,0fah,008h,0bfh,002h,008h,080h,0fah,018h,0bfh,002h	; dbea  ................
	defb 018h,080h,0fah,038h,0dfh,002h,038h,0c0h,0fah,00fh,0dfh,002h,00fh,0c0h,0fbh,012h	; dbfa  ...8..8.........
	defb 0dfh,003h,012h,0c0h,0fdh,005h,0dfh,001h,005h,0c0h,0fdh,0c5h,05fh,001h,0c5h,040h	; dc0a  ............_..@
	defb 0fdh,07dh,05fh,001h,07dh,040h,0fdh,007h,0dfh,001h,007h,0c0h,0fdh,000h,0dfh,001h	; dc1a  .}_.}@..........
	defb 000h,0c0h,0fbh,000h,0dfh,003h,000h,0c0h,0fbh,080h,0dfh,003h,080h,0c0h,0fbh,000h	; dc2a  ................
	defb 0dfh,003h,000h,0c0h,0fah,001h,05fh,002h,001h,040h,0fah,001h,05fh,002h,001h,040h	; dc3a  ......_..@.._..@
	defb 0fbh,008h,06fh,003h,008h,060h,0fah,000h,06fh,002h,000h,060h,0f6h,000h,02fh,006h	; dc4a  ..o..`..o..`../.
	defb 000h,020h,0f4h,012h,02fh,004h,012h,020h,0efh,021h,0efh,00fh,021h,0e0h,0ebh,0ffh	; dc5a  . ../.. .!..!...
	defb 0d7h,00bh,0ffh,0d0h,0efh,043h,06bh,00fh,043h,068h,0f3h,0ddh,0fbh,003h,0c1h,0f8h	; dc6a  .....Ck.Ch......
	defb 0ffh,0c3h,0ffh,000h,000h,000h,0ffh,0bdh,0ffh,000h,03ch,000h,0ffh,062h,0ffh,000h	; dc7a  ..........<..b..
	defb 062h,000h,0feh,0ffh,07fh,000h,0ffh,000h,0fdh,083h,07fh,001h,083h,000h,0fdh,0c6h	; dc8a  b...............
	defb 0bfh,001h,0c6h,080h,0feh,086h,0bfh,000h,086h,080h,0feh,0a7h,0bfh,000h,0a7h,080h	; dc9a  ................
	defb 0feh,0c5h,07fh,000h,0c5h,000h,0feh,0e7h,07fh,000h,0e7h,000h,0fdh,099h,0bfh,001h	; dcaa  ................
	defb 099h,080h,0fdh,052h,0bfh,001h,052h,080h,0fdh,07ch,0bfh,001h,07ch,080h,0fah,0cfh	; dcba  ...R..R..|..|...
	defb 0bfh,002h,0cfh,080h,0fah,085h,0bfh,002h,085h,080h,0fbh,084h,0bfh,003h,084h,080h	; dcca  ................
	defb 0fbh,014h,0bfh,003h,014h,080h,0fdh,00ch,0bfh,001h,00ch,080h,0fdh,008h,0bfh,001h	; dcda  ................
	defb 008h,080h,0fdh,018h,0bfh,001h,018h,080h,0fdh,038h,0bfh,001h,038h,080h,0fdh,08ch	; dcea  .........8..8...
	defb 05fh,001h,08ch,040h,0fdh,084h,05fh,001h,084h,040h,0fdh,04eh,05fh,001h,04eh,040h	; dcfa  _..@.._..@.N_.N@
	defb 0fdh,04bh,05fh,001h,04bh,040h,0fdh,03ah,0dfh,001h,03ah,0c0h,0fdh,014h,0dfh,001h	; dd0a  .K_.K@.:..:.....
	defb 014h,0c0h,0fdh,00fh,05fh,001h,00fh,040h,0fdh,040h,05fh,001h,040h,040h,0fdh,044h	; dd1a  ...._..@.@_.@@.D
	defb 05fh,001h,044h,040h,0fdh,004h,05fh,001h,004h,040h,0fdh,080h,05fh,001h,080h,040h	; dd2a  _.D@.._..@.._..@
	defb 0fdh,084h,05fh,001h,084h,040h,0fdh,000h,05fh,001h,000h,040h,0fdh,080h,05fh,001h	; dd3a  .._..@.._..@.._.
	defb 080h,040h,0fbh,000h,05fh,003h,000h,040h,0fah,012h,05fh,002h,012h,040h,0fbh,03eh	; dd4a  .@.._..@.._..@.>
	defb 05fh,003h,03eh,040h,0fbh,0dbh,0bfh,003h,0dbh,080h,0fch,07eh,07fh,000h,07eh,000h	; dd5a  _.>@.......~..~.
	defb 0ffh,0e1h,0ffh,000h,000h,000h,0ffh,0deh,0ffh,000h,01eh,000h,0ffh,0b1h,07fh,000h	; dd6a  ................
	defb 031h,000h,0ffh,07fh,0bfh,000h,07fh,080h,0feh,0c1h,0bfh,000h,0c1h,080h,0feh,0e3h	; dd7a  1...............
	defb 05fh,000h,0e3h,040h,0ffh,043h,05fh,000h,043h,040h,0ffh,053h,0dfh,000h,053h,0c0h	; dd8a  _..@.C_.C@.S..S.
	defb 0feh,0e2h,0bfh,000h,0e2h,080h,0feh,0b3h,0bfh,000h,0b3h,080h,0fdh,08fh,0bfh,001h	; dd9a  ................
	defb 08fh,080h,0fdh,052h,0dfh,001h,052h,0c0h,0fah,06ch,05fh,002h,06ch,040h,0fah,0f7h	; ddaa  ...R..R..l_.l@..
	defb 05fh,002h,0f7h,040h,0fbh,0c9h,0bfh,003h,0c9h,080h,0fdh,085h,0bfh,001h,085h,080h	; ddba  _..@............
	defb 0fdh,084h,0bfh,001h,084h,080h,0fdh,008h,09fh,001h,008h,080h,0fdh,009h,0efh,001h	; ddca  ................
	defb 009h,0e0h,0fdh,088h,0d7h,001h,088h,0d0h,0fdh,012h,0abh,001h,012h,0a8h,0fdh,032h	; ddda  ...............2
	defb 0abh,001h,032h,0a8h,0fdh,010h,0f7h,001h,010h,0f0h,0fdh,014h,08fh,001h,014h,080h	; ddea  ..2.............
	defb 0fdh,010h,05fh,001h,010h,040h,0fdh,030h,05fh,001h,030h,040h,0fbh,0d0h,05fh,003h	; ddfa  .._..@.0_.0@.._.
	defb 0d0h,040h,0fbh,030h,05fh,003h,030h,040h,0fah,0f0h,05fh,002h,0f0h,040h,0fah,064h	; de0a  .@.0_.0@.._..@.d
	defb 05fh,002h,064h,040h,0fah,000h,05fh,002h,000h,040h,0fah,000h,05fh,002h,000h,040h	; de1a  _.d@.._..@.._..@
	defb 0fah,002h,02fh,002h,002h,020h,0f5h,002h,02fh,007h,002h,020h,0f7h,020h,0afh,007h	; de2a  ../.. ../.. . ..
	defb 020h,0a0h,0f6h,000h,05fh,006h,000h,040h,0f5h,010h,0efh,005h,010h,0e0h,0f7h,0ffh	; de3a   ..._..@........
	defb 0b7h,007h,0ffh,0b0h,0ebh,045h,06fh,00bh,045h,060h,0f7h,0e7h,09fh,007h,0e7h,080h	; de4a  .....Eo.E`......

; ----------------------------------------------------------------------
; DATOS los_de_dentro: Las cuatro fichas de la casa en la que estas
;   0xde5a..0xde82  (40 bytes)
DATA_los_de_dentro:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de7a  ........

; ----------------------------------------------------------------------
; DATOS puntos_del_final: Zoraida
;   0xde82..0xf682  (6144 bytes)
DATA_puntos_del_final:
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0efh,0ffh,0f7h,0fbh,0fbh	; de82  ................
	defb 0fdh,0fdh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; de92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dea2  ................
	defb 000h,000h,001h,003h,007h,006h,033h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; deb2  ......3.........
	defb 0f6h,0fah,0fdh,0fdh,0bah,0bdh,0feh,0fdh,0fch,0feh,0feh,0ffh,0ffh,0feh,0fch,0ffh	; dec2  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,07fh,0bfh,0fdh,000h,000h,000h,003h,008h,010h,024h,008h	; ded2  ..............$.
	defb 058h,050h,004h,004h,008h,008h,091h,011h,011h,010h,050h,030h,020h,004h,044h,040h	; dee2  XP........P0 .D@
	defb 048h,010h,010h,00ch,082h,002h,000h,020h,000h,001h,000h,002h,000h,000h,000h,000h	; def2  H...... ........
	defb 0ffh,0ffh,07fh,07fh,0ffh,05fh,03fh,07fh,0afh,01fh,05dh,037h,017h,08fh,05fh,08bh	; df02  ....._?...]7.._.
	defb 0afh,0dfh,08fh,0dfh,0efh,0efh,0ffh,03fh,000h,000h,0f8h,01eh,03fh,03dh,070h,06eh	; df12  .......?....?=pn
	defb 0c7h,0a3h,02ch,05fh,0feh,0bch,0b6h,0bah,07ah,07ch,05ch,05ch,03eh,03eh,076h,076h	; df22  ..,_....z|\\>>vv
	defb 066h,0e6h,0c6h,0ceh,0cdh,0ech,038h,001h,03fh,07eh,000h,008h,090h,030h,090h,030h	; df32  f.....8.?~...0.0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0afh,0ffh,0fdh,0ffh,017h,0fdh,0ffh,0feh,083h,030h,0ffh	; df42  ..............0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,040h	; df52  ...............@
	defb 080h,0c0h,0c0h,040h,000h,080h,000h,080h,0c0h,0c0h,040h,000h,000h,000h,080h,0c0h	; df62  ...@......@.....
	defb 060h,060h,0a0h,0c0h,0d0h,0b8h,07ch,0f8h,006h,000h,008h,020h,000h,000h,000h,000h	; df72  ``....|.... ....
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0bfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0ffh	; df82  ................
	defb 0dfh,0dfh,0ffh,0dfh,0dfh,0dfh,0ffh,0ffh,0feh,0e9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; df92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dfa2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,01eh,01dh,038h,030h,070h,060h	; dfb2  ............80p`
	defb 0fah,0feh,0feh,0fah,0feh,0fah,0fdh,0fch,0fdh,0f8h,0fdh,0f8h,0fch,0fdh,0fdh,0ffh	; dfc2  ................
	defb 0f5h,0fdh,0fbh,0f3h,0fbh,0f3h,0fbh,0fbh,0fbh,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dfd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dfe2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,030h,078h,01ch,00ch	; dff2  ............0x..
	defb 0ffh,07fh,0cdh,05fh,0f7h,064h,01fh,03fh,0ffh,0ffh,0e1h,09ah,0ffh,0ffh,0c1h,000h	; e002  ..._.d.?........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e012  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e022  ................
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e032  ................
	defb 0ffh,0fdh,0ffh,07fh,0fbh,0fbh,07fh,0f7h,0f7h,0ffh,0efh,0efh,0ffh,0dfh,0dfh,0ffh	; e042  ................
	defb 0deh,0deh,0ffh,0ddh,0dfh,0dbh,0dfh,0d7h,01fh,000h,000h,000h,000h,000h,000h,000h	; e052  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e062  ................
	defb 000h,000h,000h,040h,000h,000h,000h,001h,008h,000h,000h,000h,000h,000h,000h,000h	; e072  ...@............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0fbh,0dfh,0ffh,0bfh,0bdh,0feh,05fh,0fah	; e082  .............._.
	defb 0dch,0feh,0f8h,0fdh,0f1h,0e3h,0d3h,0a3h,0f8h,000h,000h,000h,000h,000h,000h,000h	; e092  ................
	defb 000h,000h,000h,000h,000h,000h,02ch,008h,000h,000h,008h,008h,000h,000h,000h,000h	; e0a2  ......,.........
	defb 000h,000h,000h,060h,000h,000h,008h,001h,008h,020h,001h,008h,010h,024h,040h,002h	; e0b2  ...`..... ...$@.
	defb 07fh,0beh,0fdh,0fah,0fch,0d5h,0e9h,0f3h,0dbh,0a7h,0d7h,0ach,05fh,09fh,03fh,03fh	; e0c2  ............_.??
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e0d2  ................
	defb 000h,000h,000h,000h,000h,000h,04bh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e0e2  ......K.........
	defb 000h,000h,000h,000h,04dh,010h,008h,000h,001h,011h,083h,008h,002h,048h,000h,020h	; e0f2  ....M........H. 
	defb 03fh,07fh,07fh,0ffh,0ffh,0feh,0ffh,0fdh,07bh,0ffh,0f7h,0efh,0efh,0ffh,0dfh,0ffh	; e102  ?.......{.......
	defb 0bfh,0bfh,0bfh,0feh,0fdh,0fbh,0bfh,0f3h,00fh,000h,000h,000h,000h,000h,000h,000h	; e112  ................
	defb 000h,000h,000h,000h,000h,000h,050h,000h,000h,000h,080h,008h,018h,090h,028h,000h	; e122  ......P.......(.
	defb 008h,020h,010h,000h,0dfh,0b5h,012h,005h,04ah,065h,08dh,043h,00dh,022h,055h,062h	; e132  . ......Je.C."Ub
	defb 0dfh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0fah,0fdh,0fdh,0fbh,0f7h,0eeh,0fch,0dah	; e142  ................
	defb 0ach,074h,0f1h,0e9h,0f3h,0a7h,04fh,08fh,0c0h,000h,000h,000h,000h,000h,000h,000h	; e152  .t....O.........
	defb 000h,004h,000h,004h,000h,000h,083h,000h,020h,011h,009h,094h,008h,000h,000h,004h	; e162  ........ .......
	defb 006h,022h,000h,000h,03ah,0a8h,0b1h,000h,000h,004h,00ch,012h,020h,010h,020h,000h	; e172  ."..:....... . .
	defb 0fbh,0ffh,0f7h,0ffh,0ddh,0fah,0bch,068h,0b2h,054h,0a3h,053h,087h,08fh,02fh,09fh	; e182  .......h.T.S../.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; e192  ................
	defb 000h,001h,000h,020h,000h,000h,0c7h,073h,019h,027h,009h,015h,008h,025h,00bh,055h	; e1a2  ... ...s.'...%.U
	defb 009h,02eh,00ch,000h,0dah,000h,080h,000h,008h,000h,0c2h,000h,000h,088h,020h,000h	; e1b2  .............. .
	defb 0e8h,075h,0e7h,057h,0bfh,00fh,09fh,0ffh,07fh,0feh,0fdh,0ffh,0f7h,07fh,0dfh,0ffh	; e1c2  .u.W............
	defb 0ffh,0ffh,0ffh,0bfh,0bch,0fbh,0b6h,0afh,03fh,000h,000h,000h,000h,000h,000h,000h	; e1d2  ........?.......
	defb 000h,010h,010h,000h,000h,000h,067h,044h,020h,010h,004h,048h,000h,000h,000h,000h	; e1e2  ......gD ..H....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,002h,002h	; e1f2  ................
	defb 0ffh,0ffh,0fdh,0ffh,0f7h,0efh,0dfh,0bfh,07fh,0ffh,0ffh,0ffh,0feh,0edh,0ebh,0f5h	; e202  ................
	defb 0a2h,0c8h,0e6h,04ch,0a1h,04bh,087h,01fh,080h,000h,000h,000h,000h,000h,000h,000h	; e212  ...L.K..........
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e222  ................
	defb 000h,000h,000h,000h,000h,000h,006h,018h,026h,05fh,0beh,0bfh,07fh,07fh,0ffh,0fbh	; e232  ........&_......
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0f8h,0f4h,0e0h,0c2h,0a4h,044h,0a0h,041h,007h	; e242  ............D.A.
	defb 00fh,05fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,003h,017h	; e252  ._?.............
	defb 013h,007h,003h,016h,013h,002h,013h,006h,000h,002h,004h,00ah,015h,010h,030h,020h	; e262  ..............0 
	defb 040h,020h,044h,049h,005h,042h,004h,005h,01dh,047h,0eeh,0ffh,0ffh,0ffh,0ffh,0ffh	; e272  @ DI.B...G......
	defb 0fah,0f4h,0eah,0d4h,080h,048h,010h,004h,029h,057h,02fh,09fh,07fh,0ffh,0ffh,0ffh	; e282  .....H..)W/.....
	defb 0ffh,0fah,07ch,0d3h,045h,09ah,06ch,052h,0ffh,000h,000h,000h,000h,020h,07ch,06fh	; e292  ..|.E.lR..... |o
	defb 0eah,07fh,0fah,0bfh,0beh,0ebh,0eeh,001h,0dch,012h,005h,000h,044h,0aeh,004h,000h	; e2a2  ............D...
	defb 004h,00ch,03eh,0e5h,04ch,0f2h,01ch,0fch,0fch,0f8h,0f9h,0b1h,0c3h,0b9h,0b3h,0ffh	; e2b2  ..>.L...........
	defb 002h,024h,05bh,037h,04fh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f2h,04dh	; e2c2  .$[7O..........M
	defb 092h,028h,0d0h,0a9h,053h,08fh,01fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; e2d2  .(..S...........
	defb 0ffh,0edh,096h,0aah,081h,0dfh,0bah,08ch,044h,0d9h,0bbh,0d9h,07bh,0b9h,03fh,059h	; e2e2  ........D...{.?Y
	defb 03bh,03bh,07dh,001h,02ah,07fh,07fh,0bfh,000h,000h,0e0h,0f8h,0f8h,0fch,0fch,0fch	; e2f2  ;;}.*...........
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0beh,0f1h,0e0h,04ch,020h,052h,007h	; e302  ............L R.
	defb 00fh,03fh,077h,0f7h,0ffh,0f6h,0fdh,0feh,0fbh,0ffh,0fdh,0beh,0fbh,0eah,0f7h,0ddh	; e312  .?w.............
	defb 072h,0a8h,0d0h,080h,02ah,0fch,000h,000h,015h,0bfh,07fh,0e7h,0efh,0d7h,0ffh,0ffh	; e322  r...*...........
	defb 0ffh,0ffh,06ah,003h,0deh,0ffh,0feh,0feh,0feh,0feh,0ffh,0beh,05fh,0feh,0feh,0feh	; e332  ..j........._...
	defb 0efh,0dfh,0ffh,0ffh,0fdh,0fah,0e4h,0d0h,029h,082h,007h,05fh,0bfh,07fh,0ffh,0f6h	; e342  ........).._....
	defb 0fdh,0e8h,0b3h,04ch,032h,0e4h,0d0h,043h,0fah,07dh,0f2h,0b6h,078h,0b0h,058h,0a0h	; e352  ...L2..C.}..x.X.
	defb 000h,000h,000h,000h,000h,002h,005h,0afh,07fh,0fdh,0dfh,0afh,0ffh,0ffh,0ffh,0ffh	; e362  ................
	defb 0efh,0ffh,0ffh,00bh,0b6h,07fh,0ffh,07fh,0ffh,07fh,07fh,0fdh,07bh,0fdh,07bh,0dfh	; e372  ............{.{.
	defb 0f2h,0edh,09ah,020h,014h,02bh,057h,01fh,07fh,0ffh,0ffh,0fdh,0dah,0e9h,057h,08ch	; e382  ... .+W.......W.
	defb 03eh,0c4h,020h,083h,04fh,03fh,0ffh,0ffh,0dbh,0beh,05fh,02dh,0aah,015h,082h,000h	; e392  >. .O?...._-....
	defb 000h,000h,060h,002h,055h,0ach,0fbh,0f7h,0f7h,0fbh,0f7h,0ffh,0f3h,077h,0fbh,0f7h	; e3a2  ..`.U........w..
	defb 0fbh,0f7h,0f2h,020h,0d5h,0ffh,0ffh,0ffh,0e7h,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e3b2  ... ............
	defb 083h,02fh,05fh,0bfh,0ffh,0ffh,0ffh,0fdh,0ffh,0d9h,0e7h,01ah,065h,0a2h,050h,003h	; e3c2  ./_.........e.P.
	defb 04fh,0bfh,0feh,0ech,073h,0d6h,07dh,0f2h,07fh,0aeh,0fdh,02ah,051h,00ah,008h,000h	; e3d2  O...s.}....*Q...
	defb 000h,000h,005h,0aah,0ffh,051h,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ebh,0d7h,0ffh	; e3e2  .....Q..........
	defb 0ffh,0ffh,0ffh,09dh,0ffh,0efh,0f7h,0ffh,0ffh,0feh,0ffh,0ffh,0dfh,0bfh,05fh,0ffh	; e3f2  .............._.
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ech,0d2h,060h,081h,008h,017h,02fh,03eh,0f5h,0e8h	; e402  ........`.../>..
	defb 0f4h,0a3h,04dh,0f2h,0a0h,087h,02fh,0bfh,0ebh,0ddh,0eah,0d4h,0eah,0d1h,0ech,08ah	; e412  ..M.../.........
	defb 000h,02ah,055h,0ffh,0f7h,061h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0f7h	; e422  .*U..a..........
	defb 0ffh,0ffh,0ffh,009h,07dh,0ffh,07fh,037h,07bh,0bfh,05fh,03fh,07fh,03fh,06fh,03fh	; e432  ....}..7{._?.?o?
	defb 0feh,0fbh,0fch,0f3h,0c8h,022h,085h,08bh,01fh,03eh,0f7h,0cah,024h,081h,016h,03ch	; e442  ....."...>..$..<
	defb 0c8h,041h,017h,03fh,0eeh,0eeh,0fbh,0feh,0d5h,07bh,0b4h,0e9h,044h,010h,0a9h,000h	; e452  .A.?.....{..D...
	defb 005h,0abh,05fh,0ffh,0ffh,027h,0dfh,0dfh,0cfh,0dfh,0dfh,0efh,0dfh,0efh,0deh,0dfh	; e462  .._..'..........
	defb 0efh,0dfh,0ffh,084h,0d5h,0ffh,0ffh,0ffh,0ffh,0efh,09fh,0ffh,0ffh,0ffh,0fdh,05fh	; e472  ..............._
	defb 084h,04fh,0e4h,043h,00fh,0bdh,0fah,0d0h,021h,082h,007h,01ch,068h,0c1h,003h,00fh	; e482  .O.C....!...h...
	defb 0beh,0fdh,0a8h,04fh,09ah,0e8h,0a2h,057h,0ffh,06ah,0a0h,001h,0cah,094h,000h,050h	; e492  ...O...W.j.....P
	defb 0feh,0ffh,0feh,0ffh,0feh,024h,0ebh,0ffh,0ffh,0ffh,0dfh,0f3h,0ffh,0ffh,0feh,0ffh	; e4a2  .....$..........
	defb 0ffh,0ffh,0d7h,030h,051h,0ffh,0ffh,0fch,0fch,0dch,0deh,0fch,0fdh,0fch,0fdh,0fdh	; e4b2  ...0Q...........
	defb 0ceh,03dh,0feh,0d4h,02ch,040h,003h,00dh,0b2h,0c8h,002h,047h,0beh,07dh,0e8h,0d1h	; e4c2  .=..,@.....G.}..
	defb 086h,038h,0e2h,095h,02eh,03eh,0ffh,0ffh,002h,000h,000h,002h,028h,007h,03fh,0ffh	; e4d2  .8...>......(.?.
	defb 0ffh,07fh,0fbh,07fh,0efh,096h,0ffh,0ffh,0f7h,0fbh,0f7h,0ffh,0ffh,0ffh,07fh,0ffh	; e4e2  ................
	defb 0ffh,0ffh,0ffh,0e8h,0dah,0fdh,0ffh,0ffh,0f9h,0f3h,0f5h,0ffh,0ffh,0ffh,0dfh,0ffh	; e4f2  ................
	defb 0c0h,040h,081h,007h,01ch,0e4h,091h,003h,02fh,07dh,0fah,0d0h,0a1h,00eh,070h,0c0h	; e502  .@....../}....p.
	defb 003h,04ch,0f0h,082h,017h,03dh,0cah,0ffh,040h,000h,002h,055h,0afh,0ffh,03fh,0ffh	; e512  .L...=..@..U..?.
	defb 0efh,0ffh,0ffh,0f9h,0ffh,048h,0edh,0dfh,0cfh,0dbh,0efh,0ddh,0efh,0dfh,0efh,0ffh	; e522  .....H..........
	defb 0dfh,0ffh,0cfh,064h,0adh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh	; e532  ...d............
	defb 018h,060h,0d2h,044h,08bh,03fh,07dh,0fah,0a0h,045h,00ah,070h,083h,01fh,06ch,0f0h	; e542  .`.D.?}..E.p..l.
	defb 001h,005h,02eh,0f0h,084h,00fh,07fh,0ffh,000h,015h,0abh,03dh,0beh,09dh,03eh,07dh	; e552  ...........=..>}
	defb 03fh,0bdh,05fh,03dh,0ddh,08fh,03fh,0bfh,0bfh,0bfh,0ffh,0bfh,033h,0f7h,03fh,07fh	; e562  ?._=..?.....3.?.
	defb 0bfh,0bfh,03fh,057h,07dh,03dh,03dh,0bfh,0bdh,03fh,0bdh,03fh,03dh,07fh,0bfh,03fh	; e572  ..?W}==..?.?=..?
	defb 001h,007h,01fh,0fah,0f4h,0a0h,003h,00ch,070h,083h,01fh,06ch,0f0h,081h,003h,016h	; e582  ........p..l....
	defb 038h,0c1h,00fh,09fh,0ffh,0ffh,0ffh,0feh,049h,0b4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; e592  8.......I.......
	defb 0ffh,0fbh,0ffh,0e2h,03fh,0ffh,0feh,0ffh,0fdh,0fdh,0bdh,0ffh,0ffh,0fdh,0ffh,0f7h	; e5a2  ....?...........
	defb 0ffh,0f7h,02ch,0fbh,0fbh,0fbh,0fch,0efh,0ffh,0fbh,0fdh,0fch,0ffh,0ffh,0ffh,0ffh	; e5b2  ..,.............
	defb 0f8h,0a8h,040h,003h,01ch,060h,083h,01fh,0ech,070h,080h,002h,017h,039h,0c1h,00fh	; e5c2  ..@..`...p...9..
	defb 007h,0ffh,0ffh,0f9h,081h,03fh,001h,04ch,04eh,0fdh,0ebh,0fah,0f6h,0b6h,0f4h,02ch	; e5d2  .....?.LN......,
	defb 0ech,0ech,0fah,0dah,0deh,0d2h,012h,0d2h,0f2h,0b2h,0b2h,0b2h,032h,0b2h,0b2h,0b2h	; e5e2  ............2...
	defb 0b2h,0b0h,003h,0ffh,0feh,055h,000h,000h,0f0h,07fh,0fdh,0fbh,0f6h,0edh,0dah,0b0h	; e5f2  .....U..........
	defb 006h,018h,0e0h,007h,01bh,0ech,070h,080h,000h,003h,01ch,0e0h,000h,007h,03fh,0ffh	; e602  ......p.......?.
	defb 000h,000h,024h,049h,0eah,087h,032h,049h,0a4h,064h,066h,066h,066h,066h,065h,065h	; e612  ..$I..2I.dffffee
	defb 065h,065h,065h,065h,065h,064h,064h,064h,064h,064h,064h,064h,064h,064h,064h,064h	; e622  eeeeeddddddddddd
	defb 060h,003h,0dfh,0ffh,0aah,000h,000h,000h,000h,0c2h,084h,048h,080h,000h,00ah,000h	; e632  `..........H....
	defb 006h,01bh,0ech,070h,080h,000h,003h,01ch,0e0h,000h,003h,01fh,0ffh,0ffh,0ffh,0ffh	; e642  ...p............
	defb 000h,000h,020h,000h,040h,068h,080h,0e0h,0cah,0b0h,08ah,050h,064h,04ah,074h,07bh	; e652  .. .@h.....PdJt{
	defb 041h,040h,00fh,07ah,055h,0aeh,0beh,0afh,087h,09fh,0afh,09fh,0afh,0b9h,0beh,0bbh	; e662  A@.zU...........
	defb 001h,0d8h,0d8h,050h,000h,000h,000h,080h,019h,038h,00ch,0d0h,0f5h,008h,0c2h,000h	; e672  ...P.....8......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e682  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e692  ................
	defb 000h,000h,000h,001h,001h,001h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; e6a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6b2  ................
	defb 000h,002h,002h,000h,004h,005h,001h,002h,004h,003h,001h,000h,000h,000h,000h,000h	; e6c2  ................
	defb 000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h	; e6d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6f2  ................
	defb 020h,060h,060h,060h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,040h,040h,000h,000h,000h	; e702   ```.......@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e712  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e722  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e732  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,003h,003h,003h,003h,003h,003h	; e742  ................
	defb 003h,003h,003h,003h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; e752  ................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,003h,003h,003h,003h,003h	; e762  ................
	defb 003h,003h,003h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h	; e772  ................
	defb 060h,0c0h,0c0h,0c0h,080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,000h,000h	; e782  `...............
	defb 000h,000h,000h,040h,040h,000h,000h,020h,020h,000h,000h,020h,030h,000h,000h,000h	; e792  ...@@..  .. 0...
	defb 020h,020h,000h,000h,000h,000h,010h,000h,004h,000h,000h,002h,001h,000h,000h,080h	; e7a2    ..............
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,0c0h,0c1h,0c0h,0c0h,0c0h,0c0h,0e0h	; e7b2  ................
	defb 06eh,03eh,01eh,01eh,00eh,00eh,00eh,00ch,00ch,00ch,004h,004h,004h,006h,00eh,00eh	; e7c2  n>..............
	defb 00fh,01fh,01fh,01bh,013h,011h,001h,001h,001h,001h,001h,001h,001h,003h,002h,002h	; e7d2  ................
	defb 002h,002h,006h,00fh,003h,003h,001h,000h,000h,000h,000h,000h,000h,080h,000h,020h	; e7e2  ............... 
	defb 000h,010h,000h,008h,004h,002h,000h,000h,000h,000h,05ch,074h,002h,014h,022h,004h	; e7f2  ..........\t..".
	defb 000h,052h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,002h,000h,000h,012h	; e802  .R..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,000h	; e812  ................
	defb 002h,000h,008h,000h,002h,080h,0c0h,0e1h,0e0h,070h,078h,059h,01ch,04eh,007h,007h	; e822  .........pxY.N..
	defb 003h,005h,001h,000h,000h,000h,000h,000h,000h,040h,000h,010h,008h,080h,004h,000h	; e832  .........@......
	defb 000h,0ech,020h,000h,010h,011h,000h,080h,001h,020h,008h,008h,005h,000h,000h,0c8h	; e842  .. ...... ......
	defb 000h,000h,002h,008h,000h,000h,008h,084h,000h,000h,000h,000h,001h,000h,07dh,01ah	; e852  ..............}.
	defb 056h,00bh,095h,026h,04bh,015h,00ah,043h,00dh,0a6h,00bh,056h,02fh,000h,00dh,081h	; e862  V..&K..C...V/...
	defb 084h,0c1h,0f0h,0d8h,0b9h,0b8h,038h,078h,030h,013h,013h,013h,007h,027h,027h,023h	; e872  ......8x0....''#
	defb 000h,000h,000h,000h,001h,004h,080h,064h,040h,000h,0e2h,000h,020h,001h,000h,0a1h	; e882  .......d@... ...
	defb 000h,000h,001h,020h,008h,088h,004h,004h,000h,020h,000h,004h,000h,002h,0afh,0aah	; e892  ... ..... ......
	defb 080h,081h,090h,084h,080h,080h,080h,088h,081h,080h,080h,080h,097h,000h,0f6h,09bh	; e8a2  ................
	defb 0a4h,010h,0aah,080h,020h,040h,002h,005h,030h,099h,0c9h,0edh,0ech,0e4h,0f4h,0f2h	; e8b2  .... @..0.......
	defb 000h,000h,060h,000h,008h,000h,002h,007h,025h,00ah,080h,000h,000h,080h,000h,06eh	; e8c2  ..`.....%......n
	defb 014h,04ah,000h,00bh,061h,004h,00ah,084h,00ah,005h,051h,002h,004h,098h,0ffh,025h	; e8d2  .J..a.....Q....%
	defb 058h,006h,058h,08dh,09eh,02dh,006h,055h,008h,014h,040h,00ah,038h,001h,0a2h,004h	; e8e2  X.X..-.U..@.8...
	defb 008h,011h,02bh,057h,0aeh,05ch,0b8h,071h,0e2h,0c1h,086h,000h,00bh,010h,000h,01ah	; e8f2  ..+W.\.q........
	defb 006h,070h,000h,0a0h,040h,008h,000h,080h,000h,010h,081h,080h,000h,000h,000h,098h	; e902  .p..@...........
	defb 07ch,0dch,04dh,01ch,02ch,07ch,0edh,05ch,0b1h,074h,0bdh,094h,000h,0c9h,020h,000h	; e912  |.M.,|.\.t.... .
	defb 069h,0a0h,040h,020h,011h,043h,003h,046h,00dh,01bh,033h,067h,08eh,01ch,038h,070h	; e922  i.@ .C.F..3g..8p
	defb 0e2h,0cah,086h,01ch,026h,07eh,0ach,01ah,0bah,02ch,052h,084h,08ch,000h,000h,070h	; e932  ....&~...,R....p
	defb 000h,097h,015h,000h,000h,052h,023h,024h,000h,008h,000h,048h,000h,002h,002h,0ffh	; e942  .....R#$...H....
	defb 000h,005h,038h,040h,000h,010h,008h,085h,026h,085h,047h,085h,00bh,08fh,01fh,01fh	; e952  ..8@....&.G.....
	defb 03fh,07fh,07fh,0ffh,0deh,0fch,078h,0f0h,0e0h,0c0h,080h,000h,000h,028h,020h,040h	; e962  ?.....x......( @
	defb 0a8h,0c0h,081h,040h,080h,0d2h,0a0h,008h,040h,080h,0c8h,0a0h,0ddh,000h,000h,018h	; e972  ...@....@.......
	defb 000h,0d9h,028h,0c0h,000h,004h,004h,080h,0c4h,000h,004h,000h,000h,008h,080h,0bch	; e982  ..(.............
	defb 000h,0f8h,02eh,05fh,03fh,07fh,0bfh,07fh,0ffh,0ffh,0ffh,0feh,0fch,0fch,0f8h,0f0h	; e992  ..._?...........
	defb 0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c4h,000h,000h	; e9a2  ................
	defb 040h,080h,040h,080h,000h,000h,008h,000h,000h,000h,000h,000h,043h,000h,000h,000h	; e9b2  @.@.........C...
	defb 002h,002h,002h,002h,002h,000h,001h,001h,001h,001h,001h,000h,000h,000h,000h,000h	; e9c2  ................
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,000h,000h,000h,000h,000h,0c4h,000h	; e9d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,058h,000h,000h	; e9e2  .............X..
	defb 000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,000h,000h,004h	; e9f2  ............D...
	defb 076h,087h,065h,001h,071h,080h,000h,062h,072h,073h,063h,0a1h,0a1h,0a1h,050h,051h	; ea02  v.e.q..brsc...PQ
	defb 029h,013h,013h,017h,017h,027h,02fh,02fh,02fh,023h,025h,029h,054h,051h,044h,042h	; ea12  )....'///#%)TQDB
	defb 047h,00fh,00fh,047h,047h,007h,007h,027h,027h,027h,003h,013h,013h,003h,013h,001h	; ea22  G..GG..'''......
	defb 009h,009h,000h,004h,004h,000h,004h,000h,000h,002h,002h,000h,002h,002h,002h,000h	; ea32  ................
	defb 0feh,0feh,0ffh,0ffh,0e3h,0dch,023h,01ch,00eh,009h,087h,0ffh,0ffh,0feh,0feh,0ffh	; ea42  ......#.........
	defb 07eh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0bfh,047h,0d0h,0a3h	; ea52  ~............G..
	defb 0a7h,0b3h,0f3h,0d9h,0d8h,0f4h,0d6h,0ffh,0fbh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ea62  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,07fh,03fh,0beh,05eh,07eh,07ch,07dh,05fh,067h,07fh,07fh	; ea72  ......?.^~|}_g..
	defb 0ffh,0bfh,07fh,07fh,07fh,078h,037h,008h,083h,083h,0c6h,0f1h,0ffh,0feh,0feh,0fch	; ea82  .....x7.........
	defb 0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,07fh,0ffh,0feh,0fdh,0e2h,01bh,0f6h	; ea92  ........?.......
	defb 0aah,06bh,0dbh,0dfh,0afh,02fh,07fh,0dfh,07fh,07fh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh	; eaa2  .k.../..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fdh,0fdh,0fdh,0fdh,0f9h,0f9h,0f9h	; eab2  ................
	defb 0fdh,07ch,0bch,0fch,0ddh,0dch,05dh,0bdh,0b8h,0b8h,078h,070h,070h,0e0h,0c0h,000h	; eac2  .|....]...xpp...
	defb 02bh,05fh,0bfh,07fh,03bh,071h,0bdh,0bfh,0bfh,0bdh,0bfh,037h,03fh,08ah,0c4h,0dah	; ead2  +_..;q.....7?...
	defb 0c0h,0c0h,0e0h,0e0h,0a0h,0a0h,0e0h,060h,0c0h,0c0h,0c0h,0c0h,0c0h,082h,081h,080h	; eae2  .......`........
	defb 0ffh,0fbh,0f9h,0f7h,0ffh,0ffh,0feh,0ffh,0deh,0ffh,0ffh,0f5h,048h,0f0h,0ffh,0ffh	; eaf2  ............H...
	defb 0feh,0ach,0b6h,0ffh,0ffh,0feh,0ffh,077h,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0e0h	; eb02  .......w........
	defb 0e2h,0f7h,0e7h,0efh,0efh,0f7h,0e7h,0efh,0f7h,0efh,0efh,0f7h,0efh,0a5h,000h,0dbh	; eb12  ................
	defb 0ffh,0ffh,0feh,0fbh,0ffh,07fh,07fh,07fh,0ffh,0ffh,0ffh,0dbh,0d5h,022h,04dh,0efh	; eb22  ............."M.
	defb 0e7h,0efh,0f7h,0efh,0f7h,0e3h,0efh,067h,0ebh,0c7h,0ebh,045h,0a2h,0b5h,05eh,0fdh	; eb32  .......g...E..^.
	defb 02fh,01ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,03fh,0ffh,06eh	; eb42  /............?.n
	defb 0ddh,0ffh,0ffh,0ffh,0e7h,0cfh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0bbh,061h,0a9h	; eb52  ..............a.
	defb 0f3h,0f7h,0f7h,0ffh,0ffh,0efh,0bfh,05fh,0ffh,0feh,0ffh,0deh,0fdh,048h,0adh,0ffh	; eb62  ......._.....H..
	defb 0ffh,0bfh,0ffh,0f7h,0ffh,0cdh,0dfh,0ffh,0ffh,0fbh,0fbh,07fh,08ah,07eh,0e4h,0c5h	; eb72  .............~..
	defb 0ffh,032h,0bbh,0efh,09fh,0bfh,09fh,0bfh,09fh,0bfh,0beh,0dfh,0bfh,0cfh,097h,00ch	; eb82  .2..............
	defb 0abh,0ffh,0ffh,0f7h,0efh,0f7h,0ffh,0ffh,0ffh,0ffh,07fh,0fbh,0f7h,0ffh,004h,0bbh	; eb92  ................
	defb 0dfh,0bfh,0beh,0fdh,09eh,0bfh,05bh,0bfh,03fh,09fh,03fh,09fh,02ah,04dh,0feh,0ffh	; eba2  ......[.?.?.*M..
	defb 0ffh,0ffh,0f7h,0fdh,0fbh,0f5h,0ffh,0ffh,0ffh,0deh,0cfh,057h,022h,09dh,0ffh,07bh	; ebb2  ...........W"..{
	defb 0ffh,098h,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fbh,0ffh,0ffh,0ffh,07eh,084h	; ebc2  ..............~.
	defb 032h,0f7h,0e7h,0fbh,0f7h,0f3h,0e7h,0fbh,0f3h,0f7h,0b3h,0ffh,0ffh,0f2h,0d0h,07fh	; ebd2  2...............
	defb 0ffh,0fbh,0ffh,07eh,0ffh,0ffh,0f7h,0efh,0f7h,0dfh,0ffh,0feh,0adh,012h,075h,0fbh	; ebe2  ...~..........u.
	defb 0f7h,0e3h,0f7h,0f7h,0f7h,0ffh,0f7h,0fbh,011h,001h,00ah,015h,02fh,057h,0bfh,06fh	; ebf2  ............/W.o
	defb 017h,068h,0b5h,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,05eh	; ec02  .h.............^
	defb 0ffh,07fh,0ffh,0feh,0feh,0ffh,0dfh,0bfh,0ffh,0ffh,0ffh,0fdh,0f0h,099h,081h,0ffh	; ec12  ................
	defb 0fdh,0feh,07dh,03ah,0bdh,05ch,0fdh,0fdh,0feh,0fch,0ffh,0fdh,06dh,002h,057h,0efh	; ec22  ..}:.\......m.W.
	defb 082h,015h,00bh,007h,04bh,097h,04fh,0bfh,07fh,0dfh,0ffh,0ffh,0ffh,000h,0a0h,0d0h	; ec32  ....K.O.........
	defb 0ffh,002h,092h,0ffh,09fh,0bfh,09fh,0bfh,0bfh,0dfh,0dfh,0bfh,0ffh,0dfh,0aeh,005h	; ec42  ................
	defb 0dbh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0f7h,0ffh,0feh,0d5h,002h,0ech	; ec52  ................
	defb 0fch,0f9h,0ffh,0fbh,0dfh,0efh,0dfh,0ffh,002h,015h,00ah,015h,02bh,017h,02fh,05fh	; ec62  ............+./_
	defb 0fdh,0fah,0ffh,0fdh,0deh,0bbh,0feh,0edh,0edh,076h,0dah,0a4h,088h,040h,000h,024h	; ec72  .........v...@.$
	defb 0ffh,046h,0abh,0ffh,0ffh,0ffh,0f8h,0f7h,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0c6h	; ec82  .F..............
	defb 047h,0afh,0dfh,0afh,0d7h,0cfh,0dfh,0dfh,0cfh,0dfh,0cfh,0cfh,0cfh,05fh,028h,0ffh	; ec92  G............_(.
	defb 004h,001h,00ah,015h,04bh,097h,02fh,05fh,0ffh,0fch,0fbh,0d6h,0aah,004h,000h,091h	; eca2  ....K./_........
	defb 00ah,005h,017h,02ah,097h,00ah,085h,015h,00ah,095h,002h,020h,005h,000h,010h,088h	; ecb2  ...*....... ....
	defb 06bh,001h,07eh,0feh,0feh,0feh,0ffh,0feh,0feh,0fbh,0feh,0ffh,0deh,0feh,0fah,040h	; ecc2  k.~............@
	defb 0dah,0bfh,0ffh,0ffh,0ffh,0dfh,0b7h,0ffh,000h,001h,002h,025h,00bh,017h,02fh,05fh	; ecd2  ...........%../_
	defb 0e2h,0f5h,0e2h,0d1h,0c2h,091h,0e2h,061h,041h,0f2h,020h,071h,090h,000h,026h,051h	; ece2  .......aA. q..&Q
	defb 0aah,05dh,0b7h,0beh,0f9h,0fbh,03dh,0e5h,0ddh,02ah,044h,000h,080h,000h,000h,044h	; ecf2  .]....=..*D....D
	defb 04bh,024h,04dh,0feh,07fh,0fbh,07dh,07bh,0ffh,077h,0bfh,07fh,0bfh,07bh,035h,002h	; ed02  K$M...}{.w...{5.
	defb 020h,000h,000h,013h,025h,04bh,017h,02fh,0ffh,0dah,0beh,07bh,0fch,096h,041h,004h	; ed12   ...%K./...{..A.
	defb 022h,055h,0abh,0f7h,0beh,06fh,07dh,0b6h,07dh,0d1h,08bh,055h,000h,008h,040h,020h	; ed22  "U...o}.}..U..@ 
	defb 080h,063h,0c1h,083h,0a5h,053h,0a2h,0c1h,062h,091h,043h,001h,010h,000h,000h,0b4h	; ed32  .c...S..b.C.....
	defb 0bdh,00dh,03fh,0ffh,0bfh,0ffh,0bfh,0ffh,0bfh,07eh,0bfh,07ah,0b4h,028h,010h,020h	; ed42  ..?......~.z.(. 
	defb 080h,080h,032h,0a8h,0bah,00ah,095h,03eh,016h,02eh,09ch,01ah,02ch,09ch,000h,03ch	; ed52  ..2....>....,..<
	defb 0bfh,035h,0aah,0b4h,0d9h,0b4h,08ah,0b4h,0a4h,090h,0aah,090h,0a5h,081h,0a8h,007h	; ed62  .5..............
	defb 028h,0a8h,014h,0a0h,0b0h,020h,0a0h,012h,0a2h,0b0h,028h,000h,008h,002h,030h,00ch	; ed72  (.... ....(...0.
	defb 0ffh,067h,0fdh,0fah,0f4h,0e8h,0d4h,0a8h,041h,090h,040h,002h,087h,01bh,035h,000h	; ed82  .g......A.@...5.
	defb 05ch,062h,01ch,056h,06bh,010h,05ah,038h,01dh,052h,061h,03ah,068h,01ah,06ch,000h	; ed92  \b.Vk.Z8.Ra:h.l.
	defb 0c0h,0ddh,0b6h,011h,000h,040h,008h,000h,000h,000h,004h,000h,000h,000h,000h,000h	; eda2  .....@..........
	defb 0f0h,08eh,001h,000h,090h,000h,080h,000h,000h,004h,000h,020h,000h,000h,000h,000h	; edb2  ........... ....
	defb 0e5h,090h,020h,040h,000h,020h,040h,080h,004h,004h,0d2h,0e6h,014h,0aah,0d6h,0ach	; edc2  .. @. @.........
	defb 004h,0e0h,05eh,0a0h,008h,021h,080h,010h,010h,000h,040h,000h,000h,080h,000h,080h	; edd2  ..^..!....@.....
	defb 000h,000h,0e8h,092h,014h,008h,010h,008h,011h,008h,010h,000h,008h,008h,010h,010h	; ede2  ................
	defb 008h,008h,0d6h,03ch,003h,000h,000h,008h,002h,004h,000h,000h,004h,004h,080h,000h	; edf2  ...<............
	defb 036h,06ah,010h,000h,06ah,0d9h,070h,0d4h,0a5h,050h,0a0h,0dch,068h,0c2h,0b0h,040h	; ee02  6j..j.p..P..h..@
	defb 0a4h,090h,0e0h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ee12  ................
	defb 000h,000h,000h,080h,034h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ee22  ....4...........
	defb 000h,000h,000h,000h,080h,070h,00fh,000h,008h,000h,010h,000h,000h,000h,000h,000h	; ee32  .....p..........
	defb 053h,080h,020h,000h,0b0h,080h,000h,000h,000h,010h,040h,000h,000h,000h,000h,000h	; ee42  S. .......@.....
	defb 000h,000h,000h,080h,058h,000h,000h,040h,040h,000h,000h,040h,040h,000h,040h,000h	; ee52  ....X..@@..@@.@.
	defb 000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ee62  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h,01ch,000h,000h,000h,000h,000h,000h,000h	; ee72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ee82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ee92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h	; eea2  .............. .
	defb 000h,000h,020h,020h,000h,010h,010h,010h,000h,000h,000h,000h,008h,015h,0ddh,014h	; eeb2  ..  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; eec2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; eed2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; eee2  ................
	defb 000h,000h,001h,001h,000h,000h,008h,000h,000h,000h,000h,000h,0d8h,010h,01bh,0dch	; eef2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ef02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ef12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ef22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,002h,018h,080h,001h,00fh	; ef32  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ef42  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,080h,000h,000h,000h,000h	; ef52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h	; ef62  ................
	defb 001h,001h,001h,003h,003h,003h,003h,007h,007h,00fh,00fh,01fh,03fh,07fh,0ffh,08fh	; ef72  ............?...
	defb 0e0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,070h,070h,070h,070h,078h,078h	; ef82  ..........ppppxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,0f8h,0f8h,0fch	; ef92  xxxxxxxxxxxxx...
	defb 0fch,0f8h,0fbh,0f9h,0fah,0f9h,0fbh,0fbh,0f9h,0f9h,0f4h,0f7h,0f7h,0f7h,0f0h,0f4h	; efa2  ................
	defb 0f7h,0f7h,0f7h,0f3h,0f7h,0f7h,0f7h,0f1h,0e7h,0e7h,0efh,0efh,0ebh,0dbh,0dfh,0dfh	; efb2  ................
	defb 002h,004h,04ah,006h,028h,006h,012h,094h,00ah,056h,02eh,000h,08bh,009h,000h,080h	; efc2  ..J.(....V......
	defb 002h,001h,000h,000h,008h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h	; efd2  ................
	defb 051h,089h,024h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,04bh	; efe2  Q.$............K
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; eff2  .......n........
	defb 000h,080h,000h,020h,040h,024h,030h,000h,000h,060h,01ah,000h,0fdh,02fh,01bh,008h	; f002  ... @$0..`.../..
	defb 053h,012h,001h,043h,000h,004h,052h,041h,008h,011h,000h,042h,018h,000h,000h,003h	; f012  S..C..RA...B....
	defb 065h,05bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0feh	; f022  e[..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,09ah,0ffh,0ffh	; f032  ......._........
	defb 0c3h,062h,006h,000h,000h,004h,000h,000h,022h,000h,0dch,000h,0f1h,0b8h,07ch,0dch	; f042  .b......".....|.
	defb 05ch,0a8h,0ech,038h,0d4h,0bch,01ch,0a9h,05ch,034h,06ch,0b9h,04ch,0a8h,0f8h,0a0h	; f052  \..8....\4l.L...
	defb 094h,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,067h	; f062  .O.............g
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh	; f072  ................
	defb 0b0h,0c0h,000h,004h,000h,00eh,010h,000h,002h,000h,04ah,000h,0b3h,098h,020h,050h	; f082  ..........J... P
	defb 0a1h,010h,000h,080h,002h,014h,080h,014h,080h,000h,010h,000h,040h,000h,000h,000h	; f092  ............@...
	defb 00eh,040h,0eah,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ebh	; f0a2  .@..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh	; f0b2  ................
	defb 064h,012h,09eh,066h,00eh,092h,034h,09ah,03eh,07ah,08ah,000h,09bh,000h,000h,000h	; f0c2  d..f..4.>z......
	defb 000h,000h,002h,000h,001h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; f0d2  ................
	defb 0d4h,000h,0d2h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; f0e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; f0f2  ................
	defb 040h,0e0h,080h,0d0h,000h,080h,000h,000h,004h,040h,001h,000h,080h,000h,002h,004h	; f102  @........@......
	defb 001h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; f112  ................
	defb 0edh,000h,084h,062h,0fdh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh	; f122  ...b............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; f132  ................
	defb 010h,020h,004h,000h,000h,000h,000h,000h,000h,000h,002h,000h,052h,010h,000h,010h	; f142  . ..........R...
	defb 000h,000h,000h,003h,011h,000h,000h,018h,000h,000h,010h,000h,010h,000h,010h,010h	; f152  ................
	defb 0e3h,000h,000h,040h,0b5h,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; f162  ...@............
	defb 0ffh,0fbh,0f5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,037h,0ffh	; f172  ..............7.
	defb 008h,000h,000h,001h,000h,000h,001h,040h,000h,000h,000h,000h,060h,000h,000h,000h	; f182  .......@....`...
	defb 000h,0a0h,080h,080h,000h,002h,002h,000h,004h,000h,040h,000h,000h,000h,000h,000h	; f192  ..........@.....
	defb 039h,000h,000h,000h,060h,0cch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09ah,0ffh,0ffh,0ffh	; f1a2  9...`...........
	defb 0ffh,0ffh,0fdh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; f1b2  ................
	defb 080h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h	; f1c2  ............@...
	defb 000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f1d2  ................
	defb 0d1h,000h,000h,000h,000h,080h,0a8h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; f1e2  ................
	defb 0ffh,0ffh,0dfh,07fh,0ffh,0ffh,0feh,0fdh,0fah,0f4h,0e9h,0f2h,0e4h,0c0h,0a0h,040h	; f1f2  ...............@
	defb 002h,000h,000h,000h,001h,000h,001h,000h,001h,001h,000h,000h,001h,001h,000h,001h	; f202  ................
	defb 001h,001h,000h,000h,000h,000h,002h,000h,000h,002h,002h,002h,002h,000h,002h,002h	; f212  ................
	defb 002h,002h,000h,001h,000h,002h,005h,006h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh	; f222  ................
	defb 0fah,0f4h,0e8h,0f0h,0e0h,040h,0a0h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; f232  .....@.@........
	defb 07fh,07fh,03fh,03fh,03fh,03fh,03fh,03eh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; f242  ..?????>????????
	defb 03fh,03eh,03fh,03fh,03fh,07fh,07dh,07fh,07dh,07fh,07bh,07bh,07fh,077h,077h,073h	; f252  ?>???.}.}.{{.wws
	defb 073h,078h,02ah,00bh,0cdh,0efh,0e3h,0a0h,000h,0f0h,0f8h,0d0h,0a2h,044h,088h,010h	; f262  sx*..........D..
	defb 020h,000h,000h,000h,000h,000h,000h,0a8h,000h,000h,000h,000h,000h,000h,000h,000h	; f272   ...............
	defb 0f9h,0f9h,0f9h,0b1h,0b1h,071h,0f1h,0f1h,0f1h,0f1h,0f0h,0e1h,0e1h,0e1h,0e1h,0e1h	; f282  .....q..........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,081h,081h	; f292  ................
	defb 049h,0a7h,01eh,000h,080h,0e0h,0f8h,0d8h,000h,000h,080h,000h,000h,000h,000h,000h	; f2a2  I...............
	defb 000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2b2  ................
	defb 0ffh,0ffh,0ebh,0f7h,0ffh,0ffh,0bdh,0dfh,0ffh,0ffh,0feh,0fdh,090h,02bh,057h,03dh	; f2c2  .............+W=
	defb 05fh,03fh,05eh,0afh,03fh,0bfh,07fh,03fh,04bh,017h,02fh,05dh,0bbh,077h,0efh,07fh	; f2d2  _?^.?..?K./].w..
	defb 0d4h,000h,080h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h	; f2e2  ................
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h	; f2f2  .....@..........
	defb 07fh,07fh,0f7h,0ebh,0f7h,0efh,0ffh,0ffh,0ffh,0efh,0bfh,05fh,006h,05fh,0ffh,0ffh	; f302  ..........._._..
	defb 0c1h,08bh,086h,02fh,057h,0afh,05fh,0ffh,0feh,0feh,0dfh,0e9h,0d3h,0f2h,055h,0aah	; f312  .../W._.......U.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h	; f322  ................
	defb 000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f332  ................
	defb 098h,0f9h,0f4h,0f9h,0fch,0f9h,0efh,0ddh,052h,021h,002h,00dh,0dfh,0afh,05fh,0bfh	; f342  ........R!...._.
	defb 0feh,0feh,0f4h,0eah,0fch,0fah,0bch,03ah,0fdh,0aeh,0fah,0ddh,0f5h,0a2h,008h,0a2h	; f352  .......:........
	defb 000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f362  ................
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f372  ................
	defb 010h,041h,003h,007h,02fh,05fh,03fh,07fh,0ffh,0ffh,0fah,0adh,000h,002h,008h,010h	; f382  .A../_?.........
	defb 019h,092h,010h,002h,089h,006h,011h,09ah,015h,092h,011h,018h,010h,092h,000h,003h	; f392  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f3a2  ................
	defb 050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f3b2  P...............
	defb 0ffh,0ffh,0fbh,0dbh,0f5h,073h,0ffh,0ffh,0fdh,06eh,015h,04ah,000h,09fh,042h,000h	; f3c2  .....s...n.J..B.
	defb 045h,008h,055h,0bah,05fh,0b5h,0dbh,075h,07eh,0aah,054h,00ah,040h,028h,002h,09ah	; f3d2  E.U._..u~.T.@(..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f3e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,021h,000h,000h,000h,000h,000h,000h	; f3f2  .........!......
	defb 061h,0c0h,0d2h,040h,0d1h,0a0h,0c8h,0a1h,090h,051h,000h,0a0h,000h,000h,000h,042h	; f402  a..@.....Q.....B
	defb 011h,002h,054h,0dah,0edh,076h,0c5h,0eah,0f5h,0a8h,051h,02ah,000h,090h,004h,000h	; f412  ..T..v....Q*....
	defb 000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a2h,000h	; f422  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f432  ................
	defb 00ah,025h,05dh,077h,03fh,0f6h,0afh,077h,0bdh,06eh,094h,009h,010h,040h,020h,008h	; f442  .%]w?..w.n...@ .
	defb 040h,010h,040h,0a8h,000h,0a8h,000h,090h,040h,000h,020h,088h,050h,080h,000h,000h	; f452  @.@.....@. .P...
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; f462  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,000h	; f472  ................
	defb 0d4h,06ch,0b5h,0fah,07dh,0f6h,0bdh,0f6h,0fdh,0aah,045h,02ah,000h,000h,000h,000h	; f482  .l..}.....E*....
	defb 008h,000h,010h,001h,014h,022h,004h,000h,010h,004h,021h,008h,022h,000h,018h,000h	; f492  ....."....!."...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f4a2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	; f4b2  ................
	defb 001h,002h,024h,000h,065h,002h,041h,082h,045h,082h,001h,002h,000h,000h,000h,008h	; f4c2  ..$.e.A.E.......
	defb 000h,000h,04dh,022h,014h,0a2h,055h,0aah,011h,0a4h,000h,040h,0a0h,020h,000h,000h	; f4d2  ..M"..U....@. ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f4e2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f4f2  ................
	defb 05ah,0b7h,07ah,0ddh,079h,0efh,03bh,070h,0a7h,0e3h,085h,0c3h,000h,000h,000h,000h	; f502  Z.z.y.;p........
	defb 0a2h,001h,054h,008h,080h,015h,040h,014h,049h,0a4h,050h,009h,069h,020h,0a8h,000h	; f512  ..T...@.I.P.i ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f522  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f532  ................
	defb 083h,022h,018h,0a0h,0a8h,030h,022h,094h,020h,012h,032h,000h,018h,010h,004h,000h	; f542  ."...0". .2.....
	defb 030h,01ch,006h,02dh,002h,028h,000h,028h,010h,021h,029h,010h,028h,014h,000h,048h	; f552  0..-.(.(.!).(..H
	defb 010h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f562  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f572  ................
	defb 080h,060h,018h,087h,080h,000h,000h,089h,000h,000h,081h,040h,000h,080h,040h,000h	; f582  .`.........@..@.
	defb 0c0h,080h,000h,0c0h,010h,00ch,003h,020h,000h,000h,000h,000h,008h,000h,000h,000h	; f592  ....... ........
	defb 080h,040h,080h,000h,018h,004h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5a2  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5b2  ................
	defb 004h,000h,000h,000h,060h,00ch,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5c2  ....`...........
	defb 004h,004h,020h,000h,000h,000h,000h,020h,00ch,041h,000h,000h,000h,040h,040h,000h	; f5d2  .. .... .A...@@.
	defb 040h,000h,000h,040h,000h,000h,0c0h,030h,008h,002h,000h,000h,000h,000h,000h,000h	; f5e2  @..@...0........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f5f2  ................
	defb 000h,000h,000h,000h,000h,000h,080h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; f602  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,004h,000h,000h,000h	; f612  ..........@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,010h,004h,003h,000h,000h	; f622  ..........@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f632  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f642  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f652  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,000h	; f662  ..............0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f672  ................

; ----------------------------------------------------------------------
; DATOS colores_del_final: 768
;   0xf682..0xf982  (768 bytes)
DATA_colores_del_final:
	defb 014h,014h,014h,051h,051h,041h,041h,041h,014h,014h,014h,041h,041h,041h,041h,041h	; f682  ...QQAAA...AAAAA
	defb 014h,014h,014h,051h,051h,051h,051h,041h,014h,014h,041h,051h,051h,051h,051h,051h	; f692  ...QQQQA..AQQQQQ
	defb 014h,014h,014h,014h,051h,051h,051h,071h,016h,016h,016h,016h,051h,051h,051h,071h	; f6a2  ....QQQq....QQQq
	defb 014h,014h,051h,051h,051h,051h,051h,051h,014h,016h,016h,061h,041h,041h,041h,041h	; f6b2  ..QQQQQQ...aAAAA
	defb 016h,016h,016h,061h,041h,041h,041h,041h,016h,016h,061h,0a1h,041h,041h,041h,041h	; f6c2  ...aAAAA..a.AAAA
	defb 016h,016h,016h,061h,041h,041h,041h,041h,016h,019h,019h,061h,041h,041h,041h,071h	; f6d2  ...aAAAA...aAAAq
	defb 019h,019h,016h,0a1h,041h,041h,041h,071h,019h,019h,01dh,061h,041h,051h,071h,071h	; f6e2  ....AAAq...aAQqq
	defb 019h,01dh,01dh,061h,041h,051h,041h,0a1h,01dh,01dh,01dh,061h,091h,071h,0a1h,0a1h	; f6f2  ...aAQA....a.q..
	defb 01dh,01dh,01dh,061h,091h,0a1h,0a1h,0a1h,01dh,01dh,01dh,015h,015h,071h,071h,0b7h	; f702  ...a.........qq.
	defb 01dh,01dh,01dh,015h,015h,075h,071h,071h,01dh,01dh,01dh,015h,075h,071h,071h,071h	; f712  .....uqq....uqqq
	defb 01dh,01dh,01dh,015h,075h,071h,071h,071h,01dh,01dh,01dh,015h,075h,071h,071h,07fh	; f722  ....uqqq....uqq.
	defb 01dh,01dh,01dh,015h,075h,071h,07fh,071h,01dh,01dh,01dh,015h,071h,07fh,07fh,071h	; f732  ....uq.q....q..q
	defb 01dh,01dh,01dh,015h,07fh,07fh,071h,071h,01dh,01dh,01dh,075h,071h,071h,071h,071h	; f742  ......qq...uqqqq
	defb 01dh,01dh,01dh,075h,071h,071h,071h,071h,01dh,01dh,01dh,075h,071h,071h,071h,07fh	; f752  ...uqqqq...uqqq.
	defb 01dh,01dh,01dh,071h,071h,071h,071h,071h,01dh,01dh,014h,071h,071h,071h,071h,071h	; f762  ...qqqqq...qqqqq
	defb 01dh,01dh,071h,0f1h,0f1h,0f1h,071h,071h,01dh,01dh,071h,071h,071h,071h,0e1h,041h	; f772  ..q...qq..qqqq.A
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,051h,041h,041h,051h,051h,051h	; f782  AAAAAAAAAAQAAQQQ
	defb 041h,041h,051h,051h,051h,051h,051h,051h,051h,051h,051h,051h,051h,051h,051h,051h	; f792  AAQQQQQQQQQQQQQQ
	defb 051h,041h,041h,051h,051h,041h,051h,051h,071h,071h,071h,071h,071h,051h,071h,071h	; f7a2  QAAQQAQQqqqqqQqq
	defb 041h,071h,071h,071h,071h,071h,071h,071h,041h,071h,071h,071h,071h,071h,071h,071h	; f7b2  AqqqqqqqAqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; f7c2  qqqqqqqqqqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,0f1h,0f1h,071h,071h,071h	; f7d2  qqqqqqqqqqq..qqq
	defb 041h,041h,0f1h,0f1h,0f1h,071h,071h,041h,0a1h,041h,0e1h,041h,051h,051h,041h,041h	; f7e2  AA...qqA.A.AQQAA
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,071h,071h,0a1h,0b1h,0b1h,0b1h,0a1h,0a1h,0a1h,0a1h	; f7f2  ......qq........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b7h,0b9h,0b1h,0b7h,071h,071h,0b7h,0b7h,071h,071h	; f802  ..........qq..qq
	defb 071h,071h,07fh,071h,071h,07fh,071h,071h,07fh,07fh,071h,071h,07fh,071h,071h,07fh	; f812  qq.qq.qq..qq.qq.
	defb 07fh,071h,071h,07fh,071h,071h,07fh,07fh,071h,071h,071h,071h,071h,07fh,071h,057h	; f822  .qq.qq..qqqqq.qW
	defb 071h,071h,07fh,071h,07fh,071h,057h,051h,071h,07fh,071h,071h,071h,057h,051h,051h	; f832  qq.q.qWQq.qqqWQQ
	defb 07fh,071h,071h,071h,057h,051h,051h,041h,071h,071h,071h,057h,051h,051h,041h,041h	; f842  .qqqWQQAqqqWQQAA
	defb 07fh,071h,057h,051h,051h,041h,041h,041h,071h,071h,041h,051h,051h,041h,041h,041h	; f852  .qWQQAAAqqAQQAAA
	defb 071h,051h,041h,041h,041h,041h,041h,041h,071h,041h,041h,041h,041h,041h,041h,041h	; f862  qQAAAAAAqAAAAAAA
	defb 041h,041h,041h,0a1h,041h,0a1h,041h,041h,041h,041h,041h,041h,041h,0a1h,041h,041h	; f872  AAA.A.AAAAAAA.AA
	defb 041h,041h,041h,041h,041h,041h,041h,0f1h,051h,051h,051h,051h,051h,051h,051h,0b1h	; f882  AAAAAAA.QQQQQQQ.
	defb 051h,051h,051h,051h,051h,041h,051h,051h,041h,041h,041h,041h,041h,041h,051h,051h	; f892  QQQQQAQQAAAAAAQQ
	defb 051h,051h,051h,051h,051h,051h,051h,041h,071h,071h,071h,071h,041h,041h,041h,041h	; f8a2  QQQQQQQAqqqqAAAA
	defb 071h,071h,071h,071h,041h,041h,041h,041h,071h,071h,071h,071h,041h,041h,041h,041h	; f8b2  qqqqAAAAqqqqAAAA
	defb 071h,071h,071h,071h,041h,041h,041h,041h,071h,071h,071h,041h,041h,041h,041h,041h	; f8c2  qqqqAAAAqqqAAAAA
	defb 071h,071h,071h,041h,041h,041h,041h,041h,071h,041h,041h,041h,041h,041h,041h,041h	; f8d2  qqqAAAAAqAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,051h,051h,051h,041h,041h,041h,041h	; f8e2  AAAAAAAAAQQQAAAA
	defb 071h,071h,071h,071h,071h,041h,041h,041h,0a1h,0a1h,0a1h,0a1h,071h,041h,041h,0a1h	; f8f2  qqqqqAAA....qAA.
	defb 0b9h,0b9h,0b9h,079h,0a1h,041h,041h,0a1h,071h,071h,071h,057h,051h,041h,041h,041h	; f902  ...y.AA.qqqWQAAA
	defb 071h,07fh,057h,051h,0a1h,041h,041h,0a1h,07fh,057h,051h,051h,041h,0a1h,041h,0a1h	; f912  q.WQ.AA..WQQA.A.
	defb 057h,051h,051h,041h,0a1h,0a1h,041h,0a1h,051h,051h,041h,041h,0a1h,0a1h,0a1h,041h	; f922  WQQA..A.QQAA...A
	defb 051h,041h,041h,041h,041h,041h,0a1h,0a1h,041h,041h,041h,041h,041h,0a1h,0a1h,041h	; f932  QAAAAA..AAAAA..A
	defb 041h,041h,041h,041h,0a1h,0a1h,0a1h,041h,041h,041h,041h,041h,0a1h,0a1h,0a1h,0a1h	; f942  AAAA...AAAAA....
	defb 041h,041h,041h,041h,051h,0a1h,0a1h,0a1h,041h,041h,041h,041h,041h,0a1h,0a1h,0a1h	; f952  AAAAQ...AAAAA...
	defb 041h,041h,041h,041h,041h,0a1h,0a1h,0a1h,041h,041h,041h,041h,041h,041h,0a1h,0a1h	; f962  AAAAA...AAAAAA..
	defb 041h,041h,0a1h,041h,0a1h,041h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,041h,0a1h,0a1h	; f972  AA.A.A.......A..
