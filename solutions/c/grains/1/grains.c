#include "grains.h"
#include <math.h>

const uint8_t TOTAL = 64;

uint64_t square(uint8_t index){
    return index == 1 ? 1 : pow(2, index - 1);
}
uint64_t total(void){
    uint64_t sum = 0;
    
    for(uint8_t i = 1; i <= TOTAL; i++)
        sum += square(i);
    return sum;
}