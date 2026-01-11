;===========================================
; Program: Q5.asm (sOLVE folder)
; Purpose: Copy a string from data segment to stack segment
; Method: Use REP MOVSB to copy bytes from source to destination
; Source: "HELLO WORLD FROM AHMED" in data segment
; Destination: Stack segment buffer, then display copied string
; Author: Assembly Programming Exercise
; Date: January 2026
;===========================================

; multi-segment executable file template.

DATA SEGMENT
    ; Source string to be copied
    SOURCEDATA db "HELLO WORLD FROM AHMED$"   
    LEN EQU $-SOURCEDATA                    ; Calculate string length
DATA ENDS

stack segment
   DESTDATA dw 128  dup(0)      ; Destination buffer in stack segment (256 bytes)
ends

code segment
start:
; set segment registers:
    MOV AX, DATA        ; Load data segment address
    MOV DS, AX          ; Set DS for source data
    MOV AX, STACK       ; Load stack segment address
    MOV ES, AX          ; Set ES for destination data
    
    ; Prepare for string copy operation
    LEA SI, SOURCEDATA  ; Load source string address into SI
    LEA DI, DESTDATA    ; Load destination buffer address into DI
    MOV CX, LEN         ; Load string length into CX (byte count)
    CLD                 ; Clear direction flag (forward copy)
    
    ; Copy string from data segment to stack segment
    REP MOVSB           ; Repeat move string byte: copy CX bytes from DS:SI to ES:DI
    
    ; Display the copied string
    LEA DX, DESTDATA    ; Load address of copied string
    MOV AH, 09H         ; DOS function 09H - display string
    INT 21H             ; Call DOS interrupt to display
    
    mov ax, 4c00h       ; exit to operating system.
    int 21h    
    
ends

end start ; set entry point and stop the assembler.
