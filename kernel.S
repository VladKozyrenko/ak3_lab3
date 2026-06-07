.syntax unified
.cpu cortex-m4
//.fpu softvfp
.thumb

.global vtable_kernel
.global __kernel_reset__

.type vtable_kernel, %object
.type __kernel_reset__, %function

.section .interrupt_vector
vtable_kernel:
    .word __stack_start
    .word __kernel_reset__ + 1
    .size vtable_kernel, .-vtable_kernel

.section .rodata
kernel_msg: .asciz "kernel started!"
result_msg: .asciz "Value in register #0: "

.section .text
__kernel_reset__:
    ldr r0, =kernel_msg
    bl dbgput_line

    // Варіант 2 з ЛР2
    // ((a & b) >> 1) + c!
    // a = 7, b = 2, c = 3

    mov r0, #7
    mov r1, #2
    mov r2, #3

    // (a & b)
    and r3, r0, r1

    // ((a & b) >> 1)
    lsr r3, r3, #1

    // c!
    mov r5, #1
    mov r4, r2

    cmp r4, #1
    ble fact_done

fact_loop:
    mul r5, r5, r4
    subs r4, r4, #1
    bgt fact_loop

fact_done:
    add r0, r3, r5

    mov r6, r0

    ldr r0, =result_msg
    bl dbgput

    mov r0, r6
    bl dbgput_num

kernel_end:
    b kernel_end

.size __kernel_reset__, .-__kernel_reset__
