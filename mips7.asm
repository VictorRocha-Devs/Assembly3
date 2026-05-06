.data
    msg_input:   .asciiz "Digite um numero entre 100 e 999: "
    txt_centena: .asciiz "CENTENA = "
    txt_dezena:  .asciiz "\nDEZENA = "
    txt_unidade: .asciiz "\nUNIDADE = "

.text
.globl main

main:
leitura:
    # Solicitar entrada
    li $v0, 4
    la $a0, msg_input
    syscall

    # Ler o número
    li $v0, 5
    syscall
    move $t0, $v0

    # Validação (Repete a leitura se for inválido)
    blt $t0, 100, leitura
    bgt $t0, 999, leitura

    # Cálculos
    div $t1, $t0, 100  # $t1 = Centena
    rem $t2, $t0, 100  # $t2 = Resto (Dezena + Unidade)
    div $t3, $t2, 10   # $t3 = Dezena
    rem $t4, $t2, 10   # $t4 = Unidade

    # --- Impressão dos Resultados ---

    # Imprimir Centena
    li $v0, 4
    la $a0, txt_centena
    syscall
    li $v0, 1
    move $a0, $t1
    syscall

    # Imprimir Dezena
    li $v0, 4
    la $a0, txt_dezena
    syscall
    li $v0, 1
    move $a0, $t3
    syscall

    # Imprimir Unidade
    li $v0, 4
    la $a0, txt_unidade
    syscall
    li $v0, 1
    move $a0, $t4
    syscall

    # Finalizar
    li $v0, 10
    syscall