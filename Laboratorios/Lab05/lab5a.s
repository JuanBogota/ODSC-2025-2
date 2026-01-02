.data
    format_in: .asciz "%d"
    format_out: .asciz "%d\n"

.text
.global main
.extern printf
.extern scanf

main:
    push {fp, lr}
    add fp, sp, #4
    sub sp, sp, #16          @ Espacio para a, b, c, X
    
    @ Leer a
    ldr r0, =format_in
    sub r1, fp, #8
    bl scanf
    
    @ Leer b
    ldr r0, =format_in
    sub r1, fp, #12
    bl scanf
    
    @ Leer c
    ldr r0, =format_in
    sub r1, fp, #16
    bl scanf
    
    @ Leer X
    ldr r0, =format_in
    sub r1, fp, #20
    bl scanf
    
    @ Cargar valores
    ldr r1, [fp, #-8]        @ r1 = a
    ldr r2, [fp, #-12]       @ r2 = b
    ldr r3, [fp, #-16]       @ r3 = c
    ldr r4, [fp, #-20]       @ r4 = X
    
    @ Calcular X^2
    mul r5, r4, r4           @ r5 = X * X
    
    @ Calcular a * X^2
    mul r5, r1, r5           @ r5 = a * X^2
    
    @ Calcular b * X
    mul r6, r2, r4           @ r6 = b * X
    
    @ Sumar: a*X^2 + b*X + c
    add r5, r5, r6           @ r5 = a*X^2 + b*X
    add r5, r5, r3           @ r5 = a*X^2 + b*X + c
    
    @ Imprimir resultado
    ldr r0, =format_out
    mov r1, r5
    bl printf
    
    @ Retornar
    mov r0, #0
    sub sp, fp, #4
    pop {fp, pc}