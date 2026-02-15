#include <iostream>
#include <vector>
#include <set>
using namespace std;

int main(){
    int a[5]={1,2,3,2,5};
    set<int> s;
    for (int i = 0; i < 5; i++)
    {
        s.insert(a[i]);
        

    }
    cout<<s.size();
    

    return 0;
}