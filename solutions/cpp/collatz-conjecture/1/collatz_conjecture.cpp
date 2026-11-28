#include "collatz_conjecture.h"
#include <iostream>
using namespace std;

namespace collatz_conjecture {

int steps(int start) {
    int steps{0};
    if(start < 1) throw domain_error("Invalid number");
    while(start > 1){
        start = start % 2 ? start * 3 + 1 : start / 2;
        steps++;
    }
    return steps;
}

}  // namespace collatz_conjecture
