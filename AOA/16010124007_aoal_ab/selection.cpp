// #include <iostream>
// #include <vector>
// #include <random>
// #include <chrono>
#include <bits/stdc++.h>

using namespace std;

int main()
{
    auto start = chrono::high_resolution_clock::now();

    
    random_device rd;
    mt19937 gen(rd());
    uniform_int_distribution<> dist(1, 999);

    int n = 5;
    vector<int> v(n);
    for (int i = 0; i < n; i++)
    {
        v[i] = dist(gen);
    }
    cout << "original array is: " << endl;
    for (size_t i = 0; i < n; i++)
    {
        cout << v[i] << " ";
    }
    cout << endl;
    for (int i = 0; i < n; i++)
    {
        int least = INT16_MAX;
        cout << "pass" << i << "   ";
        for (int j = i; j < n; j++)
        {
            if (v[j] < least)
            {
                least = v[j];
                swap(v[i], v[j]);
            }
        }
        for (size_t i = 0; i < n; i++)
        {
            cout << v[i] << " ";
        }
        cout << endl;
    }
    cout << "sorted array is: " << endl;
    for (size_t i = 0; i < n; i++)
    {
        cout << v[i] << " ";
    }
    cout << endl;
    auto end = chrono::high_resolution_clock::now();

    auto time_ms = std::chrono::duration_cast<std::chrono::milliseconds>(end - start);
    cout << "Time taken: " << time_ms.count() << " miliseconds\n";

    return 0;
}
// do for random string of length 100 and 3 digit number see howmuch time it takes in ms for bothe insertion and selection plot graph
// qzbq2dcz

// time      1000  2000 3000 4000 5000 6000 7000 8000 9000
//selectio    4     15  25    49    70   95  125  135 175
//insertio    3