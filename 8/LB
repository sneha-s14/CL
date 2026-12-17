#include<iostream>
using namespace std;

int main()
{
    int bucketsize, outputrate, n, packet;

    cout << "enter bucket size:";
    cin >> bucketsize;

    cout << "enter output rate:";
    cin >> outputrate;

    cout << "enter the no of packets:";
    cin >> n;

    int stored = 0;

    for(int i = 0; i < n; i++)
    {
        cout << "enter packet size:";
        cin >> packet;

        if(packet + stored > bucketsize)
        {
            cout << "packet dropped:";
        }
        else
        {
            stored += packet;
            cout << "packet accepted:";
        }

        if(stored > 0)
        {
            int sent = (stored < outputrate) ? stored : outputrate;

            stored -= sent;

            cout << "packets sent" << sent;
            cout << "packets remaining:" << stored << endl;
        }

        cout << endl;
    }

    return 0;
}
