#include<iostream>
#include<cstdlib>
using namespace std;

int main()
{
    int n, packet, q = 0, drop;
    double avg = 0, prob;

    cout << "Enter number of time slots:";
    cin >> n;

    for(int i = 0; i < n; i++)
    {
        cout << "Enter arriving packets:";
        cin >> packet;

        drop = 0;

        for(int j = 0; j < packet; j++)
        {
            avg = 0.8 * avg + 0.2 * q;

            if(avg >= 8)
                prob = 1;
            else if(avg > 3)
                prob = 0.2 * (avg - 3) / 5;
            else
                prob = 0;

            if(q >= 10 || (double)rand()/RAND_MAX < prob)
                drop++;
            else
                q++;
        }

        if(q >= 2)
            q -= 2;
        else
            q = 0;

        cout << "Dropped:" << drop << endl;
        cout << "Queue:" << q << endl;
    }

    return 0;
}
