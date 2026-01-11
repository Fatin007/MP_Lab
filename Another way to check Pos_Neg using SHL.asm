;===========================================
; Program: Another way to check Pos_Neg using SHL.asm
; Purpose: Check if a number is positive or negative using SHL (Shift Left)
; Method: Use SHL to shift left by 1 bit, moving MSB (sign bit) to carry flag
;         If MSB = 1 (negative), carry flag is set
;         If MSB = 0 (positive), carry flag is clear
; Number: 92H (146 decimal, MSB=1, so negative in signed interpretation)
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
X DB 92H                            ; Number to check (92H = 146 decimal, MSB=1)
PMSG DB 10,13, "Number is positive $"  ; Positive message with newline
NMSG DB 10,13, "Number is negative $"  ; Negative message with newline
DATA ENDS
CODE SEGMENT
   START: 
   MOV AX, DATA         ; Load data segment address
   MOV DS, AX           ; Set DS register to data segment
   MOV AH, X            ; Load number into AH register
   SHL AH, 1            ; Shift left by 1 bit: MSB -> carry flag, 0 -> LSB
                        ; If original MSB was 1 (negative), carry flag is set
                        ; If original MSB was 0 (positive), carry flag is clear
   JC N                 ; Jump to N if carry flag is set (number is negative)
   
   ; Number is positive
   LEA DX, PMSG         ; Load address of positive message
   MOV AH, 09H          ; DOS function 09H - display string
   INT 21H              ; Call DOS interrupt to display message
   JMP LAST             ; Jump to program termination
   
N: 
    ; Number is negative
    LEA DX, NMSG        ; Load address of negative message
    MOV AH, 09H         ; DOS function 09H - display string
    INT 21H             ; Call DOS interrupt to display message
    JMP LAST            ; Jump to program termination
    
LAST:
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START