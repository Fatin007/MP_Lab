;===========================================
; Program: 128BIT ADDITION.asm
; Purpose: Add two 128-bit numbers using 16-bit arithmetic
; Method: Add corresponding 16-bit segments with carry propagation
; Numbers: NUM1 and NUM2 are 8-word arrays (128 bits each)
; Result: RES stores the 128-bit sum
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
    ; First 128-bit number (8 words = 128 bits)
    NUM1 DW 10H, 20H, 30H, 40H, 50H, 60H, 70H, 80H
    ; Second 128-bit number (8 words = 128 bits)  
    NUM2 DW 20H, 40H, 60H, 80H, A0H, C0H, E0H, A1H
    ; Result array for 128-bit sum
    RES DW 8 DUP(0)
DATA ENDS          

CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    CLC                 ; Clear carry flag before addition
    MOV CX, 8           ; Set loop counter for 8 words (128 bits / 16 bits)
    LEA SI, NUM1        ; Load address of first number
    LEA DI, NUM2        ; Load address of second number
    LEA BP, RES         ; Load address of result array
    
    SUMLP:
        MOV AX, [SI]    ; Load word from NUM1
        MOV BX, [DI]    ; Load corresponding word from NUM2
        ADC AX, BX      ; Add with carry from previous operation
        MOV [BP], AX    ; Store result word
        
        ; Move to next word positions
        ADD DI, 2       ; Increment NUM2 pointer by 2 bytes (1 word)
        ADD SI, 2       ; Increment NUM1 pointer by 2 bytes (1 word)
        ADD BP, 2       ; Increment result pointer by 2 bytes (1 word)
    LOOP SUMLP          ; Repeat for all 8 words
    
    ; 128-bit addition complete, result stored in RES array
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START