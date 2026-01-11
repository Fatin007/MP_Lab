;===========================================
; Program: Q6.asm (sOLVE folder)
; Purpose: Sort an array using Bubble Sort algorithm (ascending order)
; Method: Compare adjacent elements, swap if first > second
; Array: 5 elements - 0042H, 0034H, 0016H, 0026H, 0009H
; Result: Array sorted as 0009H, 0016H, 0026H, 0034H, 0042H
; Note: This is identical to BUBBLESORT.asm
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
    ; Array to be sorted (5 elements)
    ARR DW 0042H, 0034H, 0016H, 0026H, 0009H  
    LEN EQU ($-ARR)/2                           ; Calculate array length
DATA ENDS
CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    MOV CX, LEN - 1     ; Outer loop counter (n-1 passes needed)
    MOV BX, LEN - 1     ; Initialize BX for inner loop
    
    OUTERLOOP:
    MOV BX, CX          ; Set inner loop counter
    LEA SI, ARR         ; Load address of array into SI
    
    INNERLOOP: 
    MOV AX, [SI]        ; Load current element into AX
    MOV DX, [SI + 2]    ; Load next element into DX
    CMP AX, DX          ; Compare current with next element
    JG NEXTITER         ; If current <= next, no swap needed
    
    ; Swap elements (current > next for ascending order)
    MOV [SI], DX        ; Store next element in current position
    MOV [SI + 2], AX    ; Store current element in next position
    
    NEXTITER:
    ADD SI, 2           ; Move to next pair of elements (word = 2 bytes)
    DEC BX              ; Decrement inner loop counter
    JNZ INNERLOOP       ; Continue inner loop if BX != 0
    
    DEC CX              ; Decrement outer loop counter
    JNZ OUTERLOOP       ; Continue outer loop if CX != 0
    
    ; Array is now sorted in ascending order
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START
