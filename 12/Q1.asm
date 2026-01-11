;===========================================
; Program: Q1.asm (sOLVE folder)
; Purpose: Count the number of 1 bits in a binary number
; Method: Rotate bits left and check carry flag to count 1s
; Number: 1234H - count how many bits are set to 1
; Algorithm: Rotate left by 15, check carry, rotate right by 15
; Result: AX contains the count of 1 bits
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
    NUM DW 1234H        ; Number to analyze (1234H in binary)
DATA ENDS
CODE SEGMENT 
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    MOV BX, NUM         ; Load number into BX for bit manipulation
    XOR AX, AX          ; Initialize bit counter to 0
    MOV CL, 0FH         ; Set CL to 15 (0FH = 15 decimal)
    
    CNTLOOP:
    ROL BX, CL          ; Rotate left by 15 positions (brings bit 0 to MSB)
    JC INCAX            ; Jump if carry flag is set (MSB was 1)
    
    INLP:
    ROR BX, CL          ; Rotate right by 15 to restore original position
    LOOP CNTLOOP        ; Decrement CX and continue (checks each bit)
    JMP EXIT            ; Jump to exit when all bits checked
    
    INCAX:
    INC AX              ; Increment bit counter (found a 1 bit)
    JMP INLP            ; Jump back to continue checking
    
EXIT:
    ; AX now contains the count of 1 bits in the original number
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START