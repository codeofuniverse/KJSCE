#include <iostream>
#include <algorithm>
#include <vector>
using namespace std;

int main()
{
    vector<int> nums = {1987, 33, 344, 6, 5635545, 45566, 2, 3, 1};
    int k = 3;
    int si = nums.size();
    sort(nums.begin(), nums.end());
    cout << nums[k - 1];
    return 0;
}