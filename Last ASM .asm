;===========================================
; Program: Last ASM .asm
; Purpose: Calculate sum and average of array elements
; Method: Add all elements in array, then divide by count
; Array: 5 elements with their count specified
; Result: Res contains average, Rem contains remainder
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
; Array of 5 numbers to process
NUM DW 0001H, 000AH, 0025H, 0030H, 0050H
Elements DW 05H         ; Number of elements in array
Res DW ?                ; Variable to store result (average)
Rem DW ?                ; Variable to store remainder
DATA ENDS
CODE SEGMENT
ASSUME CS:CODE,DS:DATA

START: 
    MOV AX,DATA         ; Load data segment address
    MOV DS,AX           ; Set DS register to data segment
    MOV AX, NUM         ; Load first array element into AX
    MOV CX, Elements    ; Load element count into CX
    DEC CX              ; Decrement CX (since first element already loaded)
    LEA BX, NUM         ; Load effective address of array
    
    ADDLOOP:
    INC BX              ; Move to next array element (low byte)
    INC BX              ; Move to next array element (high byte)
    ADD AX, [BX]        ; Add current element to running sum
    LOOP ADDLOOP        ; Continue until all elements processed
    
    ; Calculate average (sum / count)
    XOR BX, BX          ; Clear BX register
    MOV BX, Elements    ; Load element count into BX (divisor)
    DIV BX              ; Divide sum by count: AX = average, DX = remainder
    MOV Res, AX         ; Store average in Res
    MOV Rem, DX         ; Store remainder in Rem

    MOV AH,4CH          ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START