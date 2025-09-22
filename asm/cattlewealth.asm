.data
    # Messages
	prompt: .asciz "How many cattle will you pay for Mahali?\n"
	error: .asciz "Error! Cannot pay less than 0 cattle\n"
	print_rich: .asciz "Wealthy cattle owner\n"   # if > 30
	print_poor: .asciz "Not enough for bohali\n"  # if <= 15
	print_middle: .asciz "Small herd\n"           # if 16–30

.text
.globl main
main:
	# Ask user for cattle number
	la a0, prompt     
	li a7, 4         
	ecall             
	
	# Read number from user
	li a7, 5         
	ecall
	mv t0, a0        # Save number in t0
	
	# If number < 0 → error
	blt t0, x0, print_error
	
	# Set up limits
	li t1, 30        # Rich if more than 30
	li t2, 15        # Poor if 15 or less
	
	# If cattle <= 15 → poor
	ble t0, t2, display_poor
	
	# If cattle > 30 → rich
	bgt t0, t1, display_rich
	
	# Else cattle is between 16–30 → middle
	bgt t0, t2, display_mid

# ========= Printing Sections =========

print_error:
	# Show error
	la a0, error
	li a7, 4
	ecall
	j exit

display_poor:
	# Show poor message
	la a0, print_poor
	li a7, 4
	ecall
	j exit

display_mid:
	# Show middle message
	la a0, print_middle
	li a7, 4
	ecall
	j exit

display_rich:
	# Show rich message
	la a0, print_rich
	li a7, 4
	ecall
	j exit

exit:
	# End program
	li a7, 10
	ecall
