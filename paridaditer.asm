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
    move $t0, $v0        # $t0 = número a evaluar
    
    # Llamar a la función iterativa
    move $a0, $t0
    jal paridad_iterativa
    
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

# Función paridad iterativa
# Entrada: $a0 = número positivo n
# Salida: $v0 = 1 si es par, 0 si es impar
paridad_iterativa:
    move $t0, $a0        # $t0 = n
    
    # Casos base directos
    beq $t0, 0, retornar_par
    li $t1, 1
    beq $t0, $t1, retornar_impar
    
    # Bucle iterativo: restar 2 hasta llegar a 0 o 1
bucle_paridad:
    addi $t0, $t0, -2    # n = n - 2
    
    # Verificar si llegamos a caso base
    beq $t0, 0, retornar_par
    li $t1, 1
    beq $t0, $t1, retornar_impar
    
    j bucle_paridad       # continuar restando

retornar_par:
    li $v0, 1
    j fin_iterativa

retornar_impar:
    li $v0, 0
    
fin_iterativa:
    jr $ra