#include "collatz_conjecture.h"

int steps(int start){
    int steps = 0;
    if(start < 1) return ERROR_VALUE;
    while (start > 1){
        start = start % 2 ? start * 3 + 1 : start / 2;
        steps++;
    }
   return steps;
}