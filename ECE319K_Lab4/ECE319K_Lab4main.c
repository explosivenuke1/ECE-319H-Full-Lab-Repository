/* ECE319K_Lab4main.c
 * Traffic light FSM
 * ECE319H students must use pointers for next state
 * ECE319K students can use indices or pointers for next state
 * Barrett & Manav
  */
#include <ti/devices/msp/msp.h>
#include "../inc/LaunchPad.h"
#include "../inc/Clock.h"
#include "../inc/UART.h"
#include "../inc/Timer.h"
#include "../inc/Dump.h"  // student's Lab 3
#include <stdio.h>
#include <string.h>

uint32_t Traffic_In(void);
// put both EIDs in the next two lines
const char EID1[] = "BJL2939"; //  ;replace abc123 with your EID
const char EID2[] = "mvn833"; //  ;replace abc123 with your EID
// Hint implement Traffic_Out before creating the struct, make struct match your Traffic_Out
// constants used multiple times
  const uint32_t red = 0x4000000;
  const uint32_t white = 0xC400000;
  const uint32_t delay = 120;


// initialize all 6 LED outputs and 3 switch inputs
// assumes LaunchPad_Init resets and powers A and B
void Traffic_Init(void){ // assumes LaunchPad_Init resets and powers A and B
 // write this 
  IOMUX->SECCFG.PINCM[PB16INDEX] = 0x40081;
  IOMUX->SECCFG.PINCM[PB15INDEX] = 0x40081;
  IOMUX->SECCFG.PINCM[PB17INDEX] = 0x40081;
  IOMUX->SECCFG.PINCM[PB2INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB1INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB0INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB8INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB7INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB6INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB22INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB27INDEX] = 0x0081;
  IOMUX->SECCFG.PINCM[PB26INDEX] = 0x0081;
  GPIOB->DOE31_0 |= 0xC4001C7;

  uint32_t switcher = Traffic_In();
  uint32_t west;
  uint32_t south;
  uint32_t walk;



}
/* Activate LEDs
* Inputs: west is 3-bit value to three east/west LEDs
*         south is 3-bit value to three north/south LEDs
*         walk is 3-bit value to 3-color positive logic LED on PB22,PB26,PB27
* Output: none
* - west =1 sets west green
* - west =2 sets west yellow
* - west =4 sets west red
* - south =1 sets south green
* - south =2 sets south yellow
* - south =4 sets south red
* - walk=0 to turn off LED
* - walk bit 22 sets blue color
* - walk bit 26 sets red color
* - walk bit 27 sets green color
* Feel free to change this. But, if you change the way it works, change the test programs too
* Be friendly*/
void Traffic_Out(uint32_t west, uint32_t south, uint32_t walk){

GPIOB->DOUT31_0 &= ~(0xC4001C7);
GPIOB->DOUT31_0 += ((west<<6) + south + walk);
}
/* Read sensors
 * Input: none
 * Output: sensor values
 * - bit 0 is west car sensor
 * - bit 1 is south car sensor
 * - bit 2 is walk people sensor
* Feel free to change this. But, if you change the way it works, change the test programs too
 */
uint32_t Traffic_In(void){
return ((GPIOB->DIN31_0 >> 15) & 0x07);
    }


/*
  Defining subroutines which are used heavily later
  Also Defines the Struct
*/
  typedef struct LED{
    void (*cmdlast)(void);
    void (*cmdcurr)(void);
    uint32_t next;
  }LED;

void wasSouth(void){
  Traffic_Out(4, 2, red);
    SysTick_Wait10ms(delay);
  Traffic_Out(4, 4, red);
    SysTick_Wait10ms(delay);
}
void wasWest(void){
  Traffic_Out(2, 4, red);
    SysTick_Wait10ms(delay);
  Traffic_Out(4, 4, red);
    SysTick_Wait10ms(delay);
    }
void noneoftheabove(void){

}

void wasWalk(void){
  Traffic_Out(4, 4, red);
    SysTick_Wait10ms(delay/20);
    Traffic_Out(4, 4, 0);  
    SysTick_Wait10ms(delay/2);
    Traffic_Out(4, 4, red);    
    SysTick_Wait10ms(delay/20);
    Traffic_Out(4, 4, 0);  
    SysTick_Wait10ms(delay/4);
    Traffic_Out(4, 4, red);    
    SysTick_Wait10ms(delay/20);
    Traffic_Out(4, 4, 0);  
    SysTick_Wait10ms(delay/5);
    Traffic_Out(4, 4, red);       
    SysTick_Wait10ms(delay);
    }
void isWest(void){
  Traffic_Out(1, 4, red);    
  SysTick_Wait10ms(delay);
}
void isSouth(void){
  Traffic_Out(4, 1, red);    
  SysTick_Wait10ms(delay);
}
void isWalk(void){
  Traffic_Out(4, 4, white);    
  SysTick_Wait10ms(delay);
}
void isOff(void){
  Traffic_Out(4,4,0);
}













