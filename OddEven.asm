;===========================================
; Program: OddEven.asm
; Purpose: Check if a given number is odd or even
; Method: Uses ROR (Rotate Right) to check the least significant bit
;         If LSB = 1, number is odd; if LSB = 0, number is even
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
NUM DB 08H              ; The number to check (08H = 8 in decimal, which is even)
MES1 DB 10,13,'DATA IS EVEN $'  ; Message for even numbers (10=Line Feed, 13=Carriage Return)
MES2 DB 10,13,'DATA IS ODD $'   ; Message for odd numbers
DATA ENDS
CODE SEGMENT

START: 
    MOV AX,DATA         ; Load data segment address into AX
    MOV DS,AX           ; Set DS register to point to data segment
    MOV AL,NUM          ; Move the number to AL register for processing
    ROR AL,1            ; Rotate right by 1 position - moves LSB to carry flag
                        ; If LSB was 1 (odd), carry flag is set
                        ; If LSB was 0 (even), carry flag is clear
    JC ODD              ; Jump to ODD label if carry flag is set (number is odd)
    
    ; Number is even - display even message
    MOV DX,OFFSET MES1  ; Load address of even message into DX
    JMP EXIT            ; Jump to exit routine
    
ODD: 
    MOV DX,OFFSET MES2  ; Load address of odd message into DX
    
EXIT: 
    MOV AH,09H          ; DOS function 09H - display string
    INT 21H             ; Call DOS interrupt to display message
    MOV AH,4CH          ; DOS function 4CH - terminate program
    INT 21H             ; Call DOS interrupt to exit
    
CODE ENDS
END START