;===========================================
; Program: SUM 15 NUMBER FROM ARRAY Q8 JUST ADD 50 NUMBERS.asm (sOLVE folder)
; Purpose: Calculate sum and average of 15 numbers from an array
; Method: Loop through array elements, add them up, then divide by count
; Note: Despite filename mentioning "50 numbers", array contains 15 elements
; Array: Contains 15 hexadecimal values
; Result: SUM contains total, AVG contains average value
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

DATA SEGMENT 
SUM DW 1 DUP(0)         ; Variable to store the sum of all numbers
AVG DW 1 DUP(0)         ; Variable to store the average
; Array of 15 numbers to be summed (not 50 as filename suggests)
ARR DW 0010H, 0020H, 0100H, 0200H, 0030H, 0040H, 0300H, 0400H, 0050H, 0060H, 0500H, 0600H, 0070H, 0080H, 0090H
LEN EQU ($-ARR)/2       ; Calculate array length (15 elements)
DATA ENDS

CODE SEGMENT
    START:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS register to data segment
    LEA BX, ARR         ; Load effective address of array into BX
    MOV CX, LEN         ; Load array length into CX (loop counter = 15)
    XOR AX, AX          ; Clear AX register (initialize sum = 0)
    XOR SI, SI          ; Clear SI register (array index = 0)
    
    SUMLOOP:
    MOV DX, [BX][SI]    ; Load array element at index SI into DX
    ADC AX, DX          ; Add element to sum (with carry)
    INC SI              ; Increment index to point to next element
    INC SI              ; Increment again (word = 2 bytes)
    LOOP SUMLOOP        ; Decrement CX and loop if CX != 0
    
    MOV SUM, AX         ; Store final sum in SUM variable
    
    ; Calculate average (sum / count)
    MOV AX, SUM         ; Load sum into AX for division
    MOV BX, LEN         ; Load array length into BX (divisor = 15)
    XOR DX, DX          ; Clear DX for division (DX:AX / BX)
    DIV BX              ; Divide sum by count: AX = average, DX = remainder
    MOV AVG, AX         ; Store average in AVG variable
	
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
    
CODE ENDS
END START