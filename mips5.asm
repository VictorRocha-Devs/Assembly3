.data
    pergunta_a:  .asciiz "Digite o valor de A: "
    pergunta_b:  .asciiz "Digite o valor de B: "
    pergunta_c:  .asciiz "Digite o valor de C: "
    msg_duas:    .asciiz "A equacao possui DUAS RAIZES REAIS.\n"
    msg_uma:     .asciiz "A equacao possui UMA RAIZ REAL.\n"
    msg_nenhuma: .asciiz "A equacao NAO POSSUI RAIZES REAIS.\n"

.text
.globl main

main:
    # --- Leitura dos Coeficientes ---
    
    # Ler A -> $t0
    li $v0, 4
    la $a0, pergunta_a
    syscall
    li $v0, 5
    syscall
    move $t0, $v0

    # Ler B -> $t1
    li $v0, 4
    la $a0, pergunta_b
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    # Ler C -> $t2
    li $v0, 4
    la $a0, pergunta_c
    syscall
    li $v0, 5
    syscall
    move $t2, $v0

    # --- Cálculo do Delta ---
    # Delta = B^2 - 4AC
    
    mul $t3, $t1, $t1   # t3 = B^2
    mul $t4, $t0, $t2   # t4 = A * C
    mul $t4, $t4, 4     # t4 = 4 * A * C
    sub $t5, $t3, $t4   # t5 = Delta (B^2 - 4AC)

    # --- Verificação das Condições ---

    beq $t5, $zero, uma_raiz  # Se Delta == 0
    bltz $t5, sem_raiz        # Se Delta < 0

    # Delta > 0 (Caso padrão se não desviou antes)
    la $a0, msg_duas
    j imprimir

uma_raiz:
    la $a0, msg_uma
    j imprimir

sem_raiz:
    la $a0, msg_nenhuma

imprimir:
    li $v0, 4
    syscall

    # Finalizar o programa 
    li $v0, 10
    syscall