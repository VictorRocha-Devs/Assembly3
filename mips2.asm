li $v0, 5        # Lê valor 1 ($t0)
syscall
move $t0, $v0

li $v0, 5        # Lê valor 2 ($t1)
syscall
move $t1, $v0

# Lógica de troca usando registrador auxiliar
move $t2, $t0    
move $t0, $t1    
move $t1, $t2    

# Impressão dos valores trocados
move $a0, $t0
li $v0, 1
syscall

move $a0, $t1
li $v0, 1
syscall