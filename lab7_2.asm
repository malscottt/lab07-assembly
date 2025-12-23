# 0x80A30116 = t0 (32 bits)
# 0xFF5E4A3C = t1 (32 bits)

.data

.text
.global main
main: 
	# t0 = 0000 0000
	lui $t0, 0x80A3 # t0 = 0x80A3 0000
	ori $t0, 0x0116 # t0 = 0x80A3 0116
	
	# t1 = 0000 0000
	lui $t1, 0xFF5E # t1 = 0xFF5E 0000
	ori $t1, $t1, 0x4A3C # t1 = 0xFF5E 4A3C
	
	andi $t0, $t0, 0xFFFF
	andi $t1, $t1, 0xFFFF
	
	# exit program
	li $v0, 10
	syscall
	
	# FFFF
	# 0000 0000 0000 0000 1111 1111 1111 1111
	
	# 80A30116
	# 1000 0000 1010 0011 0000 0001 0001 0110
	# 0000 0000 0000 0000 1111 1111 1111 1111
	# 0000 0000 0000 0000 0000 0001 0001 0110
	
	
