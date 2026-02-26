.data
msg_par:    .asciiz "El número es PAR\n"
msg_impar:  .asciiz "El número es IMPAR\n"
msg_ingrese: .asciiz "Ingrese un número entero positivo: "

.text
.globl main

main:
    # Solicitar número al usuario
    li $v0, 4
    la $a0, msg_ingrese
    syscall
    
    # Leer número entero
    li $v0, 5
    syscall
    move $a0, $v0        # $a0 = número a evaluar
    
    # Llamar a la función recursiva
    jal paridad
    
    # Verificar resultado
    beq $v0, 1, es_par
    beq $v0, 0, es_impar
    
es_par:
    li $v0, 4
    la $a0, msg_par
    syscall
    j fin_programa

es_impar:
    li $v0, 4
    la $a0, msg_impar
    syscall

fin_programa:
    li $v0, 10
    syscall

# Función paridad recursiva
# Entrada: $a0 = número positivo n
# Salida: $v0 = 1 si es par, 0 si es impar
paridad:
    # Guardar dirección de retorno en pila
    addi $sp, $sp, -8
    sw $ra, 4($sp)
    sw $a0, 0($sp)
    
    # Caso base: n == 0 (par)
    beq $a0, 0, es_par_base
    
    # Caso base: n == 1 (impar)
    li $t0, 1
    beq $a0, $t0, es_impar_base
    
    # Caso recursivo: paridad(n-2)
    addi $a0, $a0, -2    # n = n - 2
    jal paridad           # llamada recursiva
    
    # Restaurar valores de pila
    lw $a0, 0($sp)
    lw $ra, 4($sp)
    addi $sp, $sp, 8
    
    jr $ra                # retornar resultado

es_par_base:
    li $v0, 1             # retornar 1 (par)
    j fin_paridad

es_impar_base:
    li $v0, 0             # retornar 0 (impar)
    
fin_paridad:
    lw $ra, 4($sp)        # restaurar ra
    lw $a0, 0($sp)        # restaurar a0
    addi $sp, $sp, 8      # liberar pila
    jr $ra                # retornar