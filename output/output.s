	.build_version macos, 15, 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:                                ; %entry
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	w8, #20                         ; =0x14
	mov	w9, #4                          ; =0x4
	mov	w10, #16                        ; =0x10
	stp	w9, w8, [sp, #24]
	mov	w8, #12                         ; =0xc
	cmp	w9, #19
	stp	w8, w10, [sp, #16]
	b.gt	LBB0_2
; %bb.1:                                ; %L0
	ldr	w8, [sp, #28]
Lloh0:
	adrp	x19, l_fmt@PAGE
Lloh1:
	add	x19, x19, l_fmt@PAGEOFF
	mov	x0, x19
	str	x8, [sp]
	bl	_printf
	ldr	w8, [sp, #20]
	mov	x0, x19
	str	x8, [sp]
	bl	_printf
LBB0_2:                                 ; %L1
	ldr	w8, [sp, #16]
Lloh2:
	adrp	x0, l_fmt@PAGE
Lloh3:
	add	x0, x0, l_fmt@PAGEOFF
	str	x8, [sp]
	bl	_printf
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	mov	w0, wzr
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.loh AdrpAdd	Lloh0, Lloh1
	.loh AdrpAdd	Lloh2, Lloh3
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__const
l_fmt:                                  ; @fmt
	.asciz	"%d\n"

.subsections_via_symbols
