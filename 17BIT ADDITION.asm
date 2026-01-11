;===========================================
; Program: 17BIT ADDITION.asm
; Purpose: Add two 17-bit numbers (stored as 32-bit values)
; Method: Add lower 16 bits first, then add upper bits with carry
; Numbers: NUM contains two 16-bit words representing a 32-bit number
; Result: SUM stores the result with overflow detection
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
NUM DW 1234H, 0F234H    ; Two 16-bit values representing larger numbers
SUM DW 2 DUP(0)         ; Result storage (32-bit)
DATA ENDS 




CODE SEGMENT
START: 
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    
    ; Add the two numbers
    MOV AX, NUM         ; Load first number (1234H)
    MOV BX, 0H          ; Initialize high-order result to 0
    ADD AX, NUM+2       ; Add second number (0F234H) to first
    JNC DOWN            ; Jump if no carry generated
    
    ; Handle carry (overflow from 16-bit addition)
    INC BX              ; Increment high-order part for carry
    
DOWN: 
    MOV SUM, AX         ; Store low-order 16 bits of result
    MOV SUM+2, BX       ; Store high-order 16 bits of result
    
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START