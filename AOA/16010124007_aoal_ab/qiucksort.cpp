#include <iostream>
#include <vector>
#include <random>
#include <chrono>

using namespace std;
using namespace chrono;

int partition(vector<int> &arr, int low, int high)
{
    int pivot = arr[high];
    int i = low - 1;

    for (int j = low; j < high; j++)
    {
        if (arr[j] <= pivot)
        {
            i++;
            swap(arr[i], arr[j]);
        }
    }

    swap(arr[i + 1], arr[high]);
    return i + 1;
}

void quickSort(vector<int> &arr, int low, int high)
{
    if (low < high)
    {
        int pi = partition(arr, low, high);

        cout << "Pivot placed at index " << pi << ": ";
        for (int x : arr)
            cout << x << " ";
        cout << endl;

        quickSort(arr, low, pi - 1);
        quickSort(arr, pi + 1, high);
    }
}

int main()
{
    int n = 10;
    vector<int> arr(n);

    random_device rd;
    mt19937 gen(rd());
    uniform_int_distribution<> dist(1, 99);

    cout << "Original array: ";
    for (int i = 0; i < n; i++)
    {
        arr[i] = dist(gen);
        cout << arr[i] << " ";
    }
    cout << "\n\n";

     auto start = high_resolution_clock::now();

    quickSort(arr, 0, n - 1);

     auto end = high_resolution_clock::now();

    auto duration = duration_cast<milliseconds>(end - start);

    cout << "\nSorted array: ";
    for (int x : arr)
        cout << x << " ";
    cout << endl;

    cout << "Time taken: " << duration.count() << " ms\n";

    return 0;
}
