;===========================================
; Program: 32bitadd.asm
; Purpose: Add two 32-bit numbers using 16-bit arithmetic
; Method: Add lower 16 bits first, then add upper 16 bits with carry
; Numbers: NUM1 = FFFFH:FFFFH, NUM2 = 1111H:1111H
; Result: 32-bit sum stored in SUM with overflow detection
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
   NUM1 DW 0FFFFH, 0FFFFH  ; First 32-bit number (FFFFFFFF in hex)
   NUM2 DW 1111H, 1111H    ; Second 32-bit number (11111111 in hex)
   SUM DW 4 DUP(0)         ; Result array for 32-bit sum + overflow
DATA ENDS
CODE SEGMENT
    START:        
        MOV AX, DATA        ; Load data segment address
        MOV DS, AX          ; Set DS register to data segment
        
        ; Add lower 16 bits (LSB)
        MOV AX, NUM1        ; Load lower 16 bits of NUM1
        ADD AX, NUM2        ; Add lower 16 bits of NUM2
        MOV SUM, AX         ; Store lower 16 bits of result
        
        ; Add upper 16 bits (MSB) with carry
        MOV AX, NUM1+2      ; Load upper 16 bits of NUM1
        ADC AX, NUM2+2      ; Add upper 16 bits of NUM2 with carry
        JNC EXIT            ; If no carry, jump to exit
        
        ; Handle overflow (carry from 32-bit addition)
        MOV SUM+4, 01H      ; Set overflow flag (bit 32)
        
    EXIT:
        MOV SUM+2, AX       ; Store upper 16 bits of result
        MOV AH, 4CH         ; DOS terminate function
        INT 21H             ; Exit program
        
CODE ENDS
END START        