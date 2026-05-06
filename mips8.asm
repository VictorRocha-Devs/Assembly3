.data
    msg_compra:  .asciiz "Valor da compra (1000-9999): "
    msg_parcela: .asciiz "Valor da parcela (100-500): "
    msg_result:  .asciiz "Total de parcelas: "

.text
.globl main

main:
# --- Validação do Valor da Compra ---
valida_compra:
    li $v0, 4
    la $a0, msg_compra
    syscall

    li $v0, 5
    syscall
    move $t0, $v0  # $t0 = Valor Total

    # Verifica se 1000 <= $t0 <= 9999
    blt $t0, 1000, valida_compra
    bgt $t0, 9999, valida_compra

# --- Validação do Valor da Parcela ---
valida_parcela:
    li $v0, 4
    la $a0, msg_parcela
    syscall

    li $v0, 5
    syscall
    move $t1, $v0  # $t1 = Valor da Parcela Fixa

    # Verifica se 100 <= $t1 <= 500
    blt $t1, 100, valida_parcela
    bgt $t1, 500, valida_parcela

# --- Cálculos ---
    div $t2, $t0, $t1  # $t2 = Quociente (Quantidade de parcelas inteiras)
    rem $t3, $t0, $t1  # $t3 = Resto

    # Se o resto ($t3) for zero, o número de parcelas é exatamente $t2.
    # Se o resto for maior que zero, precisamos de mais uma parcela para quitar a sobra.
    beq $t3, $zero, exibir_resultado
    addi $t2, $t2, 1   # Incrementa 1 na quantidade de parcelas

exibir_resultado:
    # Imprime a mensagem de resultado
    li $v0, 4
    la $a0, msg_result
    syscall

    # Imprime o valor final de $t2
    move $a0, $t2
    li $v0, 1
    syscall

# --- Finalizar Programa ---
    li $v0, 10
    syscall