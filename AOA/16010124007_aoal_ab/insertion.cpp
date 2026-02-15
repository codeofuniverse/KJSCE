#include <iostream>
#include <vector>
#include <random>
#include <chrono>

using namespace std;

int main()
{
    auto start = chrono::high_resolution_clock::now();

    random_device rd;
    mt19937 gen(rd());
    uniform_int_distribution<> dist(1, 59);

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

    for (size_t i = 1; i < n ; i++)
    {
        cout << "pass" << i << "   ";

        int key = v[i];
        int j = i - 1;
        while (j >= 0 && v[j] > key)
        {
            swap(v[j + 1], v[j]);
            j--;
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

// time      1000  2000 3000 4000 5000 6000 7000 8000 9000 10000
// selectio    4     15  25    49    70   95  125  135 175  201
// insertio    3    10   27    41    57  83   118  151  200  235