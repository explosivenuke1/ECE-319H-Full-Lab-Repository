//****************** ECE319K_Lab1.s ***************
// Your solution to Lab 1 in assembly code
// Author: Barrett Lubianski
// Last Modified: Your date
// Spring 2025
        .data
        .align 2
// Declare global variables here if needed
// with the .space assembly directive

        .text
        .thumb
        .align 2
        .global EID
EID:    .string "BJL2939" // replace ZZZ123 with your EID here

        .global Phase
        .align 2
Phase:  .long 10 
// Phase= 0 will display your objective and some of the test cases, 
// Phase= 1 to 5 will run one test case (the ones you have been given)
// Phase= 6 to 7 will run one test case (the inputs you have not been given)
// Phase=10 will run the grader (all cases 1 to 7)
        .global Lab1
// Input: R0 points to the list
// Return: R0 as specified in Lab 1 assignment and terminal window
// According to AAPCS, you must save/restore R4-R7
// If your function calls another function, you must save/restore LR
Lab1: PUSH {R4-R7,LR}
       // your solution goes here
MOVS R7, #0
SUBS R7, R7, #1 //R7 = -1
LOOP2:
LDR R2, =EID    //R2 = EID
LDR R1, [R0]    //R1 = M(R0)
ADDS R0, R0, #8 //R0 + 2
MOVS R6, #0     //R6=0
ADDS R7, R7, #1 //R7++
LOOP1:
LDRB R3, [R1]    //R3 = M[R1] + R6
LDRB R4, [R2]    //R4 = M[R2] + R6
CMP R6, #7      
BEQ DONE        //IF FULL WORD DONE
CMP R3, #0
BEQ FAIL        //IF END OF LIST FAIL
ADDS R1, R1, #1
ADDS R2, R2, #1
ADDS R6, R6, #1 //INCREMENT R6
CMP R4, R3
BEQ LOOP1
B LOOP2         //IF LETTER CORRECT TEST NEXT LETTER ELSE NEXT WORD

DONE:
MOVS R0, R7     //R0= INDEX
B SKIP
FAIL:
MOVS R0, #0     
SUBS R0, R0, #1 //R0 = -1
B SKIP
STRINGS: .string "BJL2939"

SKIP: 
      POP  {R4-R7,PC} // return


        .align 2
        .global myClass
myClass: .long pAB123  // pointer to EID
         .long 95      // Score
         .long pXYZ1   // pointer to EID
         .long 96      // Score
         .long pAB5549 // pointer to EID
         .long 94      // Score
         .long 0       // null pointer means end of list
         .long 0
pAB123:  .string "AB123"
pXYZ1:   .string "XYZ1"
pAB5549: .string "AB5549"
        .end
