a.  0x2010000a
	addi $s0, $zero, 0x000a
	
b.  0x34110005
	ori $s1, $zero, 0x0005
	
c.  0x012ac022
	sub $t8, $t1, $t2
	
d.  0x00184082
	srl $t0, $t8, 0x0002 #This one I probably just did wrong myself or is an error; 
#Looked it up, and I got this answer. 

e.  0x030f9024
	and $s2, $t8, $t7