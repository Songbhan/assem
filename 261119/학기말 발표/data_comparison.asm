INCLUDE Irvine32.inc

.data
    str1 BYTE 81 DUP(0)
    str2 BYTE 81 DUP(0)
    len1 DWORD ?
    diffCount DWORD 0

    msg1 BYTE "Original: ",0
    msg2 BYTE "Received: ",0
    msg3 BYTE "Different characters: ",0
    msg4 BYTE "Different length!",0

.code
main PROC

    mov edx, OFFSET msg1
    call WriteString
    mov edx, OFFSET str1
    mov ecx, 80
    call ReadString
    mov len1, eax

    mov edx, OFFSET msg2
    call WriteString
    mov edx, OFFSET str2
    mov ecx, 80
    call ReadString

    cmp eax, len1
    jne LengthError

    mov ecx, len1
    mov esi, 0
    cmp ecx, 0
    je Result

L1:
    mov al, str1[esi]
    cmp al, str2[esi]
    je Same
    inc diffCount

Same:
    inc esi
    loop L1

Result:
    mov edx, OFFSET msg3
    call WriteString
    mov eax, diffCount
    call WriteDec
    jmp Finish

LengthError:
    mov edx, OFFSET msg4
    call WriteString

Finish:
    call Crlf
    call WaitMsg
    exit

main ENDP
END main