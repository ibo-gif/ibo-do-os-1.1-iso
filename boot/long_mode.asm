[BITS 16]

; Long mode setup

; GDT
gdt:
    dq 0                    ; null
    dq 0x00CF9A000000FFFF   ; code
    dq 0x00CF92000000FFFF   ; data

gdt_ptr:
    dw 23
    dq gdt

; Enable A20
in al, 0x92
or al, 2
out 0x92, al

; Enter protected mode
cli
lgdt [gdt_ptr]
mov eax, cr0
or eax, 1
mov cr0, eax

jmp 0x08:protected_mode

[BITS 32]
protected_mode:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax

    ; Set up paging for long mode
    ; Identity map first 2MB
    mov edi, 0x1000
    mov cr3, edi
    xor eax, eax
    mov ecx, 4096
    rep stosd
    mov edi, cr3

    ; PML4
    mov dword [edi], 0x2003
    add edi, 0x1000
    ; PDP
    mov dword [edi], 0x3003
    add edi, 0x1000
    ; PD
    mov dword [edi], 0x83
    add edi, 8
    mov dword [edi], 0x200083
    add edi, 8
    mov dword [edi], 0x400083

    ; Enable PAE
    mov eax, cr4
    or eax, 1 << 5
    mov cr4, eax

    ; Set LME
    mov ecx, 0xC0000080
    rdmsr
    or eax, 1 << 8
    wrmsr

    ; Enable paging
    mov eax, cr0
    or eax, 1 << 31
    mov cr0, eax

    jmp 0x08:long_mode

[BITS 64]
long_mode:
    ; Jump to kernel
    jmp 0x100000