# eval389(a, n, t, inv) -> x^+({oo -> a/n}) for 389a1 (same math as Ms::eval_rs in kur4.rs).
# SysV: rdi=num(a) rsi=den(n) rdx=t[390] (i64) rcx=inv[389] (u64); returns rax = sum.
# Partial quotient c: 0,1,2 by compare/subtract (Gauss-Kuzmin: ~59% of steps), else f64 divsd
# (exact: num,den < 2^53) with +-1 correction; no integer div unless c >= 269513 (needed for c mod 389).
# x mod 389 for x < 269513: q = (x*172517) >> 26  (error 249x/2^26 < 1).
        .text
        .globl  eval389
        .type   eval389, @function
eval389:
        push    %rbx
        push    %r12
        push    %r13
        xor     %eax, %eax              # s
        xor     %r8d, %r8d              # r1 = q_{j-1} mod 389
        mov     $1, %r9d                # r2 = q_{j-2} mod 389
        mov     $1, %r10d               # neg flag (j=0 -> sign -1)
.Lloop:
        mov     %rdi, %r12              # r = num, c = 0; c in {0..3} branchless (P(c<=3) ~ 0.68)
        xor     %r11d, %r11d
        mov     %r12, %r13
        sub     %rsi, %r13
        lea     1(%r11), %rbx
        cmp     %rsi, %r12
        cmovae  %r13, %r12
        cmovae  %rbx, %r11
        mov     %r12, %r13
        sub     %rsi, %r13
        lea     1(%r11), %rbx
        cmp     %rsi, %r12
        cmovae  %r13, %r12
        cmovae  %rbx, %r11
        mov     %r12, %r13
        sub     %rsi, %r13
        lea     1(%r11), %rbx
        cmp     %rsi, %r12
        cmovae  %r13, %r12
        cmovae  %rbx, %r11
        cmp     %rsi, %r12
        jb      .Lstep                  # c <= 3, already < 389
        cvtsi2sdq %rdi, %xmm0           # c >= 4: f64 quotient (num,den < 2^53), +-1 fix
        cvtsi2sdq %rsi, %xmm1
        divsd   %xmm1, %xmm0
        cvttsd2siq %xmm0, %r11
        mov     %r11, %r13
        imul    %rsi, %r13
        mov     %rdi, %r12
        sub     %r13, %r12
        jns     1f
        dec     %r11
        add     %rsi, %r12
1:      cmp     %rsi, %r12
        jb      2f
        inc     %r11
        sub     %rsi, %r12
2:      cmp     $269513, %r11
        jae     .Lbigc
        mov     %r11, %r13              # c mod 389
        imul    $172517, %r13, %r13
        shr     $26, %r13
        imul    $389, %r13, %r13
        sub     %r13, %r11
        jmp     .Lstep
.Lbigc:                                 # rare (c >= 269513): c mod 389 by div
        mov     %rax, %rbx
        mov     %rdx, %r13
        mov     %r11, %rax
        xor     %edx, %edx
        mov     $389, %r11d
        div     %r11
        mov     %rdx, %r11
        mov     %r13, %rdx
        mov     %rbx, %rax
        jmp     .Lstep
.Lstep:
        imul    %r8, %r11               # rj = (c*r1 + r2) mod 389 ; < 389*389+389
        add     %r9, %r11
        mov     %r11, %r13
        imul    $172517, %r13, %r13
        shr     $26, %r13
        imul    $389, %r13, %r13
        sub     %r13, %r11              # r11 = rj
        mov     $389, %ebx              # d = neg ? (389 - r1) mod 389 : r1
        sub     %r8, %rbx
        test    %r8, %r8
        cmovz   %r8, %rbx
        test    %r10, %r10
        cmovz   %r8, %rbx
        test    %r11, %r11
        jz      .Lrj0
        imul    (%rcx,%r11,8), %rbx     # idx = d*inv[rj] mod 389
        mov     %rbx, %r13
        imul    $172517, %r13, %r13
        shr     $26, %r13
        imul    $389, %r13, %r13
        sub     %r13, %rbx
        add     (%rdx,%rbx,8), %rax
        jmp     .Lnext
.Lrj0:  add     3112(%rdx), %rax        # t[389]
.Lnext:
        mov     %r8, %r9
        mov     %r11, %r8
        xor     $1, %r10
        test    %r12, %r12
        jz      .Ldone
        mov     %rsi, %rdi
        mov     %r12, %rsi
        jmp     .Lloop
.Ldone:
        pop     %r13
        pop     %r12
        pop     %rbx
        ret
        .size   eval389, .-eval389
        .section .note.GNU-stack,"",@progbits
