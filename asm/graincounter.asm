.data
    # Messages to show user
	prompt: .asciz "Enter litres of grains: \n"
	print_error: .asciz "Error! Please enter a number bigger than 0\n"
	makopokopo_result: .asciz "\nFull makopokopo (20L) cans: \n"
	result_remainder: .asciz "\nLeftover litres: \n"
	
.text
.globl main
main:
	# Show message asking user to type litres
	la a0, prompt     
	li a7, 4         
	ecall             
	
	# Read number from user
	li a7, 5         
	ecall
	mv t0, a0        # Save user number in t0
	
	# If number < 0, go to error message
	blt t0, x0, error_handler
	
	# Set up variables
	li t1, 20        # One makopokopo can = 20 litres
	li t2, 0         # Count of full cans = 0
	mv t3, t0        # t3 keeps leftover litres
	
	# If less than 20, skip loop
	blt t3, t1, print_result
	
loop: 
	# If leftover < 20, stop loop
	blt t3, t1, print_result
	
	# Take away 20 litres
	sub t3, t3, t1   # leftover = leftover - 20
	
	# Add 1 to can counter
	addi t2, t2, 1   # cans = cans + 1
	
	j loop           # repeat loop

print_result:
	# Show number of full cans
	la a0, makopokopo_result
	li a7, 4
	ecall
	
	mv a0, t2        # Show cans
	li a7, 1
	ecall
	
	# Show leftover litres
	la a0, result_remainder
	li a7, 4
	ecall
	
	mv a0, t3        # Show leftover
	li a7, 1
	ecall
	
	j exit           # Go to exit

error_handler:
	# Show error message
	la a0, print_error
	li a7, 4
	ecall

exit:
	# End program
	li a7, 10
	ecall
