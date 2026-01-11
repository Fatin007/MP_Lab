;===========================================
; Program: Q3.asm (sOLVE folder)
; Purpose: Compare two strings and determine if they are equal
; Method: Use REPE CMPSB to compare strings byte by byte
; Strings: "HELLO WORLD FROM AHMED" vs "HELLO WORLD FROM AHMAED"
; Note: Second string has "AHMAED" (typo), so strings are different
; Result: Displays appropriate message based on comparison
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

; multi-segment executable file template.

DATA SEGMENT
    ; First string to compare
    SOURCEDATA db "HELLO WORLD FROM AHMED$"
    LEN EQU $-SOURCEDATA                    ; Calculate length of first string
    ; Second string to compare (note the typo: AHMAED instead of AHMED)
    STR DB "HELLO WORLD FROM AHMAED$"   
    ; Messages for comparison results
    STREQ DB 'STR ARE SAME$'               ; Message when strings are equal
    STRNEQ DB 'STR ARE NOT SAME$'          ; Message when strings are different
DATA ENDS
code segment
start:
; set segment registers:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS for source string
    MOV ES, AX          ; Set ES for destination string (same segment)
    
    ; Prepare for string comparison
    LEA SI, SOURCEDATA  ; Load address of first string into SI (source index)
    LEA DI, STR         ; Load address of second string into DI (destination index)
    MOV CX, LEN         ; Load string length into CX (repeat counter)
    CLD                 ; Clear direction flag (forward comparison)
    
    ; Compare strings byte by byte
    REPE CMPSB          ; Repeat while equal: compare SI and DI bytes, increment both
    JE STREQUAL         ; Jump if strings are equal (zero flag set)
    
    ; Strings are different
    LEA DX, STRNEQ      ; Load address of "not same" message
    MOV AH, 09H         ; DOS function 09H - display string
    INT 21H             ; Call DOS interrupt to display message
    JMP EXIT            ; Jump to program termination
    
    STREQUAL:
    ; Strings are equal
    LEA DX, STREQ       ; Load address of "same" message
    MOV AH, 09H         ; DOS function 09H - display string
    INT 21H             ; Call DOS interrupt to display message
    JMP EXIT            ; Jump to program termination
    
    EXIT:
    MOV AH, 4CH         ; DOS terminate function
    INT 21H             ; Exit program
      
ends

end start ; set entry point and stop the assembler.
