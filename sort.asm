struc node
    .val:    resb 4
    .next:   resb 4
endstruc

section .text
global sort

;; struct node* sort(int n, struct node* node);

sort:
    ; create stack frame
    enter 0, 0

    ; 1:n
    mov ecx, [ebp + 8]
    ; pointer la array de noduri
    mov esi, [ebp + 12]

    ; head = NULL
    xor eax, eax
    ; ultimul nod adaugat 
    mov edi, 0x80000000
    mov ebx, ecx

.main_loop:
    ; verifica daca nu mai sunt noduri de procesat
    cmp ebx, 0
    jz .done


    ; salveaza registrele pe stack
    push eax
    push ebx
    push edi
    push ecx
    push esi

    ; cauta minimul mai mare decat last_added
    ; valoare maxima 
    mov eax, 0x7FFFFFFF
    ; nici un nod minim gasit inca
    xor ebx, ebx
    mov edx, esi
    ; nr de noduri pentru contor bucla
    mov ecx, [ebp + 8]

.search_loop:
    ; valuarea curenta
    mov edi, [edx + node.val]

    ; compara cu last_added de pe stack la offset 8
    cmp edi, [esp + 8]
    jle .next_node

    ; compara cu min_curent
    cmp edi, eax
    jge .next_node

    ; s-a gasit minimul - update min_val
    mov eax, edi
    ; update min_node_ptr
    mov ebx, edx

.next_node:
    ; next node - fiecare nod are 8 bytes
    add edx, 8
    dec ecx
    jnz .search_loop

    ; restaureaza registrele de pe stack
    pop esi
    pop ecx
    pop edi
    pop edx
    pop eax

    ; verifica daca s-a gasit un nod minim valid
    cmp ebx, 0
    jz .done

    ; modific last_added cu valoarea nodului gasit
    mov edi, [ebx + node.val]

    ; sterge next pointer-ul nodului (seteaza la NULL)
    mov dword [ebx + node.next], 0

    ; adauga nod la lista sortata
    ; verifica daca lista e goala (head e NULL)
    cmp eax, 0
    jz .set_head

    ; gaseste ultimul nod si il adauga
    push eax
    push ebx
    mov ebx, eax

.find_tail:
    ; verifica daca next pointer-ul nodului curent e NULL
    cmp dword [ebx + node.next], 0
    je .add_node
    mov ebx, [ebx + node.next]
    jmp .find_tail

.add_node:
    ; new node de pe stack
    pop edx
    mov [ebx + node.next], edx
    ; headul de pe stack
    pop eax
    jmp .continue

.set_head:
    mov eax, ebx

.continue:
    ; nr de noduri ramase
    dec edx
    mov ebx, edx
    jmp .main_loop




.done:
    leave
    ret
