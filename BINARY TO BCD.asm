;===========================================
; Program: BINARY TO BCD.asm
; Purpose: Convert binary number to BCD (Binary Coded Decimal) format
;          and display it as a string on console
; Method: Repeatedly divide by 10, push digits on stack, then pop to form string
; Input: 01A9H (425 in decimal)
; Output: String "425" displayed on console
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
    BIN_NUM DW 01A9H       ; Binary number to convert (01A9H = 425 decimal)
    STRFORM DB 6 DUP('$')  ; String buffer for BCD representation (max 5 digits + terminator)
DATA ENDS

CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    XOR AX, AX          ; Clear AX register
    XOR DX, DX          ; Clear DX register
    MOV AX, BIN_NUM     ; Load binary number to be converted
    MOV BX, 10          ; Set divisor to 10 (for decimal conversion)
    MOV CX, 0           ; Initialize digit counter
    
    ; Extract digits by repeatedly dividing by 10
    DIVLOOP:
        DIV BX          ; Divide AX by 10: AX = quotient, DX = remainder (digit)
        PUSH DX         ; Push digit onto stack
        XOR DX, DX      ; Clear remainder for next division
        INC CX          ; Increment digit counter
        CMP AX, 0       ; Check if quotient is zero
        JNE DIVLOOP     ; If not zero, continue extracting digits
        
    ; Build string from digits (pop from stack in reverse order)
    LEA SI, STRFORM     ; Load address of string buffer
    FORMSTR:
        POP DX          ; Pop digit from stack
        ADD DL, '0'     ; Convert digit to ASCII character
        MOV [SI], DL    ; Store character in string buffer
        INC SI          ; Move to next position in buffer
        DEC CX          ; Decrement digit counter
        JNZ FORMSTR     ; Continue until all digits processed
        
    ; Display the converted string
    PRINTSTR:
        LEA DX, STRFORM ; Load address of string to display
        MOV AH, 09H     ; DOS function 09H - display string
        INT 21H         ; Call DOS interrupt to display
        
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
        
CODE ENDS   
END START