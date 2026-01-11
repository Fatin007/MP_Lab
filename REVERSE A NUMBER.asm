;===========================================
; Program: REVERSE A NUMBER.asm
; Purpose: Reverse the digits of a given number
; Method: Repeatedly divide by 10 to extract digits,
;         then multiply reversed number by 10 and add digit
; Example: 1234H (4660 decimal) -> reversed number
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
NUM DW 1234H            ; Original number to reverse (1234H = 4660 decimal)
REV DW 0                ; Variable to store reversed number
QUO DW 0                ; Quotient after division
REM DW 0                ; Remainder (digit extracted)
DATA ENDS
CODE SEGMENT
ASSUME CS:CODE,DS:DATA

START: 
    MOV AX,DATA         ; Load data segment address
    MOV DS,AX           ; Set DS register to data segment
    MOV AX, NUM         ; Load the number to be reversed into AX
    MOV CX, 10H         ; Set divisor to 10 (decimal) for digit extraction
    
THELOOP:   
    ; Extract rightmost digit
    DIV CX              ; Divide AX by 10: AX = quotient, DX = remainder (digit)
    MOV REM, DX         ; Store the extracted digit
    MOV QUO, AX         ; Store the quotient
    
    ; Build reversed number
    XOR DX, DX          ; Clear DX for multiplication
    MOV AX, REV         ; Load current reversed number
    MUL CX              ; Multiply by 10 to shift digits left
    ADD AX, REM         ; Add the extracted digit to rightmost position
    MOV REV, AX         ; Store updated reversed number
    
    ; Check if more digits to process
    MOV AX, QUO         ; Load quotient (remaining number)
    CMP AX, 0           ; Check if any digits left
    JNE THELOOP         ; If not zero, continue reversing

    ; Reversed number is now in REV
    MOV AX, REV         ; Load reversed number (result)
    MOV AH,4CH          ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START