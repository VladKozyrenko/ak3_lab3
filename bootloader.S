.syntax unified
.cpu cortex-m4
//.fpu softvfp
.thumb

.global bootload
.type bootload, %function

.section .rodata
.align 2
image:
    .incbin "kernel.bin"
end_of_image:

boot_msg: .asciz "bootloader started"
boot_done_msg: .asciz "bootloader end"

.section .text
bootload:
    ldr r0, =boot_msg
    bl dbgput_line

    ldr r1, =image
    ldr r2, =_ram_start
    ldr r7, =end_of_image

copy_loop:
    cmp r1, r7
    bhs copy_done

    // Варіант 0: LDR/STR, інкремент, числовий зсув 4 байти
    ldr r3, [r1], #4
    str r3, [r2], #4

    b copy_loop

copy_done:
    ldr r0, =boot_done_msg
    bl dbgput_line

    ldr lr, =bootload_end

    ldr r2, =_ram_start
    add r2, r2, #4
    ldr r0, [r2]
    bx r0

bootload_end:
    b bootload_end

.size bootload, .-bootload
