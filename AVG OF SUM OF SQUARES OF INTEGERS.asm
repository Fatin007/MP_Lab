;===========================================
; Program: AVG OF SUM OF SQUARES OF INTEGERS.asm
; Purpose: Calculate average of sum of squares of array elements
; Method: Square each element, sum all squares, then divide by count
; Formula: Average = (Σ(ai²)) / n where ai are array elements
; Array: 12 byte values, result is average of their squares
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT 
RES DD 1 DUP(0)         ; 32-bit variable for sum of squares
; Array of 12 byte values to be processed
ARR DB 010H, 020H, 030H, 040H, 050H, 060H, 070H, 080H, 090H, 0A0H, 0A1H, 0A2H
LEN EQU ($-ARR)         ; Calculate array length (12 bytes)
FRES DW 1 DUP(0)        ; Final result (average)
DATA ENDS

CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    XOR AX, AX          ; Clear AX register
    LEA SI, ARR         ; Load effective address of array
    MOV CX, LEN         ; Load array length into loop counter
    XOR DX, DX          ; Clear DX for high-order sum
    XOR BX, BX          ; Clear BX for low-order sum
    
    SUMLP:
    MOV AL, [SI]        ; Load array element (byte) into AL
    MUL AL              ; Square the element: AL * AL -> AX
    ADD BX, AX          ; Add squared value to low-order sum
    ADC DX, 0           ; Add carry to high-order sum
    XOR AX, AX          ; Clear AX for next iteration
    INC SI              ; Move to next array element
    LOOP SUMLP          ; Continue until all elements processed
    
    ; Store 32-bit sum of squares
    MOV CX, LEN         ; Reload array length for division
    MOV WORD PTR RES, BX     ; Store low-order 16 bits of sum
    MOV WORD PTR RES+2, DX   ; Store high-order 16 bits of sum
    
    ; Calculate average: sum of squares / count
    MOV DX, WORD PTR RES+2   ; Load high-order 16 bits into DX
    MOV AX, WORD PTR RES     ; Load low-order 16 bits into AX
    DIV CX              ; Divide 32-bit sum by count: AX = average
    MOV FRES, AX        ; Store final result (average)
    
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START