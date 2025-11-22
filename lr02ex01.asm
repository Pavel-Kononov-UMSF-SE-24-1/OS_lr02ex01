.MODEL FLAT, STDCALL
.STACK 1024

; Constants
MB_OK EQU 0         ; Message box type: OK button
NULL EQU 0          ; Standard NULL handle/pointer

.DATA
STR_TITLE DB "Lab. work No. 2.2, OS", 0
STR_BUFFER DB 256 DUP(0) ; Output buffer for wsprintfA

; Output format: Display the final swapped values of all four variables
STR_FORMAT DB "X and Y swapped (Stack): X = %d, Y = %d", 13, 10, "A and B swapped (XCHG): A = %d, B = %d", 0 

; Initial values (Варіант 13: a=99, b=299, x=6, y=7)
a DD 99
b DD 299
x DD 6
y DD 7

; API window display procedures
EXTERN MessageBoxA@16:NEAR
EXTERN wsprintfA:NEAR

.CODE
START:
    ; ----------------------------------------------------
    ; A. Swap X and Y using the stack
    ; ----------------------------------------------------
    
    ; 1. Push value of x onto the stack (6)
    push x          ; Push value of x onto the stack
    
    ; 2. Push value of y onto the stack (7)
    push y          ; Push value of y onto the stack
    
    ; 3. Pop the value of y (7) from the stack and store it in x
    pop x           ; x is now 7.
    
    ; 4. Pop the value of x (6) from the stack and store it in y
    pop y           ; y is now 6.
    
    ; ----------------------------------------------------
    ; B. Swap A and B using the XCHG instruction
    ; ----------------------------------------------------
    
    ; 1. Load the value of a into the EAX register (99)
    mov eax, a      ; Load value of a into EAX
    
    ; 2. Exchange the contents of EAX (99) and variable b (299)
    xchg eax, b     ; b = 99 (original a), EAX = 299 (original b)
    
    ; 3. Store the value from EAX (299) back into a
    mov a, eax      ; a is now 299.
    
    ; ----------------------------------------------------
    ; C. Formatting and displaying the result
    ; ----------------------------------------------------
    
    ; Call wsprintfA to format the result string:
    ; wsprintfA(STR_BUFFER, STR_FORMAT, x, y, a, b)
    
    ; PUSH arguments for wsprintfA (CDECL, right to left)
    push b          ; 5. Swapped B (99)
    push a          ; 4. Swapped A (299)
    push y          ; 3. Swapped Y (6)
    push x          ; 2. Swapped X (7)
    push OFFSET STR_FORMAT ; 1. Format string address
    push OFFSET STR_BUFFER ; 0. Output buffer address
    
    call wsprintfA  ; Execute formatting
    add esp, 24     ; Clean up 6 pushed arguments (6 * 4 bytes = 24)
    
    ; Call MessageBoxA@16 to display the result:
    ; MessageBoxA(NULL, STR_BUFFER, STR_TITLE, MB_OK)
    
    ; PUSH arguments for MessageBoxA@16 (STDCALL)
    push MB_OK      ; 4. uType (0)
    push OFFSET STR_TITLE ; 3. lpCaption (Title string address)
    push OFFSET STR_BUFFER ; 2. lpText (Message string address)
    push NULL       ; 1. hWnd (Owner window handle, NULL)
    
    call MessageBoxA@16 ; Execute message box
    
    ; End the program
    ret
END START