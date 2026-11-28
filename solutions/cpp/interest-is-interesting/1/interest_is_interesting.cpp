const double LESS_THAN_ZERO{3.213};
const double ZERO_TO_T_ONE{0.5};
const double T_ONE_TO_T_FIVE{1.621};
const double MORE_THAN_T_FIVE{2.475};

// interest_rate returns the interest rate for the provided balance.
double interest_rate(double balance) {
    if(balance < 0)
        return LESS_THAN_ZERO;
    else if(balance >= 0 && balance < 1000)
        return ZERO_TO_T_ONE;
    else if(balance >= 1000 && balance < 5000)
        return T_ONE_TO_T_FIVE;
    else
        return MORE_THAN_T_FIVE;
}

// yearly_interest calculates the yearly interest for the provided balance.
double yearly_interest(double balance) {
    return balance * interest_rate(balance) / 100;
}

// annual_balance_update calculates the annual balance update, taking into
// account the interest rate.
double annual_balance_update(double balance) {
    return balance += yearly_interest(balance);
}

// years_until_desired_balance calculates the minimum number of years required
// to reach the desired balance.
int years_until_desired_balance(double balance, double target_balance) {
    int years{0};
    
    while(balance < target_balance){
        balance = annual_balance_update(balance);
        years++;
    }
    return years;
}
