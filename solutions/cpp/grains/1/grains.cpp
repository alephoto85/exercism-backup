#include <cmath>
#include "grains.h"

namespace grains {

unsigned long long square(int index){
    return index == 1 ? 1 : pow(2, index -1);
}

unsigned long long total(){
    unsigned long long sum{0};

    for(int i{0}; i <= MAX; i++)
        sum += square(i);

    return sum;
}

}  // namespace grains