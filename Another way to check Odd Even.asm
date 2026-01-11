;===========================================
; Program: Another way to check Odd Even.asm
; Purpose: Check if a number is odd or even using TEST instruction
; Method: Use TEST instruction to check least significant bit (LSB)
;         TEST performs bitwise AND without changing operands
;         If LSB = 1, zero flag is clear (odd)
;         If LSB = 0, zero flag is set (even)
; Number: 28H (40 decimal, which is even)
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
X DB 28H                    ; Number to check (28H = 40 decimal, even)
MSG1 DB 10,13, "Number is even $"  ; Even message with newline
MSG2 DB 10,13, "Number is odd $"   ; Odd message with newline
DATA ENDS
CODE SEGMENT
   START: 
   MOV AX, DATA         ; Load data segment address
   MOV DS, AX           ; Set DS register to data segment
   MOV AH, X            ; Load number into AH register
   TEST AH, 01H         ; Test LSB by ANDing with 01H (binary: 00000001)
                        ; TEST sets zero flag if result is 0 (even number)
                        ; TEST clears zero flag if result is 1 (odd number)
   JNZ EXIT             ; Jump to EXIT if zero flag is NOT set (odd number)
   
   ; Number is even
   LEA DX, MSG1         ; Load address of even message
   MOV AH, 09H          ; DOS function 09H - display string
   INT 21H              ; Call DOS interrupt to display message
   JMP LAST             ; Jump to program termination
   
EXIT: 
    ; Number is odd
    LEA DX, MSG2        ; Load address of odd message
    MOV AH, 09H         ; DOS function 09H - display string
    INT 21H             ; Call DOS interrupt to display message
    JMP LAST            ; Jump to program termination
    
LAST:
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START