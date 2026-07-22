section .data
    value   dd 25          ; value to demonstrate XOR
    number  dd 8           ; even number for TEST example
    result  dd 0

section .text
    global _start

_start:

    ; XOR example
mov eax, [value]
xor eax, eax           ; EAX becomes 0
mov [value], eax       ; Store 0 back into value
mov [result], eax      ; Optional: also store 0 in result

    ; TEST example
    mov ebx, [number]
    test ebx, 1            ; Check if number is odd or even
    jz even

odd:
    mov dword [result], 1
    jmp done

even:
    mov dword [result], 2

done:
    mov eax, 1             ; Exit
    xor ebx, ebx
    int 0x80
