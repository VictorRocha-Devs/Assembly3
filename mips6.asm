.data
    msg1:    .asciiz "Digite o primeiro numero: "
    msg2:    .asciiz "Digite o segundo numero: "
    msg_eq:  .asciiz "Os numeros sao iguais."
    espaco:  .asciiz " "

.text
.globl main

main:
    # Ler primeiro número ($t0)
    li $v0, 4
    la $a0, msg1
    syscall
    li $v0, 5
    syscall
    move $t0, $v0

    # Ler segundo número ($t1)
    li $v0, 4
    la $a0, msg2
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    # Lógica de Comparação
    beq $t0, $t1, iguais
    bgt $t0, $t1, t0_maior

t1_maior:
    # Mostra $t1 (maior) depois $t0 (menor)
    move $a0, $t1
    jal imprimir_int
    move $a0, $t0
    jal imprimir_int
    j fim

t0_maior:
    # Mostra $t0 (maior) depois $t1 (menor)
    move $a0, $t0
    jal imprimir_int
    move $a0, $t1
    jal imprimir_int
    j fim

iguais:
    li $v0, 4
    la $a0, msg_eq
    syscall
    j fim

# Helper para imprimir o inteiro seguido de um espaço
imprimir_int:
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, espaco
    syscall
    jr $ra

fim:
    li $v0, 10
    syscall