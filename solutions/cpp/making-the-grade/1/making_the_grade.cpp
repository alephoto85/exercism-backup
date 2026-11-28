#include <iostream>
#include <array>
#include <string>
#include <vector>

using namespace std;

constexpr int MIN{41};

// Round down all provided student scores.
vector<int> round_down_scores(vector<double> student_scores) {
    vector<int> int_scores;

    for(int i : student_scores)
        int_scores.emplace_back(i);
    
    return int_scores;
}

// Count the number of failing students out of the group provided.
int count_failed_students(vector<int> student_scores) {
    int passed{0};
    
    for(int i : student_scores)
        if(i < MIN) passed++;
    
    return passed;
}

// Create a list of grade thresholds based on the provided highest grade.
array<int, 4> letter_grades(int highest_score) {
    array<int, 4> real_grades;
    int total_range = (highest_score - 40) / 4;
    for(int i{0}; i < 4; i++)
        if(i == 0) real_grades[0] = MIN;
        else real_grades[i] = MIN + total_range * i;
    return real_grades;
}

// Organize the student's rank, name, and grade information in ascending order.
vector<string> student_ranking(
    vector<int> student_scores, vector<string> student_names) {
    vector<string> student_and_exam;
    
     for(int i{0}; i < student_scores.size(); i++)
         student_and_exam.emplace_back(to_string(i + 1) + 
                               ". " + 
                                student_names[i] +
                               ": " + 
                               to_string(student_scores[i]));
    return student_and_exam;
}

// Create a string that contains the name of the first student to make a perfect
// score on the exam.
string perfect_score(vector<int> student_scores,
                     vector<string> student_names) {
    string student_name{""};
    for(int i{0}; i < student_scores.size(); i++)
        if(student_scores[i] == 100){
            student_name = student_names[i];
            break;
        }
    return student_name;
}
