#include <iostream>
#include <vector>
#include <random>
#include <chrono>

using namespace std;
using namespace chrono;

void merg(vector<int> &arr, int left, int mid, int right)
{
    int n1 = mid - left + 1;
    int n2 = right - mid;

    vector<int> L(n1), R(n2);

    for (int i = 0; i < n1; i++)
        L[i] = arr[left + i];
    for (int j = 0; j < n2; j++)
        R[j] = arr[mid + 1 + j];

    int i = 0, j = 0, k = left;

    while (i < n1 && j < n2)
        arr[k++] = (L[i] <= R[j]) ? L[i++] : R[j++];

    while (i < n1)
        arr[k++] = L[i++];
    while (j < n2)
        arr[k++] = R[j++];

    cout << "Merged ";
    for (int x : arr)
        cout << x << " ";
    cout << endl;
}

void divide(vector<int> &a, int l, int r)
{
    if (l < r)
    {
        int mid = l + (r - l) / 2;
        divide(a, l, mid);
        divide(a, mid + 1, r);
        merg(a, l, mid, r);
    }
}

int main()
{
    random_device rd;
    mt19937 gen(rd());
    uniform_int_distribution<> dist(1, 59);

    int n = 5;
    vector<int> v(n);

    cout << "Original array: ";
    for (int i = 0; i < n; i++)
    {
        v[i] = dist(gen);
        cout << v[i] << " ";
    }
    cout << "\n\n";

     auto start = high_resolution_clock::now();

    divide(v, 0, n - 1);

     auto end = high_resolution_clock::now();

    auto duration = duration_cast<microseconds>(end - start);

    cout << "\nFinal sorted array: ";
    for (int x : v)
        cout << x << " ";
    cout << endl;

    cout << "Time taken: " << duration.count() << " microseconds\n";

    return 0;
}

//              10000 20000 30000 40000 50000 60000 70000 80000 90000 100000
// quick sort      5     18    55    74   125  175    240   310   370   475
// mergsort       6     12    17    22    27   36    40     47    52     58