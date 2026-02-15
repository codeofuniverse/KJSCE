#include <iostream>
#include <vector>
#include <set>
using namespace std;

int main()
{
    vector<int> nums = {1, 2, 3, 1};
     set<int> s;
    int si = nums.size();
    for (int i = 0; i < si; i++)
    {
        s.insert(nums[i]);
    }
    if (si != s.size())
    {
        cout << "true";
     }
    else
    {
       cout << "false";
    }
    return 0;
}