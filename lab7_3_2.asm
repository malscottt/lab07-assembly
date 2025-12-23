.text
.globl main
main: 
 
    addi $s1, $zero, 7  # s1 = 7 (x)
    addi $s2, $zero, 9  # s2 = 9 (y)
    
    sll $t0, $s1, 3     # t0 = x * 8 (Shift left 3)
    sll $t1, $s1, 1     # t1 = x * 2 (Shift left 1)
    add $t2, $t0, $t1   # t2 = (x*8) + (x*2) = 10x
                        # t2 = 56 + 14 = 70
    

    sll $t3, $s2, 3     # t3 = y * 8 (Shift left 3)
    sub $t3, $t3, $s2   # t3 = (y*8) - y = 7y
                        # t3 = 72 - 9 = 63
    

    add $s0, $t2, $t3   # s0 = 70 + 63 = 133
    

    li $v0, 1
    move $a0, $s0
    syscall


    li $v0, 10
    syscall
    
    