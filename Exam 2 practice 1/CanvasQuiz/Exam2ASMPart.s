// Barrett Lubianski
// -5 points if you do not add your name

// This is Exam2_ArrayofStruct
// EE319K Fall 2014 exam2, November 6, 2014
// You edit this file only
       .data
       .align 2


       .text
      .align 2

//***************** Linear****************************
// Calculate the result of a linear equation y = 16*x-50
// Input parameter: x is unsigned 8 bits
// Output parameter: y is unsigned 8 bits
// Error conditions: implement ceiling on overflow
//                   implement floor on underflow
// Test Cases as (Input, Output) pairs:
// (0,0),(3,0),(4,14),(5,30),(11,126),
// (15,190),(19,254),(20,255),(100,255),(255,255)
// C prototype   uint8_t Linear(uint8_t x){
       .global Linear
Linear:
MOVS R2, #16
MOVS R3, #50
MOVS R1, #0
LOOP:
ADDS R1, R1, R0
SUBS R2, R2, #1
CMP R2, #0
BNE LOOP
CMP R1, R3
BLO SET0
SUBS R0, R1, R3 
B END
SET0:
MOVS R0, #0
END:
CMP R0, #255
BLO REALEND
MOVS R0, #255
REALEND:
       BX  LR

//******************Swap**************************
// You are given an 11-element 16-bit array.
// Your function should swap the order of the data in the array
// Input: pointer to array
// Output: none
// Error conditions: none
// Test Cases:
// 1. buf before: -5, 4, 7, 0,-1, 3, 4,-8, 2, 9, 9
//    buf after:  9, 9, 2,-8, 4, 3,-1, 0, 7, 4,-5
// 2. buf before: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10,11
//    buf after:  11,10, 9, 8, 7, 6, 5, 4, 3, 2, 1
// 3. buf before: 1000,2,3,4,5,-1000,7,10000,9,10,0
//    buf after:  0,10,9,10000,7,-1000,5,4,3,2,1000
// C prototype   void Swap(int16_t buf[11]){
       .global Swap
Swap:
MOVS R2, #20
ADDS R1, R0, R2
LOOP2:

LDRH R2, [R0, #0]
LDRH R3, [R1, #0]
STRH R2, [R1, #0]
STRH R3, [R0, #0]
ADDS R0, R0, #2
SUBS R1, R1, #2
CMP R0, R1
BLO LOOP2
       BX  LR




       .end
           
