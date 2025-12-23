.data

.text
.globl main
main: 
    # (127 + 59)
    addi $t0, $zero, 127    # t0 = 127
    addi $t1, $zero, 59     # t1 = 59
    add $t2, $t0, $t1       # t2 = 186
    
    # (700 - 659)
    addi $t3, $zero, 700    # t3 = 700 
    addi $t4, $zero, 659    # t4 = 659
    sub $t5, $t3, $t4       # t5 = 700 - 659 = 41
    
    # (127 + 59) * 4
    addi $t6, $zero, 4      # t6 = 4
    mult $t2, $t6           # 186 * 4
    mflo $t2                # t2 = 744
    
    # (700 - 659) * 16
    addi $t7, $zero, 16     # t7 = 16
    mult $t5, $t7           # 41 * 16
    mflo $t5                # t5 = 656
    
    # sum the two products
    add $s0, $t2, $t5       # s0 = 744 + 656 = 1400
    
    move $a0, $s0
    li $v0, 1
    syscall

    # exit program
    li $v0, 10
    syscall
    
    