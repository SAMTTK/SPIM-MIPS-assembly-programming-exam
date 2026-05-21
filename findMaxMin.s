#findMin.s
# Student:Yusuf Ahmed Mosaad	Name	Date: 16/04/2025

#  Find min of the array.
#  Set min and max to first item in list and then
#  loop through the array and check min and max against
#  each item in the list, updating the min and max values
#  as needed.
.data
	array:	.word	13, 34, 16, 61, 28
			.word	24, 58, 11, 26, 41
			.word	19,  9, 38, 12, 13
	len:	.word	15

	hdr:	.asciiz"\nExample program to find minimum and maximum value\n\n"
	newLine: .asciiz "\n"
	a1Msg:	.asciiz	"min = "
	a2Msg:	.asciiz "\nmax = "
	
.text
.globl	main
.ent main
	main: 	
			#  This program will use pointers.
			#  t0 ­ array address (a number pointing to mem loc)
			#  t1 ­ each word from array (i.e. each number)
			#  t2 - Will be our min number
			#  t3 - counter for the array
			#  t4 - max count (i.e. length of the array)
			#  t5 - Used to check status of loop - reached max count?
			#  t6 ­ Will be our max number
				
			# print header
			la	$a0, hdr
			li  $v0, 4
			syscall
			
			# Load values to control for loop/array (int i = 0; i < 15; i++)
			la   $t0, array		# set $t0 address of the array in memory (i.e. above)
			lw   $t2, ($t0) 	# set min, $t2 = array[0] (first element like in c++ example)
			lw   $t6, ($t0)		# set max, $t6 = array[0]
			li	 $t3, 0			# set $t3 to loop counter (int i = 0)
			lw   $t4, len 		# set $t4 to length (15) (i.e. i < 15)
			li	 $t5, 0			# Put 0 in a register and use for (i < 15) condition
			
	for:	slt	 $t5, $t3, $t4			# check if $t3 < $t4(i < 15)? slt --> 1 if true, 0 if not
			beq	 $t5, $zero, endfor		# if t5 == 0 i.e. t3 >= t4 above, then endfor  
			
			lw   $t1, ($t0) 			# get array[i]
					
			# Check for new min
			blt	 $t2, $t1, notMin		# Branch if less than (if t2 < t1, t1 is not the new min)		
			move $t2, $t1				# move contents of t1 to t2
	
	notMin:
			# Check for new max
			bgt	 $t6, $t1, notMax		# Branch if  greater than (if t2 > t1, t1 is not the new max)		
			move $t6, $t1				# move contents of t1 to t6
	
	notMax:
			addi $t3, $t3, 1           	# increment i (i++)
			addu $t0, $t0, 4 			# increment addr by word (4 bytes/32 bits --> next number)
			j    for					# back to top of loop, labelled for 


	endfor: 	la 	 $a0, a1Msg				# Load min result msg
			li 	 $v0, 4					# Load 'print string' command in reg
			syscall						# Perform print
					
			add  $a0, $zero, $t2		# Pass min value to argument reg for printing
			li 	 $v0, 1					# Load 'print int' command in reg
			syscall						# Perform print

			la 	 $a0, a2Msg				# Load max result msg
			li 	 $v0, 4					# Load 'print string' command in reg
			syscall						# Perform print
					
			add  $a0, $zero, $t6		# Pass max value to argument reg for printing
			li 	 $v0, 1					# Load 'print int' command in reg
			syscall						# Perform print

			
			# Done, terminate program. 
			li   $v0, 10 
			syscall
.end main