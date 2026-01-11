;===========================================
; Program: Another way to check Odd Even using SHR.asm
; Purpose: Check if a number is odd or even using SHR (Shift Right)
; Method: Use SHR to shift right by 1 bit, moving LSB to carry flag
;         If LSB = 1 (odd), carry flag is set
;         If LSB = 0 (even), carry flag is clear
; Number: 27H (39 decimal, which is odd)
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
X DB 27H                        ; Number to check (27H = 39 decimal, odd)
EVENMSG DB 10,13, "Number is even $"  ; Even message with newline
ODDMSG DB 10,13, "Number is odd $"    ; Odd message with newline
DATA ENDS
CODE SEGMENT
   START: 
   MOV AX, DATA         ; Load data segment address
   MOV DS, AX           ; Set DS register to data segment
   MOV AH, X            ; Load number into AH register
   SHR AH, 1            ; Shift right by 1 bit: LSB -> carry flag, 0 -> MSB
                        ; If original LSB was 1 (odd), carry flag is set
                        ; If original LSB was 0 (even), carry flag is clear
   JC ODD               ; Jump to ODD if carry flag is set (number was odd)
   
   ; Number is even
   LEA DX, EVENMSG      ; Load address of even message
   MOV AH, 09H          ; DOS function 09H - display string
   INT 21H              ; Call DOS interrupt to display message
   JMP LAST             ; Jump to program termination
   
ODD: 
    ; Number is odd
    LEA DX, ODDMSG      ; Load address of odd message
    MOV AH, 09H         ; DOS function 09H - display string
    INT 21H             ; Call DOS interrupt to display message
    JMP LAST            ; Jump to program termination
    
LAST:
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START