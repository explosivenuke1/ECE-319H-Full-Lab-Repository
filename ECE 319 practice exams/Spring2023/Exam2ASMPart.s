// Exam2ASMPart.s
// ECE319K/ECE319H Exam2, Spring 2023
// ***Put your name here***
// Barrett Lubianski BJL2939
// This is the assembly Part of Exam 2 (See Exam2ASMPart.c for C part)
// The assembly part is not related to the C part
// The assembly part has one function
     .text
     .align 2
     .global CountandRemoveX
//(30) Question 3: array manipulation
// Write an assembly subroutine that counts and removes all occurrences
//   of number X from an array.
//   The value -32768 marks the end of the array.
// Inputs: R0 is a pointer to array of signed 16-bit integers
//         R1 is X, the 16-bit integer to count and remove
// Output: R0 is the count of the occurrences that were removed
//   You will modify the array that was passed to you
// Note: R1 will never be -32768
// Note: you get half points for just counting the number of occurances
// Follow AAPCS
// Example test cases
// Case 0: R0->{-32768}, R1=5                   (empty)
//             {-32768} and return R0=0         (empty)
// Case 1: R0->{ 1,-2,5,10,-32768}, R1=5        (size is 4)
//             { 1,-2,10,-32768} and return R0=1(reduces to size 3)
// Case 2: R0->{ 1,1,1,-3,1,7,1,8,-32768}, R1=1 (size is 8)
//             { -3,7,8,-32768} and return R0=5 (reduces to size 3)
// Case 3: R0->{ 7,-3,0,7,-3,-32768}, R1=-1     (size is 5)
//             { 7,-3,0,7,-3,-32768} and return R0=0 (remains 5)
CountandRemoveX:
//remove the following line and replace with your solution
PUSH {R4}
LDR R4, =0XFFFF0000
BICS R1, R4
LDR R4, =0X8000
MOVS R2, R0
MOVS R0, #0
LOOP:
LDRH R3, [R2]
CMP R3, R4
BEQ END
CMP R3, R1
BEQ SWITCH
ADDS R2, R2, #2
RETURN:
B LOOP
SWITCH:
PUSH {R2}
ADDS R0, R0, #1
LOOP2:
LDRH R3, [R2]
CMP R3, R4
BEQ RETURNMID
LDRH R3, [R2, #2]
STRH R3, [R2]
ADDS R2, R2, #2
B LOOP2
RETURNMID:
POP {R2}
B RETURN
END:
POP {R4}
   BX LR


  .end
