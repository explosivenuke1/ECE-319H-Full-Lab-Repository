// Barrett Lubianski
// -5 points if you do not add your name
// Tested with CCS20.0 
// This is Exam2_ArrayofStruct 
// EE319K Fall 2014 exam2
// You edit this file only  
#include <stdint.h>
const char EID[16] = "BJL2939";   // replace abc123 with your EID

struct LabGrades{
  int8_t size;
  int32_t score[10];
};
typedef struct LabGrades LabGrades_t;
// *******************Average******************
// You will debug this function. There are multiple bugs.
// The function should take a pointer to a lab grade structure and return the average.
// Average can be calculated only if the size is 1 to 10. 
// You should NOT completely rewrite the function, rather we expect you to 
//     debug this code making the changes required for it to become operational.
// Input:  Pointer to a lab grade structure
// Output: Average of the lab grades
// Error conditions: If the size is outside the range of 1 to 10, return 0.
// test data
// size  score                                  Average
// 10  |  90  90  90  90  90  90  90  90  90  90 | 90
// 5   |  90  91  92  93  94                     | 92
// 1   | 100                                     |100
// 5   |  85  90  100 70 -25                     | 64
// 8   |  -4  -5  -6  -7 -10   1   2   5         | -3
// 0   |                                         |  0
// -1  |                                         |  0
int32_t Average(LabGrades_t *pt){ 
int i;
int avg = 0;
for (i = 0; i < pt->size; i++){
  avg += pt->score[i];
}
if (i == 0 || i > 10)
  return 0;

  return avg/i;
}

// **************ClassAverage****************
//   Find the average of all the lab grades in the class
//   Sum up all grades and divide by the number of grades
//   Do not sum up student averages and divide by the number of students
//   if size is -1, it means end of list
//   When dividing, do not round, simply divide sum/count
// Input:  array of Grades_t data
// Output: the average lab grade
// Error conditions: if there are no students or no grades, return 0
// Test case: 5 grades, average=(100+100+95+90+90)/5 = 475/5 = 95 
//  size    score  
//   2    | 100  100
//   1    | 95  
//   2    | 90  90    
//   -1   |  
int32_t ClassAverage(LabGrades_t ee319k[]){
  int j = 0;
  int i = 0;
  int avg = 0;
  int cnt = 0;
  for (i = 0; ee319k->size != -1; i++){
      for (j = 0; j < ee319k->size; j++){
       int temp = ee319k->score[j];
       avg += temp;
      cnt++;
    }
    ee319k++;
  }
  return avg/cnt;
}

