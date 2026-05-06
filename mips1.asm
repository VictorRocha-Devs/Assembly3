li $v0, 5        # Lê o valor em dólar
syscall
move $t0, $v0

li $t1, 5        # Cotação
mul $t2, $t0, $t1 # Real = Dólar * 5

move $a0, $t2    # Imprime resultado
li $v0, 1
syscall