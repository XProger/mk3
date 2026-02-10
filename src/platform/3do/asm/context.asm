    AREA |C$$code|, CODE, READONLY
|x$codeseg|

CONTEXT_wakeup   EQU  0
CONTEXT_sp       EQU  4
CONTEXT_regs     EQU  8      ; r4–r11 (8 regs)

    IMPORT  main_context
    IMPORT  InMainProc

; ------------------------------------------------------------
; void context_init_main(CONTEXT *ctx)
; ------------------------------------------------------------
; r0 = ctx
; ------------------------------------------------------------
    EXPORT  context_init_main
context_init_main
    str     sp, [r0, #CONTEXT_sp]
    add     r1, r0, #CONTEXT_regs
    stmia   r1, {r4-r11}
    mov     pc, lr

; ------------------------------------------------------------
; int context_switch(CONTEXT *to, CONTEXT *from)
; ------------------------------------------------------------
; r0 = to
; r1 = from
; ------------------------------------------------------------
    EXPORT  context_switch
context_switch
    ; ---- save current context ----
    str     lr, [r1, #CONTEXT_wakeup]
    str     sp, [r1, #CONTEXT_sp]
    add     r2, r1, #CONTEXT_regs
    stmia   r2, {r4-r11}
    ; ---- restore new context ----
    ldr     sp, [r0, #CONTEXT_sp]
    add     r2, r0, #CONTEXT_regs
    ldmia   r2, {r4-r11}
    ldr     lr, [r0, #CONTEXT_wakeup]
    mov     pc, lr

; ------------------------------------------------------------
; void context_kill_switch(CONTEXT *to)
; ------------------------------------------------------------
; r0 = to
; ------------------------------------------------------------
    EXPORT  context_kill_switch
context_kill_switch
    ldr     sp, [r0, #CONTEXT_sp]
    add     r1, r0, #CONTEXT_regs
    ldmia   r1, {r4-r11}
    ldr     lr, [r0, #CONTEXT_wakeup]
    mov     pc, lr

; ------------------------------------------------------------
; void context_jump(CONTEXT *to)
; ------------------------------------------------------------
; r0 = to
; ------------------------------------------------------------
    EXPORT  context_jump
context_jump
    ldr     sp, [r0, #CONTEXT_sp]
    add     r1, r0, #CONTEXT_regs
    ldmia   r1, {r4-r11}
    ldr     lr, [r0, #CONTEXT_wakeup]
    mov     pc, lr

; ------------------------------------------------------------
; void CallOnBigStack(func, a1, a2, a3, a4)
; ------------------------------------------------------------
; r0 = func
; r1-r4 = args
; ------------------------------------------------------------
    EXPORT  CallOnBigStack
CallOnBigStack
    stmfd   sp!, {r4, lr}
    mov     r4, sp

    ldr     r12, =InMainProc
    ldr     r12, [r12]
    cmp     r12, #0
    bne     main_stack
    ; switch to the main stack
    ldr     r12, =main_context
    ldr     sp, [r12, #CONTEXT_sp]
main_stack
    ; r0 = func
    ; r1 = arg0 (name)
    ; r2 = arg1 (sync)
    ; r3 = arg2 (buf)
    mov     r12, r0         ; func
    mov     r0, r1          ; name
    mov     r1, r2          ; sync
    mov     r2, r3          ; buf

    mov     lr, pc
    mov     pc, r12         ; call function

    mov     sp, r4
    ldmfd   sp!, {r4, pc}

    END
