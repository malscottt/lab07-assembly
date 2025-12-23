# int s1 = (t0 + t2) - (t1 + t3)
# where t0 = 5, t1 = 10, t2 = 25 and t3 = -50.

.data

.text

.global main
main:
	li $t0, 5 # t0 = 5
	li $t1, 10 # t1 = 10
	li $t2, 25 # t2 = 25
	li $t3, -50 # t3 = -50

# t0 + t2
add $s0, $t0, $t2 # s0 = t0 + t2 = 5 + 25

# t1 + t3
add $t4, $t1, $t3 # t4 = t1 + t3 = 10 + (-50)

# s1 = (t0 + t2) - (t1 + t3)
sub $s1, $s0, $t4 # s1 = s0 - t4

add $a0, $zero, $s1 # a0 = 0 + 70
li $v0, 1
syscall

# exit program
li $v0, 10
syscall


