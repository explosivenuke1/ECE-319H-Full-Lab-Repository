//****************** ECE319K_Lab2.s ***************
// Your solution to Lab 2 in assembly code
// Author: Your name
// Last Modified: Your date
// ECE319K Spring 2025 (ECE319H students do Lab2H)
// I/O port addresses
    .include "../inc/msp.s"

        .data
        .align 2
// Declare global variables here if needed
// with the .space assembly directive


        .text
        .thumb
        .align 2
        .global EID
EID:    .string "DB45988" // replace ZZZ123 with your EID here

.equ BusCyclesPerSecond, 80000000
.equ Hz, 50
.equ Period, BusCyclesPerSecond/Hz
.equ Duty1, 10
.equ Duty2, 30
.equ Duty3, 65
.equ Duty4, 70

cycles:
        .long Period * Duty1/100, Period * (100-Duty1)/100
        .long Period * Duty2/100, Period * (100-Duty2)/100
        .long Period * Duty3/100, Period * (100-Duty3)/100
        .long Period * Duty4/100, Period * (100-Duty4)/100 
        .align 2

// this allow your Lab2 programs to the Lab2 grader
        .global Lab2Grader
// this allow the Lab2 grader to call your Lab2 program
        .global Lab2
// these two allow your Lab2 programs to all your Lab3 solutions
        .global Debug_Init
        .global Dump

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
     MOVS R0,#1
// 0 for info,
// 1 debug with logic analyzer,
// 2 debug with scope,
// 3 debug without scope or logic analyzer
// 10 for grade
     BL   Lab2Grader
     BL   Debug_Init // your Lab3 (ignore this line while doing Lab 2)
     BL   Lab2Init

     MOVS R3, #0
loop:
        //grab switch data
        BL GrabSwtich
        //check if the switch is active, if not, just continue as normal
        CMP R0, #0x08
        BNE cont

Wait:
        //wait here till the switch is not pressed
        BL GrabSwtich
        CMP R0, #0x08 //if zero
        BEQ Wait

        //out of trap
        //add 8 to R3, R3 is the offset in the array I am looking at
        //an offset of 32 is outside of the array, so sub 32 when i reach out of array
        ADDS R3, R3, #8
        CMP R3, #32
        BNE cont
        SUBS R3, R3, #32

cont:        
        //turn on and delay
        BL TurnOn

        //load the on number
        //R3 is the offset for on in the array
        LDR R0, =cycles
        LDR R0, [R0, R3]
        BL Delay

        //turn off and delay
        BL TurnOff

        //move from on delay to off delay by adding 4
        //need to then subtract 4 to get back to on delay
        ADDS R3, R3, #4
        LDR R0, =cycles
        LDR R0, [R0, R3]
        SUBS R3, R3, #4
        BL Delay
     
     B    loop



// make switch an input, LED an output
// PortB is already reset and powered
// Set IOMUX for your input and output
// Set GPIOB_DOE31_0 for your output (be friendly)
Lab2Init:
// ***do not reset/power Port A or Port B, already done****
        //current PB1 is output and PB0 is input
        //want input on PB3
        //want output on PB16
        MOVS R1,#0x81   

        LDR  R0,=IOMUXPA11 // PINCM

        STR  R1,[R0]   // PB1 is GPIO

        LDR  R0,=GPIOA_DOE31_0

        LDR  R1,[R0]   // previous

        LDR R2,=0x800  // mask

        ORRS R1,R1,R2  // friendly

        STR  R1,[R0]   // enable out

        
        
        LDR  R1,=IOMUXPB3 // PINCM

        LDR  R0,=0x00040081   

        STR  R0,[R1] // GPIO input
   BX   LR



GrabSwtich:
        LDR  R1,=GPIOB_DIN31_0
        LDR  R0,[R1]   // all bits
        MOVS R2,#0x08  // mask
        ANDS R0,R0,R2  // select bit
        BX LR

TurnOn:
        LDR  R0,=GPIOA_DOUT31_0

        LDR  R1,[R0]   // previous

        LDR R2, =0x800  // mask

        ORRS R1,R1,R2  // set bit

        STR  R1,[R0]   // output
        BX LR

TurnOff:
        LDR  R0,=GPIOA_DOUT31_0

        LDR  R1,[R0]   // previous

        LDR R2, =0x800  // mask

        BICS R1,R1,R2  // clear bit

        STR  R1,[R0]   // output
        BX LR

   .end

