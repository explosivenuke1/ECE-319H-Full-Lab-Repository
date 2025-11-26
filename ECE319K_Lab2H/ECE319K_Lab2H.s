//****************** ECE319K_Lab2H.s ***************
// Your solution to Lab 2 in assembly code
// Author: Your name
// Last Modified: Your date
// ECE319H Spring 2025 (ECE319K students do Lab2)

    .include "../inc/msp.s"

        .data
        .align 2
// Declare global variables here if needed
// with the .space assembly directive

        .text
        .thumb
        .align 2
        .global EID
EID:    .string "BJL2939" // replace ZZZ123 with your EID here
        .align 2
  .equ dot,100
  .equ dash,(3*dot)
  .equ shortgap,(2*dot)  // because it will send an interelement too
  .equ interelement,dot

  Morse:
A:  .long  dot,  dash,    0,    0, 0 // A
B:  .long  dash,  dot,  dot,  dot, 0 // B
C:  .long  dash,  dot, dash,  dot, 0 // C
D:  .long  dash,  dot,  dot,    0, 0 // D
E:  .long  dot,     0,    0,    0, 0 // E
F:  .long  dot,   dot, dash,  dot, 0 // F
G:  .long  dash, dash,  dot,    0, 0 // G
H:  .long  dot,   dot,  dot,  dot, 0 // H
I:  .long  dot,   dot,    0,    0, 0 // I
J:  .long  dot,  dash, dash, dash, 0 // J
K:  .long  dash,  dot, dash,    0, 0 // K
L:  .long  dot,  dash,  dot,  dot, 0 // L
M:  .long  dash, dash,    0,    0, 0 // M
N:  .long  dash,  dot,    0,    0, 0 // N
O:  .long  dash, dash, dash,    0, 0 // O
P:  .long  dot,  dash, dash,  dot, 0 // P
Q:  .long  dash, dash,  dot, dash, 0 // Q
R:  .long  dot,  dash,  dot,    0, 0 // R
S:  .long  dot,   dot,  dot,    0, 0 // S
T:  .long  dash,    0,    0,    0, 0 // T
U:  .long  dot,   dot, dash,    0, 0 // U
V:  .long  dot,   dot,  dot, dash, 0 // V
W:  .long  dot,  dash, dash,    0, 0 // W
X:  .long  dash,  dot,  dot, dash, 0 // X
Y:  .long  dash,  dot, dash, dash, 0 // Y
Z:  .long  dash, dash,  dot,  dot, 0 // Z

  .align 2
  .global Lab2Grader
  .global Lab2
  .global Debug_Init // Lab3 programs
  .global Dump       // Lab3 programs

// Switch input: PB2 PB1 or PB0, depending on EID
// LED output:   PB18 PB17 or PB16, depending on EID
// logic analyzer pins PB18 PB17 PB16 PB2 PB1 PB0
// analog scope pin PB20
Lab2:
// Initially the main program will
//   set bus clock at 80 MHz,
//   reset and power enable both Port A and Port B
// Lab2Grader will
//   configure interrupts  on TIMERG0 for grader or TIMERG7 for TExaS
//   initialize ADC0 PB20 for scope,
//   initialize UART0 for grader or TExaS

    BL   Lab2Init   // you initialize input pin and output pin
loop:

  LDR  R1,=GPIOA_DIN31_0
  LDR  R3,=0x04
// mask for bit 8
  LDR  R0,[R1]  // all of GPIOA
  ANDS R0,R0,R3 // just bit 8
  CMP R0, 0X04
  BEQ loop

NOTPRESSED:
  LDR  R1,=GPIOA_DIN31_0
  LDR  R3,=0x04
// mask for bit 8
  LDR  R0,[R1]  // all of GPIOA
  ANDS R0,R0,R3 // just bit 8
  CMP R0, 0X04
  BNE NOTPRESSED



    MOVS R0,#10  // 0 for info, 1 debug with logic analyzer, 2 debug with scope, 10 for grade
    BL   Lab2Grader
    // wait 1 sec

//MULTIPLEXER
LDR R1, =Morse
SUBS R0, R0, 0X041
MOVS R3, #19
MOVS R4, R0
LOOP3:
ADDS R0, R0, R4
SUBS R3, #1
CMP R3, #0
BNE LOOP3
ADDS R0, R0, R1
LDR R5, =O
LDR R1, [R0]
LOOP2:
BL SendVal
ADDS R0, R0, #4
LDR R1, [R0]
CMP R1, #0
BNE LOOP2

     BL sendShortgap

B   loop

DELAYLOOP:
PUSH {LR, R0, R1}
    DELAYLOOP2:
    LDR R0, =80000
    BL Delay         // Call delay function ONE MILLISECOND
    SUBS R1, R1, #1  // Decrement counter
    BNE DELAYLOOP2         // Loop until R1 = 0
