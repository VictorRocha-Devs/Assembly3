li $v0, 5        # Mês nasc
syscall
move $t0, $v0
li $v0, 5        # Ano nasc
syscall
move $t1, $v0

li $v0, 5        # Mês atual
syscall
move $t2, $v0
li $v0, 5        # Ano atual
syscall
move $t3, $v0

sub $t4, $t3, $t1 # Diferença de anos
mul $t4, $t4, 12  # Converte anos em meses
sub $t5, $t2, $t0 # Diferença de meses
add $t6, $t4, $t5 # Total de meses

move $a0, $t6
li $v0, 1
syscall