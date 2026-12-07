; Written by Niklas H
; 05.12.2026 
.export _rand_8_bit

.segment "CODE"

; rand_seed
; 	.byte	1		; prng seed byte (must not be zero)
;
;
; _looper: 
;     ldx #$01
;     stx $0010
;     ldx #$00
; loop:
;     stx $0012
;     jsr _rand_8_bit
; done:
;     ldy $0010
;     ldx $0012
;     inx
;     cpx #$ff
;     bne loop
;

;unsigned char __fastcall__ rand_8_bit(unsigned char seed);
_rand_8_bit:
    lda $0010
	and	#$b8		
				
				
	ldx	#$05		
	ldy	#$00		
f_loop:
	asl	a		
	bcc	bit_clr		

	iny			
				
bit_clr:
	dex			
	bne	f_loop		

no_clr:
    tya			
    lsr	A		
    lda	$0010		
    rol	A		
    sta	$0010		
    rts			