POP{R1, R0, PC}

SendVal:
PUSH {LR, R1}
BL LED_On
BL DELAYLOOP
BL LED_Off
LDR R1, =interelement
BL DELAYLOOP
POP{R1, PC}



sendShortgap:
PUSH {LR, R1}
LDR R1, =shortgap
BL DELAYLOOP
POP{R1, PC}







LED_OffSlow:
  MOVS R2, #1
  LSLS R2, 11
  LDR  R3,=GPIOA_DOUT31_0
  LDR  R0,[R3]
  BICS R0,R0,R2 // clear bit 1
  STR  R0,[R3]  // PB1=0
  BX   LR
LED_Off:
  MOVS R2, #1
  LSLS R2, 11
  LDR  R3,=GPIOA_DOUTCLR31_0
  STR  R2,[R3]  // PB1=0
  BX   LR
LED_OnSlow:
  MOVS R2, #1
  LSLS R2, 11
  LDR  R3,=GPIOA_DOUT31_0
  LDR  R0,[R3]
  ORRS R0,R0,R2 // set bit 1
  STR  R0,[R3]  // PB1=1
  BX   LR
LED_On:
  MOVS R2, #1
  LSLS R2, 17
  LDR  R3,=GPIOADOUTSET31_0
  STR  R2,[R3]  // PB1=1
  BX   LR




// make switch an input, LED an output
// PortB is already reset and powered
// Set IOMUX for your input and output
// Set GPIOB_DOE31_0 for your output (be friendly)

Lab2Init:
// ***do not reset/power Port A or Port B, already done****
PUSH{R0}
 MOVS R1,#0x81
   LDR  R0,=IOMUXPA11
   STR  R1,[R0]  // PB1 is out
   LDR  R1,=0x00040081
   LDR  R0,=IOMUXPB2
   STR  R1,[R0]  // PB0 is in
   LDR  R0,=GPIOB_DOE31_0
   LDR  R1,[R0]
  MOVS R2, #1
  LSLS R2, 11
   ORRS R1,R1,R2
   STR  R1,[R0]  // enable out
  LDR R6,=GPIOB_DIN31_0
  LDR R7,=GPIOB_DOUT31_0
  MOVS R5,#4 // bit 0
  MOVS R4, #1
  LSLS R4, 17
POP{R0}



BX LR

   .end




/* EXTRA CODE

BIG MULTIPLEXER

CMP R0, 0X041
BNE BB
LDR R1, =A
B ENDMUL
BB:
CMP R0, 0X042
BNE CC
LDR R1, =B
B ENDMUL
CC:
CMP R0, 0X043
BNE DD
LDR R1, =C
B ENDMUL
DD:
CMP R0, 0X044
BNE EE
LDR R1, =D
B ENDMUL
EE:
CMP R0, 0X045
BNE FF
LDR R1, =E
B ENDMUL
FF:
CMP R0, 0X046
BNE GG
LDR R1, =F
B ENDMUL
GG:
CMP R0, 0X047
BNE HH
LDR R1, =G
B ENDMUL
HH:
CMP R0, 0X048
BNE II
LDR R1, =H
B ENDMUL
II:
CMP R0, 0X049
BNE JJ
LDR R1, =I
B ENDMUL
JJ:
CMP R0, 0X04A
BNE KK
LDR R1, =J
B ENDMUL
KK:
CMP R0, 0X04B
BNE LL
LDR R1, =K
B ENDMUL
LL:
CMP R0, 0X04C
BNE MM
LDR R1, =L
B ENDMUL
MM:
CMP R0, 0X04D
BNE NN
LDR R1, =M
B ENDMUL
NN:
CMP R0, 0X04E
BNE OO
LDR R1, =N
B ENDMUL
OO:
CMP R0, 0X04F
BNE PP
LDR R1, =O
B ENDMUL
PP:
CMP R0, 0X050
BNE QQ
LDR R1, =P
B ENDMUL
QQ:
CMP R0, 0X051
BNE RR
LDR R1, =Q
B ENDMUL
RR:
CMP R0, 0X052
BNE SS
LDR R1, =R
B ENDMUL
SS:
CMP R0, 0X053
BNE TT
LDR R1, =S
B ENDMUL
TT:
CMP R0, 0X054
BNE UU
LDR R1, =T
B ENDMUL
UU:
CMP R0, 0X055
BNE VV
LDR R1, =U
B ENDMUL
VV:
CMP R0, 0X056
BNE WW
LDR R1, =V
B ENDMUL
WW:
CMP R0, 0X057
BNE XX
LDR R1, =W
B ENDMUL
XX:
CMP R0, 0X058
BNE YY
LDR R1, =X
B ENDMUL
YY:
CMP R0, 0X059
BNE ZZ
LDR R1, =Y
B ENDMUL
ZZ:
LDR R1, =Z




ENDMUL:
*/