li $v0, 5        # Salário atual
syscall
move $t0, $v0

li $t1, 25
mul $t2, $t0, $t1 # Salário * 25
div $t2, $t2, 100 # (Salário * 25) / 100

add $t3, $t0, $t2 # Salário Novo = Atual + Aumento

move $a0, $t3
li $v0, 1
syscall