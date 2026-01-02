.data
    .balign 4
in_fmt: .asciz "%d"
out_fmt: .asciz "%d\n"
cop_msg: .asciz "coprime solutions\n"
no_cop_msg: .asciz "no coprime solutions\n"

    .bss
    .balign 4
num_sys: .skip 4
coef: .skip 36
cnst: .skip 12
x_val: .skip 4
y_val: .skip 4
z_val: .skip 4
tmp_mat: .skip 36

    .text
    .global main
    .extern printf
    .extern scanf

main:
    push {r4-r11, lr}
    
    ldr r0, =in_fmt
    ldr r1, =num_sys
    bl scanf
    
    ldr r4, =num_sys
    ldr r4, [r4]
    
sys_loop:
    cmp r4, #0
    ble prog_end
    
    bl read_eqn
    bl solve_eqn
    bl print_vals
    bl count_prime
    bl check_cop
    
    sub r4, r4, #1
    b sys_loop

prog_end:
    mov r0, #0
    pop {r4-r11, pc}

read_eqn:
    push {r4-r7, lr}
    
    ldr r5, =coef
    ldr r6, =cnst
    mov r4, #0
    
rd_loop:
    cmp r4, #12
    bge rd_done
    
    mov r7, r4
    add r7, r7, #1
    
    cmp r7, #4
    beq rd_c1
    cmp r7, #8
    beq rd_c2
    cmp r7, #12
    beq rd_c3
    
    ldr r0, =in_fmt
    mov r1, r5
    bl scanf
    add r5, r5, #4
    add r4, r4, #1
    b rd_loop
    
rd_c1:
    ldr r0, =in_fmt
    mov r1, r6
    bl scanf
    add r4, r4, #1
    b rd_loop
    
rd_c2:
    ldr r0, =in_fmt
    add r1, r6, #4
    bl scanf
    add r4, r4, #1
    b rd_loop
    
rd_c3:
    ldr r0, =in_fmt
    add r1, r6, #8
    bl scanf
    add r4, r4, #1
    b rd_loop
    
rd_done:
    pop {r4-r7, pc}