// use main1 to determine Lab4 assignment
void Lab4Grader(int mode);
void Grader_Init(void);
int main1(void){ // main1
  Clock_Init80MHz(0);
  LaunchPad_Init();
  Lab4Grader(0); // print assignment, no grading
  while(1){
  }
}
// use main2 to debug LED outputs
// at this point in ECE319K you need to be writing your own test functions
// modify this program so it tests your Traffic_Out  function
int main2(void){ // main2
  Clock_Init80MHz(0);
  LaunchPad_Init();
  Grader_Init(); // execute this line before your code
  LaunchPad_LED1off();
  Traffic_Init(); // your Lab 4 initialization
  if((GPIOB->DOE31_0 & 0x20)==0){
    UART_OutString("access to GPIOB->DOE31_0 should be friendly.\n\r");
  }
  UART_Init();
  UART_OutString("Lab 4, Spring 2025, Step 1. Debug LEDs\n\r");
  UART_OutString("EID1= "); UART_OutString((char*)EID1); UART_OutString("\n\r");
  UART_OutString("EID2= "); UART_OutString((char*)EID2); UART_OutString("\n\r");
  while(1){
    // write code to test your Traffic_Out
    Traffic_Out(3, 4, 0xFFFFFFFF);
    if((GPIOB->DOUT31_0&0x20) == 0){
      UART_OutString("DOUT not friendly\n\r");
    }
  }
}
// use main3 to debug the three input switches
// at this point in ECE319K you need to be writing your own test functions
// modify this program so it tests your Traffic_In  function
int main3(void){ // main3
  uint32_t last=0,now;
  Clock_Init80MHz(0);
  LaunchPad_Init();
  Traffic_Init(); // your Lab 4 initialization
  Debug_Init();   // Lab 3 debugging
  UART_Init();
  __enable_irq(); // UART uses interrupts
  UART_OutString("Lab 4, Spring 2025, Step 2. Debug switches\n\r");
  UART_OutString("EID1= "); UART_OutString((char*)EID1); UART_OutString("\n\r");
  UART_OutString("EID2= "); UART_OutString((char*)EID2); UART_OutString("\n\r");
  while(1){
    now = Traffic_In(); // Your Lab4 input
    if(now != last){ // change
      UART_OutString("Switch= 0x"); UART_OutUHex(now); UART_OutString("\n\r");
      Debug_Dump(now);
    }
    last = now;
    Clock_Delay(800000); // 10ms, to debounce switch
  }
}
// use main4 to debug using your dump
// proving your machine cycles through all states
int main4(void){// main4
uint32_t input;
  Clock_Init80MHz(0);
  LaunchPad_Init();
  LaunchPad_LED1off();
  Traffic_Init(); // your Lab 4 initialization
 // set initial state
  Debug_Init();   // Lab 3 debugging
  UART_Init();
  __enable_irq(); // UART uses interrupts
  UART_OutString("Lab 4, Spring 2025, Step 3. Debug FSM cycle\n\r");
  UART_OutString("EID1= "); UART_OutString((char*)EID1); UART_OutString("\n\r");
  UART_OutString("EID2= "); UART_OutString((char*)EID2); UART_OutString("\n\r");
// initialize your FSM
  SysTick_Init();   // Initialize SysTick for software waits

  while(1){
      // 1) output depending on state using Traffic_Out
      // call your Debug_Dump logging your state number and output
      // 2) wait depending on state
      // 3) hard code this so input always shows all switches pressed
      // 4) next depends on state and input
  }
}





