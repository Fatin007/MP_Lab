;===========================================
; Program: Find GCD.asm
; Purpose: Find Greatest Common Divisor (GCD) of two numbers
; Method: Euclidean Algorithm - repeatedly divide and swap until remainder = 0
; Numbers: NUM1 = 4, NUM2 = 10
; Algorithm: GCD(a,b) = GCD(b, a mod b) until b = 0
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT 
    NUM1 DW 0004H           ; First number (4 in decimal)
    NUM2 DW 000AH           ; Second number (10 in decimal)
    GCD DW DUP(0)           ; Variable to store the GCD result
DATA ENDS

CODE SEGMENT  
START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    MOV AX, NUM2        ; Load second number into AX (dividend)
    MOV BX, NUM1        ; Load first number into BX (divisor)
    
    THELOOP:
    DIV BX              ; Divide AX by BX: AX = quotient, DX = remainder
    CMP DX, 0           ; Check if remainder is zero
    JZ GCDFOUND         ; If remainder = 0, GCD is found
    
    ; Apply Euclidean algorithm: GCD(a,b) = GCD(b, a mod b)
    CALL PERFORMSWITCH  ; Swap numbers: new dividend = old divisor, new divisor = remainder
    JMP THELOOP         ; Continue the algorithm
    
PERFORMSWITCH:
    MOV AX, BX          ; AX = old divisor (becomes new dividend)
    MOV BX, DX          ; BX = remainder (becomes new divisor)
    XOR DX, DX          ; Clear DX for next division
    RET                 ; Return to main loop
    
GCDFOUND:
    MOV GCD, BX         ; Store the GCD (current divisor when remainder = 0)
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START