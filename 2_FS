#include<iostream>
#include<string>
using namespace std;

int main()
{
    int n;
    string frame[20], temp;

    cout << "enter the number of frames:";
    cin >> n;

    for(int i = 0; i < n; i++)
    {
        cout << "frame" << i+1 << ":";
        cin >> frame[i];
    }

    cout << "frames before sorting:";
    for(int i = 0; i < n; i++)
        cout << "frame" << i+1 << ":" << frame[i] << endl;

    for(int i = 0; i < n-1; i++)
    {
        for(int j = 0; j < n-i-1; j++)
        {
            if(frame[j] > frame[j+1])
            {
                string temp = frame[j];
                frame[j] = frame[j+1];
                frame[j+1] = temp;
            }
        }
    }

    cout << "frames after sorting:";
    for(int i = 0; i < n; i++)
        cout << "frame" << i+1 << ":" << frame[i] << endl;

    return 0;
}
