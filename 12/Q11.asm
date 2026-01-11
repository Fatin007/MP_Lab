;===========================================
; Program: Q11.asm (sOLVE folder)
; Purpose: Calculate mathematical expression and find first positive result
; Formula: Result = ((x-30) * 5) / 9 + 7, where x starts from 1
; Method: Loop through values of x until result > 0, then store result
; Range: x from 1 to MAX (28), find first positive result
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT
     RES DW 1 DUP(0)    ; Storage for the result
     MAX DW 28          ; Maximum value for x (loop limit)
DATA ENDS 

CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    
    MOV CX, 0           ; Initialize x counter (will be incremented to start from 1)
    
    THELOOP:
    INC CX              ; Increment x (x = 1, 2, 3, ...)
    
    ; Calculate: ((x-30) * 5) / 9 + 7
    MOV AX, CX          ; Load x into AX
    SUB AX, 30          ; Calculate (x-30)
    MOV BX, 5           ; Load multiplier 5
    IMUL BX             ; Multiply: (x-30) * 5 (signed multiplication)
    MOV BX, 9           ; Load divisor 9
    IDIV BX             ; Divide: ((x-30) * 5) / 9 (signed division)
    ADD AX, 7           ; Add 7: ((x-30) * 5) / 9 + 7
    
    ; Check if result is positive
    MOV BX, MAX         ; Load maximum limit
    CMP AX, 0           ; Compare result with 0
    JG THERES           ; Jump if result > 0 (positive result found)
    
    ; Check if we've reached maximum iterations
    CMP CX, MAX         ; Compare current x with maximum
    JNE THELOOP         ; Continue loop if x < MAX
    JMP EXIT            ; Exit if no positive result found within range
    
    THERES:
    ; Positive result found, store it
    LEA BX, RES         ; Load address of result storage
    MOV [BX], AX        ; Store the positive result
    JMP EXIT            ; Exit program
     
EXIT:
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START