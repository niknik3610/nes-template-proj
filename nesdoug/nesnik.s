; Written by Niklas H
; 05.12.2026 
.export _rand_8_bit

.segment "CODE"

;unsigned char __fastcall__ rand_8_bit(unsigned char seed);
_rand_8_bit:
	LDA #$01			; get seed
	AND	#$B8		; mask non feedback bits
				; for maximal length run with 8 bits we need
				; taps at b7, b5, b4 and b3
	LDX	#$05		; bit count (shift top 5 bits)
	LDY	#$00		; clear feedback count
F_loop:
	ASL	A		; shift bit into carry
	BCC	bit_clr		; branch if bit = 0

	INY			; increment feedback count (b0 is XOR all the
				; shifted bits from A)
bit_clr:
	DEX			; decrement count
	BNE	F_loop		; loop if not all done

no_clr:
	TYA			; copy feedback count
	LSR	A		; bit 0 into Cb
	LDA RAND_SEED			; get seed back
	ROL	A		; rotate carry into byte
    LDX RAND_SEED
	RTS			; done
