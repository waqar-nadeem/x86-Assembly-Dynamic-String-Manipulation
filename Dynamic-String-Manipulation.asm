INCLUDE Irvine32.inc

.data
titleMsg BYTE "=== Dynamic String Manipulation (Substring, Reverse, Palindrome) ===",0
inputPrompt BYTE "Enter a string: ",0
subPrompt BYTE "Enter start index (0-based): ",0
lenPrompt BYTE "Enter substring length: ",0
substringMsg BYTE "Substring: ",0
reverseMsg BYTE "Reversed: ",0
palMsg BYTE "The string is a palindrome.",0
notPalMsg BYTE "The string is NOT a palindrome.",0

buffer BYTE 256 DUP(0)
substring BYTE 256 DUP(0)
reversed BYTE 256 DUP(0)

.code
main PROC
    call Clrscr
    mov edx,OFFSET titleMsg
    call WriteString
    call Crlf
    call Crlf

    mov edx,OFFSET inputPrompt
    call WriteString
    mov edx,OFFSET buffer
    mov ecx,SIZEOF buffer
    call ReadString

    mov edx,OFFSET subPrompt
    call WriteString
    call ReadInt
    mov esi,eax

    mov edx,OFFSET lenPrompt
    call WriteString
    call ReadInt
    mov edi,eax

    mov ecx,edi
    lea ebx,substring
    lea edx,buffer
    add edx,esi
copyLoop:
    mov al,[edx]
    mov [ebx],al
    inc ebx
    inc edx
    loop copyLoop
    mov BYTE PTR [ebx],0

    mov edx,OFFSET substringMsg
    call WriteString
    mov edx,OFFSET substring
    call WriteString
    call Crlf

    lea esi,buffer
    lea edi,reversed
    mov ecx,eax
    mov ecx,eax
    mov ecx,0
lenLoop:
    mov al,[esi+ecx]
    cmp al,0
    je lenFound
    inc ecx
    jmp lenLoop
lenFound:
    dec ecx
revLoop:
    mov al,[esi+ecx]
    mov [edi],al
    inc edi
    dec ecx
    cmp ecx,-1
    jne revLoop
    mov BYTE PTR [edi],0

    mov edx,OFFSET reverseMsg
    call WriteString
    mov edx,OFFSET reversed
    call WriteString
    call Crlf

    lea esi,buffer
    lea edi,reversed
checkPal:
    mov al,[esi]
    mov bl,[edi]
    cmp al,0
    je palEnd
    cmp al,bl
    jne notPal
    inc esi
    inc edi
    jmp checkPal
palEnd:
    mov edx,OFFSET palMsg
    call WriteString
    jmp done
notPal:
    mov edx,OFFSET notPalMsg
    call WriteString
done:
    call Crlf
    exit
main ENDP

END main
