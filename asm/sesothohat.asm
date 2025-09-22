.data
	prompt: .asciz "Enter the height you want your mokorotlo to be\n"
	newline: .asciz "\n"
	space: .asciz " "
	star: .asciz"*"
.text
.globl main
main:
	# Ask user for the height
	la a0, prompt
	li a7, 4
	ecall
	
	# Read height from user
	li a7, 5
	ecall
	mv t0, a0 # store input in t0 (n)
	li t1, 0 # i = 0, row counter
	
row_loop:
	bge t1, t0, exit # if i >= n, stop
	
	# Print spaces for this row: n - i - 1
	sub t2, t0, t1
	addi t2, t2, -1
	li t3, 0 # space counter
	
space_loop:
	bge t3, t2, star_loop # if printed enough spaces, go print stars
	la a0, space          # load space character
	li a7, 4
	ecall
	
	addi t3, t3, 1        # next space
	j space_loop

# Print stars for this row: 2*i + 1
star_loop:
	slli t4, t1, 1        # t4 = i*2
	addi t4, t4, 1        # t4 = 2*i + 1
	li t5, 0              # star counter
	
print_star:
	bge t5, t4, print_newline # if printed enough stars, go to newline
	la a0, star               # load star character
	li a7, 4
	ecall
	
	addi t5, t5, 1           # next star
	j print_star

# Print newline after row
print_newline:
	la a0, newline
	li a7, 4
	ecall
	
	addi t1, t1, 1 # i++
	j row_loop
	
exit:
	# End program
	li a7, 10
	ecall
