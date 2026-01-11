;===========================================
; Program: BUBBLESORT.asm
; Purpose: Sort an array of numbers using Bubble Sort algorithm
; Method: Compare adjacent elements and swap if first > second
;         Repeat for all elements until array is sorted
; Array: 5 elements - 0042H, 0034H, 0016H, 0026H, 0009H
; Result: Array sorted in ascending order
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
    ARR DW 0042H, 0034H, 0016H, 0026H, 0009H  ; Array to sort (5 elements)
    LEN EQU ($-ARR)/2                           ; Calculate array length (5 elements)
DATA ENDS
CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    MOV CX, LEN - 1     ; Outer loop counter (n-1 passes)
    MOV BX, LEN - 1     ; Initialize BX for inner loop
    
    OUTERLOOP:
    MOV BX, CX          ; Set inner loop counter
    LEA SI, ARR         ; Load address of array into SI
    
    INNERLOOP: 
    MOV AX, [SI]        ; Load first element into AX
    MOV DX, [SI + 2]    ; Load next element into DX
    CMP AX, DX          ; Compare first with second element
    JG NEXTITER         ; If first <= second, no swap needed
    
    ; Swap elements (first > second)
    MOV [SI], DX        ; Store second element in first position
    MOV [SI + 2], AX    ; Store first element in second position
    
    NEXTITER:
    ADD SI, 2           ; Move to next pair of elements
    DEC BX              ; Decrement inner loop counter
    JNZ INNERLOOP       ; Continue inner loop if BX != 0
    
    DEC CX              ; Decrement outer loop counter
    JNZ OUTERLOOP       ; Continue outer loop if CX != 0
    
    ; Array is now sorted
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START
