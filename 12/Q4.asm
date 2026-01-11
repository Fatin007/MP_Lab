;===========================================
; Program: Q4.asm (sOLVE folder)
; Purpose: Reverse the bits of a byte (bit reversal)
; Method: Shift left from AL into carry, then rotate carry into BL
; Input: 34H (00110100 in binary)
; Output: BL contains reversed bits (00101100 = 2CH)
; Algorithm: Use SHL and RCR to transfer bits in reverse order
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
NUM DB 34H              ; Byte to reverse (34H = 00110100 binary)
DATA ENDS
CODE SEGMENT
ASSUME CS:CODE,DS:DATA

START: 
    MOV AX,DATA         ; Load data segment address
    MOV DS,AX           ; Set DS register to data segment
    XOR AX, AX          ; Clear AX register
    MOV AL, NUM         ; Load byte to reverse into AL
    MOV BL, 0H          ; Initialize BL to store reversed bits
    MOV CX, 8           ; Set loop counter for 8 bits
    
    THELP:
    SHL AL, 1           ; Shift AL left: MSB -> carry flag, 0 -> LSB
    RCR BL, 1           ; Rotate BL right through carry: carry -> MSB, LSB -> carry
    LOOP THELP          ; Repeat for all 8 bits
    
    ; BL now contains the bit-reversed value of original AL
    
    MOV AH,4CH          ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START

ret




