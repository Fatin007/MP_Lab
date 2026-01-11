;===========================================
; Program: SUM N INTEGERS.asm
; Purpose: Calculate sum of N integers from an array
; Method: Loop through array elements and accumulate sum
; Array: 6 integers in hexadecimal format
; Result: SUM contains the total of all array elements
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT 
    ; Array of 6 integers to be summed
    ARRAY DW 00A1H, 021AH, 0045H, 041AH, 0010H, 0060H
    LEN EQU ($-ARRAY)/2     ; Calculate array length (6 elements)
    SUM DW 2 DUP(0)         ; Storage for sum result
DATA ENDS   
CODE SEGMENT                                            
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    MOV CX, LEN         ; Load array length into loop counter
    LEA SI, ARRAY       ; Load effective address of array
    XOR AX, AX          ; Initialize sum to 0
    
    SUMLOOP:
    ADC AX, [SI]        ; Add current array element to sum (with carry)
    INC SI              ; Move to next array element
    INC SI              ; Increment again (word = 2 bytes)
    DEC CX              ; Decrement loop counter
    JNZ SUMLOOP         ; Continue loop if counter != 0
    
    MOV SUM, AX         ; Store final sum in SUM variable
       
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START