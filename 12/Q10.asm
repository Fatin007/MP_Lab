;===========================================
; Program: Q10.asm (sOLVE folder)
; Purpose: Fill a block of memory with a specific byte value
; Method: Use loop to store same byte value in consecutive memory locations
; Memory: Starting at 2000H:0000H, store 50 bytes of FCH
; Pattern: Creates a block of 50 bytes, each containing FCH (252 decimal)
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
DATA ENDS
CODE SEGMENT
    START:
    MOV AX, 2000H       ; Set up memory segment (2000H)
    MOV DS, AX          ; Set DS to point to segment 2000H
    MOV BL, 0FCH        ; Load the byte value to store (FCH = 252 decimal)
    MOV CX, 50          ; Set loop counter for 50 iterations
    MOV SI, 0000H       ; Initialize memory offset to 0
    
    MOVCALL:
    MOV [SI], BL        ; Store BL value at memory location DS:SI
    INC SI              ; Increment memory pointer to next byte
    LOOP MOVCALL        ; Decrement CX and continue if not zero
   
    ; Memory block 2000H:0000H to 2000H:0031H now filled with FCH
    
EXIT:
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS 
END START