// use main5 to grade
int main(void){// main5
  Clock_Init80MHz(0);
  LaunchPad_Init();
  Grader_Init(); // execute this line before your code
  LaunchPad_LED1off();
  Traffic_Init(); // your Lab 4 initialization


  uint32_t currval;
  const uint32_t west = 0;
  const uint32_t south = 0x8;
  const uint32_t walk = 0x10;
  uint32_t switcher = 0;








  SysTick_Init();   // Initialize SysTick for software waits


  LED* ptr = (LED*)malloc(24*sizeof(LED));
  *(ptr + 0) = (LED) {&wasWest, &isSouth, south};      //command_old command_new next  
  *(ptr + 1) = (LED) {&noneoftheabove, &noneoftheabove, west};      //command_old command_new next  
  *(ptr + 2) = (LED) {&wasWest, &isSouth, south};      //command_old command_new next  
  *(ptr + 3) = (LED) {&wasWest, &isSouth, south};      //command_old command_new next 
  *(ptr + 4) = (LED) {&wasWest, &isWalk, walk};      //command_old command_new next 
  *(ptr + 5) = (LED) {&wasWest, &isWalk, walk};
  *(ptr + 6) = (LED) {&wasWest, &isSouth, south};
  *(ptr + 7) = (LED) {&wasWest, &isSouth, south};
  *(ptr + 8) = (LED) {&wasSouth, &isWest, west}; 
  *(ptr + 9) = (LED) {&wasSouth, &isWest, west}; 
  *(ptr + 10) = (LED) {&noneoftheabove, &noneoftheabove, south};
  *(ptr + 11) = (LED) {&wasSouth, &isWest, west};
  *(ptr + 12) = (LED) {&wasSouth, &isWalk, walk};
  *(ptr + 13) = (LED) {&wasSouth, &isWalk, walk};
  *(ptr + 14) = (LED) {&wasSouth, &isWest, west}; 
  *(ptr + 15) = (LED) {&wasSouth, &isWalk, walk};
  *(ptr + 16) = (LED) {&wasWalk, &isWest, west}; 
  *(ptr + 17) = (LED) {&wasWalk, &isWest, west};  
  *(ptr + 18) = (LED) {&wasWalk, &isSouth, south};
  *(ptr + 19) = (LED) {&wasWalk, &isWest, west};  
  *(ptr + 20) = (LED) {&noneoftheabove, &noneoftheabove, walk};
  *(ptr + 21) = (LED) {&wasWalk, &isWest, west};  
  *(ptr + 22) = (LED) {&wasWalk, &isSouth, south};
  *(ptr + 23) = (LED) {&wasWalk, &isWest, west};  
  
  
  
   
  
   
   
   
  

  Lab4Grader(1); // activate UART, grader and interrupts

  while(1){
    ((*(ptr + switcher)).cmdlast)();  // runs command to end previous state
    ((*(ptr + switcher)).cmdcurr)();  // runs command to set new state

switcher = ((switcher & ~(0x1F)) +(*(ptr + switcher)).next);
switcher += (Traffic_In());  // runs command to end previous state;










/*  uint32_t FSM = 0x08;
  uint32_t west;
  uint32_t south;
  uint32_t walk;
  uint32_t temp = FSM;
  uint32_t delay = 120;
  uint32_t amt = 20;
  const uint32_t red = 0x4000000;
  const uint32_t white = 0xC400000;
  uint32_t ifChanged = 1;
  while(1){

      FSM += Traffic_In(); 
      switch (FSM) { 
        case (0x01):
        ifChanged = 0;
        FSM &= ~(0x18);    // west to west
        break;
        case (0x09):
        case (0x0B):
        case (0x08):
        ifChanged = 1;
        FSM &= ~(0x18);

        Traffic_Out(4, 2, red);   // south to west
        west = 1;
        south = 4;
        walk = red;
        SysTick_Wait10ms(delay);
        break;
        case (0x10):
        case (0x11):
        case (0x13):
        case (0x15):
        case (0x17):
        ifChanged = 1;
        FSM &= ~(0x18);
    // walk to west
        west = 1;
        south = 4;
        walk = red;
        for (int i = 0; i < amt*100; i += 1+(i/4)){
        Traffic_Out(4, 4, white);
        SysTick_Wait10ms(8*(delay/(i*amt)));
        Traffic_Out(4,4,red);
        SysTick_Wait10ms(delay/(amt/i));
        }

        break;
        case (0x0A):
        ifChanged = 0;
        FSM &= ~(0x18);    // South to South
        FSM |= 0x08;
        break;        
        case (0x00):
        case (0x02):
        case (0x03):
        case (0x06):
        case (0x07):
        ifChanged = 1;
        FSM &= 0x07;
        FSM |= 0x08;
        Traffic_Out(2, 4, red);   // west to south
        west = 4;
        south = 1;
        walk = red;
        SysTick_Wait10ms(delay);
        break;
        case (0x12):
        case (0x16):
        ifChanged = 1;
        FSM &= ~(0x18);
        FSM |= 0x08;   // walk to south
        west = 4;
        south = 1;
        walk = red;
        for (int i = 0; i < amt*100; i += 1+(i/4)){
        Traffic_Out(4, 4, white);
        SysTick_Wait10ms(8*(delay/(i*amt)));
        Traffic_Out(4,4,red);
        SysTick_Wait10ms(delay/(amt/i));
        }
      
        break;       
        case (0x14):
        ifChanged = 0;
        FSM &= ~(0x18);    // Walk to Walk
        FSM |= 0x10;
        break;      
        case (0x05):
        case (0x04):
        ifChanged = 1;
        FSM &= ~(0x18);
        FSM |= 0x10;
        Traffic_Out(2, 4, red);   // west to Walk
        west = 4;
        south = 4;
        walk = white;
        SysTick_Wait10ms(delay);
        break;
        case (0x0C):
        case (0x0D):
        case (0x0E):
        case (0x0F):
        ifChanged = 1;
        FSM &= ~(0x18);
        FSM |= 0x10;
        Traffic_Out(4, 2, red);   // SOUTH to Walk
        west = 4;
        south = 4;
        walk = white;
        SysTick_Wait10ms(delay);
        break;        
      }
      if (ifChanged){
        Traffic_Out(4, 4, red);
        SysTick_Wait10ms(delay);
      }
      Traffic_Out(west, south, walk);
      SysTick_Wait10ms(delay);
      FSM &= ~(0x07);
      }
  */
      // 1) output depending on state using Traffic_Out
      // call your Debug_Dump logging your state number and output
      // 2) wait depending on state
      // 3) input from switches
      // 4) next depends on state and input
  }
}

