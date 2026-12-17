#include<iostream>
using namespace std;

int main()
{
    int bucketsize, tokenrate, n, packet;
    int tokens = 0;

    cout << "enter the bucketsize:";
    cin >> bucketsize;

    cout << "enter the tokenrate:";
    cin >> tokenrate;

    cout << "enter the number of packets:";
    cin >> n;

    for(int i = 1; i <= n; i++)
    {
        tokens += tokenrate;

        if(tokens > bucketsize)
            tokens = bucketsize;

        cout << "enter the packetsize:";
        cin >> packet;

        if(packet <= tokens)
        {
            tokens -= packet;
            cout << "packet transmitted:";
        }
        else
        {
            cout << "packets dropped:";
        }

        cout << "remaining tokens:" << tokens << endl;
    }

    return 0;
}
