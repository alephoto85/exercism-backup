namespace hellmath {

enum class AccountStatus{
    troll,
    guest,
    user,
    mod 
};
    
enum class Action{
    read,
    write,
    remove
};

bool display_post(AccountStatus poster, AccountStatus viewer){
    if(poster == AccountStatus::troll)
        return viewer == AccountStatus::troll;
    return true;
}

bool permission_check(Action action, AccountStatus account){
    switch(account){
        case AccountStatus::guest:
            return action == Action::read;
        case AccountStatus::user:
            return action == Action::read || action == Action::write;
        case AccountStatus::troll:
            return action == Action::read || action == Action::write;
        case AccountStatus::mod:
            return action == Action::read || action == Action::write || action == Action::remove;
        default:
          return false;
    }
}

bool valid_player_combination(AccountStatus playerA, AccountStatus playerB){
    if(playerA == AccountStatus::guest || playerB == AccountStatus::guest)
        return false;
    else if(playerA == AccountStatus::troll && playerB != AccountStatus::troll)
        return false;
    else if(playerA != AccountStatus::troll && playerB == AccountStatus::troll)
        return false;
    else
        return true;
}

bool has_priority(AccountStatus account1, AccountStatus account2){
    return account1 > account2;
}

}  // namespace hellmath
