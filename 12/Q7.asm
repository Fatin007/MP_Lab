;===========================================
; Program: Q7.asm (sOLVE folder)
; Purpose: Generate Fibonacci sequence (first 15 numbers)
; Method: F(n) = F(n-1) + F(n-2), starting with F(0)=0, F(1)=1
; Sequence: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377
; Storage: Array FIB stores 15 Fibonacci numbers
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
    FIB DW 15 DUP(0)    ; Array to store 15 Fibonacci numbers
    LEN EQU ($-FIB)/2   ; Calculate array length (15 elements)
DATA ENDS
CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    LEA SI, FIB         ; Load address of Fibonacci array
    
    ; Initialize first two Fibonacci numbers
    MOV [SI], 0         ; F(0) = 0
    MOV [SI+2], 1       ; F(1) = 1
    ADD SI, 4           ; Move pointer to F(2) position
    
    ; Generate remaining Fibonacci numbers
    MOV CX, LEN         ; Load array length
    DEC CX              ; Decrement for F(0)
    DEC CX              ; Decrement for F(1) (remaining: 13 numbers)
    
    THELOOP:
    MOV AX, [SI-2]      ; Load F(n-1) into AX
    MOV BX, [SI-4]      ; Load F(n-2) into BX
    ADD AX, BX          ; Calculate F(n) = F(n-1) + F(n-2)
    MOV [SI], AX        ; Store F(n) in current position
    ADD SI, 2           ; Move to next array position
    LOOP THELOOP        ; Continue until all numbers generated

EXIT:
    ; Fibonacci sequence is now complete in FIB array
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START
    