calc_det:
    push {r4-r11, lr}
    mov r11, r0
    
    ldr r1, [r11]
    ldr r2, [r11, #4]
    ldr r3, [r11, #8]
    ldr r4, [r11, #12]
    ldr r5, [r11, #16]
    ldr r6, [r11, #20]
    ldr r7, [r11, #24]
    ldr r8, [r11, #28]
    ldr r9, [r11, #32]
    
    mul r10, r5, r9
    mul r0, r6, r8
    sub r10, r10, r0
    mul r10, r1, r10
    
    mul r0, r4, r9
    mul r11, r6, r7
    sub r0, r0, r11
    mul r0, r2, r0
    sub r10, r10, r0
    
    mul r0, r4, r8
    mul r11, r5, r7
    sub r0, r0, r11
    mul r0, r3, r0
    add r10, r10, r0
    
    mov r0, r10
    pop {r4-r11, pc}

signed_div:
    push {r2-r4, lr}
    mov r2, r0
    mov r3, r1
    
    mov r4, #0
    
    cmp r2, #0
    bge div_chk
    rsb r2, r2, #0
    mov r4, #1
    
div_chk:
    cmp r3, #0
    bge div_uns
    rsb r3, r3, #0
    eor r4, r4, #1
    
div_uns:
    cmp r3, #0
    beq div_err
    
    mov r0, #0
    
div_lp:
    cmp r2, r3
    blt div_done
    sub r2, r2, r3
    add r0, r0, #1
    b div_lp
    
div_done:
    cmp r4, #0
    beq div_end
    rsb r0, r0, #0
    
div_end:
    pop {r2-r4, pc}
    
div_err:
    mov r0, #0
    pop {r2-r4, pc}

solve_eqn:
    push {r4-r11, lr}
    
    ldr r0, =coef
    bl calc_det
    mov r4, r0
    
    cmp r4, #0
    beq solve_err
    
    ldr r5, =coef
    ldr r6, =tmp_mat
    ldr r7, =cnst
    
    mov r8, #0
cpy_x:
    cmp r8, #9
    bge cpy_x_done
    ldr r0, [r5, r8, lsl #2]
    str r0, [r6, r8, lsl #2]
    add r8, r8, #1
    b cpy_x
    
cpy_x_done:
    ldr r0, [r7]
    str r0, [r6]
    ldr r0, [r7, #4]
    str r0, [r6, #12]
    ldr r0, [r7, #8]
    str r0, [r6, #24]
    
    mov r0, r6
    bl calc_det
    mov r8, r0
    
    ldr r5, =coef
    ldr r6, =tmp_mat
    
    mov r9, #0
cpy_y:
    cmp r9, #9
    bge cpy_y_done
    ldr r0, [r5, r9, lsl #2]
    str r0, [r6, r9, lsl #2]
    add r9, r9, #1
    b cpy_y
    
cpy_y_done:
    ldr r0, [r7]
    str r0, [r6, #4]
    ldr r0, [r7, #4]
    str r0, [r6, #16]
    ldr r0, [r7, #8]
    str r0, [r6, #28]
    
    mov r0, r6
    bl calc_det
    mov r9, r0
    
    ldr r5, =coef
    ldr r6, =tmp_mat
    
    mov r10, #0
cpy_z:
    cmp r10, #9
    bge cpy_z_done
    ldr r0, [r5, r10, lsl #2]
    str r0, [r6, r10, lsl #2]
    add r10, r10, #1
    b cpy_z
    
cpy_z_done:
    ldr r0, [r7]
    str r0, [r6, #8]
    ldr r0, [r7, #4]
    str r0, [r6, #20]
    ldr r0, [r7, #8]
    str r0, [r6, #32]
    
    mov r0, r6
    bl calc_det
    mov r10, r0
    
    mov r0, r8
    mov r1, r4
    bl signed_div
    ldr r1, =x_val
    str r0, [r1]
    
    mov r0, r9
    mov r1, r4
    bl signed_div
    ldr r1, =y_val
    str r0, [r1]
    
    mov r0, r10
    mov r1, r4
    bl signed_div
    ldr r1, =z_val
    str r0, [r1]
    
solve_err:
    pop {r4-r11, pc}

print_vals:
    push {r4, lr}
    
    ldr r0, =out_fmt
    ldr r4, =x_val
    ldr r1, [r4]
    bl printf
    
    ldr r0, =out_fmt
    ldr r4, =y_val
    ldr r1, [r4]
    bl printf
    
    ldr r0, =out_fmt
    ldr r4, =z_val
    ldr r1, [r4]
    bl printf
    
    pop {r4, pc}

is_prime:
    push {r4-r7, lr}
    mov r4, r0
    
    cmp r4, #0
    blt not_prime
    
    cmp r4, #2
    blt not_prime
    cmp r4, #2
    beq yes_prime
    
    and r5, r4, #1
    cmp r5, #0
    beq not_prime
    
    mov r5, #3
    
prime_lp:
    mul r6, r5, r5
    cmp r6, r4
    bgt yes_prime
    
    mov r0, r4
    mov r1, r5
    bl signed_div
    mul r7, r0, r5
    cmp r7, r4
    beq not_prime
    
    add r5, r5, #2
    b prime_lp
    
yes_prime:
    mov r0, #1
    pop {r4-r7, pc}
    
not_prime:
    mov r0, #0
    pop {r4-r7, pc}

count_prime:
    push {r4-r6, lr}
    
    mov r6, #0
    
    ldr r4, =x_val
    ldr r0, [r4]
    bl is_prime
    add r6, r6, r0
    
    ldr r4, =y_val
    ldr r0, [r4]
    bl is_prime
    add r6, r6, r0
    
    ldr r4, =z_val
    ldr r0, [r4]
    bl is_prime
    add r6, r6, r0
    
    ldr r0, =out_fmt
    mov r1, r6
    bl printf
    
    pop {r4-r6, pc}

abs_val:
    cmp r0, #0
    bge abs_done
    rsb r0, r0, #0
abs_done:
    bx lr

gcd:
    push {r4-r6, lr}
    
    bl abs_val
    mov r4, r0
    mov r0, r1
    bl abs_val
    mov r1, r0
    mov r0, r4
    
gcd_loop:
    cmp r1, #0
    beq gcd_done
    
    mov r4, r0
    mov r5, r1
    bl signed_div
    mul r6, r0, r5
    sub r0, r4, r6
    
    mov r4, r1
    mov r1, r0
    mov r0, r4
    b gcd_loop
    
gcd_done:
    pop {r4-r6, pc}
    
check_cop:
    push {r4-r8, lr}
    
    ldr r4, =x_val
    ldr r0, [r4]
    ldr r4, =y_val
    ldr r1, [r4]
    bl gcd
    mov r5, r0
    
    cmp r5, #1
    bne not_cop
    
    ldr r4, =x_val
    ldr r0, [r4]
    ldr r4, =z_val
    ldr r1, [r4]
    bl gcd
    mov r6, r0
    
    cmp r6, #1
    bne not_cop
    
    ldr r4, =y_val
    ldr r0, [r4]
    ldr r4, =z_val
    ldr r1, [r4]
    bl gcd
    mov r7, r0
    
    cmp r7, #1
    bne not_cop
    
    ldr r0, =cop_msg
    bl printf
    b cop_done
    
not_cop:
    ldr r0, =no_cop_msg
    bl printf
    
cop_done:
    pop {r4-r8, pc}