.data
    promptString: .asciiz "Input a string 30 characters or less: "
    promptNumber: .asciiz "Input an integer greater than 0: "
    errorMsgString: .asciiz "No input. Run again.\n"
    errorMsgNumber: .asciiz "Wrong input. Run again\n"
    openBracket: .asciiz "["
    closeBracket: .asciiz "]"
    buffer: .space 31  # 30 characters + null terminator
    buffer2: .space 31 # Space for shifted string
    buffer3: .space 5
    msg: .asciiz "Shifted string = "

.text
.globl main
main:
    # Prompt and read string
    li $v0, 4
    la $a0, promptString
    syscall
    li $v0, 8
    la $a0, buffer
    li $a1, 31
    syscall

    # Check for empty string
    lb $t0, buffer
    beqz $t0, errorString
    li $t1, 10         # Load ASCII value of newline (10) into $t1
    beq $t0, $t1, errorString # If the first character is newline, branch to errorString

    # Prompt and read string
    li $v0, 4
    la $a0, promptNumber
    syscall
    li $v0, 8
    la $a0, buffer3
    la $a1, 4
    syscall
    
    
    
    
    #check if is new line character
    lb $t0, 0($a0)    
    li $t1, 10 	
    beq $t0, $t1, errorNumber    
    #using atoi
    la $a0, buffer3
    jal string_to_int
    move $t2, $v0     # Move converted number to $t1
    
    
    
    
    blez $t2, errorNumber
    
    
    
    
    
    
    
    

    # Save the shift amount
   #move $t2, $v0
    
    
    
    

    la $a0, buffer
    la $a1, buffer2
    add $a0, $a0, $t2
copy_loop:
    lb $t4, 0($a0)     # Load byte from buffer at current position
    beqz $t4, end_copy # Break loop if byte is null terminator
    sb $t4, 0($a1)     # Store byte in buffer2 at current position
    addi $a0, $a0, 1   # Move to the next byte in buffer
    addi $a1, $a1, 1   # Move to the next position in buffer2

    j copy_loop

end_copy:
    la $a0, buffer
    subi $a1,$a1,1
sub_copy:
    lb $t5, 0($a0)
    beqz $t2, stop_copy
    subi $t2,$t2,1
    sb $t5, 0($a1)
    addi $a0, $a0, 1   # Move to the next byte in buffer
    addi $a1, $a1, 1   # Move to the next position in buffer2
    j sub_copy






stop_copy:   

    # Print shifted string
    li $v0, 4
    la $a0, msg
    syscall
    
    li $v0, 4
    la $a0, openBracket
    syscall
    
    li $v0, 4
    la $a0, buffer2
    syscall
    li $v0, 4
    la $a0, closeBracket
    syscall
    j end
    
   

errorString:
    li $v0, 4
    la $a0, errorMsgString
    syscall
    j end

errorNumber:
    li $v0, 4
    la $a0, errorMsgNumber
    syscall
    j end







#conversion from string to int 

string_to_int:
    li $v0, 0         
    li $t1, 1         
    lb $t0, 0($a0)    

    # Check for negative sign
    li $t2, 45        
    bne $t0, $t2, convert_digit
    li $t1, -1        
    addi $a0, $a0, 1  
    lb $t0, 0($a0)    

convert_digit:
    li $t3, 10        
    li $t4, 48        
    sub $t0, $t0, $t4 
    bltz $t0, finish_conversion 

    mul $v0, $v0, $t3 
    add $v0, $v0, $t0 

    addi $a0, $a0, 1  
    lb $t0, 0($a0)    
    j convert_digit

finish_conversion:
    mul $v0, $v0, $t1 
    jr $ra            



    #exit here
end:
    li $v0, 10
    syscall
