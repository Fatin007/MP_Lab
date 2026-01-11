;===========================================
; Program: Q2.asm (sOLVE folder)
; Purpose: Find the largest number in an array
; Method: Compare each element with current largest value
; Array: 5 elements - 0001H, 000AH, 0125H, 0030H, 0150H
; Result: BIGGEST contains the largest value (0150H = 336 decimal)
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
; Array of 5 numbers to find maximum from
NUM DW 0001H, 000AH, 0125H, 0030H, 0150H
Elements DW 05H         ; Number of elements in array
BIGGEST DW ?            ; Variable to store the largest value
DATA ENDS
CODE SEGMENT
ASSUME CS:CODE,DS:DATA

START: 
    MOV AX,DATA         ; Load data segment address
    MOV DS,AX           ; Set DS register to data segment
    MOV AX, NUM         ; Load first element (not needed, overwritten below)
    MOV CX, Elements    ; Load element count into loop counter
    DEC CX              ; Decrement counter (first element processed separately)
    LEA BX, NUM         ; Load effective address of array
    XOR DX, DX          ; Clear DX register

    ; Initialize BIGGEST with first array element
    MOV AX, [BX]        ; Load first array element
    MOV BIGGEST, AX     ; Set it as initial largest value
    INC BX              ; Move to next element (low byte)
    INC BX              ; Move to next element (high byte)
    
    CHKLOOP:   
    MOV AX, BIGGEST     ; Load current largest value
    MOV DX, [BX]        ; Load current array element
    CMP DX, AX          ; Compare current element with largest
    JG CHANGEBIGGEST    ; If current > largest, update largest
    
    RETURNHERE:
    INC BX              ; Move to next array element (low byte)
    INC BX              ; Move to next array element (high byte)
    LOOP CHKLOOP        ; Continue until all elements checked
    JMP EXIT            ; Jump to program termination

CHANGEBIGGEST:
    MOV AX, [BX]        ; Load the larger value
    MOV BIGGEST, AX     ; Update BIGGEST with new largest value
    JMP RETURNHERE      ; Return to main loop

EXIT:
    ; BIGGEST now contains the largest value from the array
    MOV AH,4CH          ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START