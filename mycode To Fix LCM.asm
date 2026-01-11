;===========================================
; Program: mycode To Fix LCM.asm
; Purpose: Calculate LCM (Least Common Multiple) of two numbers
; Method: Use the property LCM(a,b) = (a*b)/GCD(a,b)
;         Keep adding first number until divisible by second
; Numbers: 5 and 4, LCM should be 20
; Note: This code has some syntax errors that need fixing
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
NUM DW 05,04            ; Two numbers: 5 and 4
LCM DW 2 DUP(0)         ; Storage for LCM result
DATA ENDS
CODE SEGMENT
ASSUME CS:CODE,DS:DATA
START: 
    MOV AX,DATA         ; Load the Data segment address to AX
    MOV DS,AX           ; Move the Data from AX to DS register
    MOV DX,0H           ; Initialize the DX register to 0
    MOV AX,NUM          ; Move the first number to AX
    MOV BX,NUM+2        ; Move the second number to BX
    
UP: 
    PUSH AX             ; Store AX on stack
    PUSH DX             ; Store the remainder value in DX on stack
    DIV BX              ; Divide the first number by second number
    CMP DX,0            ; Compare the remainder (FIXED: added CMP)
    JE EXIT             ; If remainder is zero, go to EXIT label
                        ; If remainder is non-zero, continue
    POP DX              ; Retrieve the remainder from stack
    POP AX              ; Retrieve the quotient from stack
    ADD AX,NUM          ; Add first number with AX (multiply by adding)
    JNC DOWN            ; If no carry jump to DOWN label
    INC DX              ; Increment DX if there was carry
    
DOWN: 
    JMP UP              ; Jump to Up label to continue
    
EXIT: 
    POP LCM+2           ; Store high-order result
    POP LCM             ; Store low-order result (LCM found)
    MOV AH,4CH          ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START