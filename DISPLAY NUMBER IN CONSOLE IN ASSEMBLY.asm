;===========================================
; Program: DISPLAY NUMBER IN CONSOLE IN ASSEMBLY.asm
; Purpose: Convert a binary number to decimal and display on console
; Method: Repeatedly divide by 10, extract digits, convert to ASCII
; Number: 1234H (4660 in decimal)
; Output: Displays "4660" on console character by character
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
    NUM DW 1234H        ; Number to display (1234H = 4660 decimal)
DATA ENDS

CODE SEGMENT 
     
START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    XOR AX, AX          ; Clear AX register
    XOR CX, CX          ; Clear CX (digit counter)
    MOV AX, NUM         ; Load number to be displayed
    
    ; Extract digits by repeatedly dividing by 10
DIVLOOP:   
    MOV BX, 10H         ; Set divisor to 10 (decimal)
    DIV BX              ; Divide AX by 10: AX = quotient, DX = remainder (digit)
    PUSH DX             ; Push digit onto stack for later retrieval
    XOR DX, DX          ; Clear remainder for next division
    INC CX              ; Increment digit counter
    CMP AX, 0H          ; Check if quotient is zero
    JNE DIVLOOP         ; If not zero, continue extracting digits
    
    ; Display digits (pop from stack in reverse order)
PRINTLOOP:
    POP DX              ; Pop digit from stack
    ADD DX, '0'         ; Convert digit to ASCII character
    MOV AH, 02H         ; DOS function 02H - display character
    INT 21H             ; Call DOS interrupt to display character
    LOOP PRINTLOOP      ; Continue until all digits displayed

EXIT:
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START