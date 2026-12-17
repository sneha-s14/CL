#include<iostream>
using namespace std;

int main()
{
    int n, e, src;
    int a[30], b[30], wt[30], d[30];

    cout << "enter the number of vertices:";
    cin >> n;

    cout << "enter the number of edges:";
    cin >> e;

    cout << "enter edges:";

    for(int i = 0; i < e; i++)
    {
        cin >> a[i] >> b[i] >> wt[i];
    }

    cout << "enter start vertex:";
    cin >> src;

    for(int i = 0; i < n; i++)
        d[i] = 9999;

    d[src] = 0;

    for(int i = 1; i < n; i++)
    {
        for(int j = 0; j < e; j++)
        {
            int u = a[j];
            int v = b[j];
            int w = wt[j];

            if(d[u] != 9999 && d[u] + w < d[v])
                d[v] = d[u] + w;
        }
    }

    for(int j = 0; j < e; j++)
        if(d[a[j]] != 9999 && d[a[j]] + wt[j] < d[b[j]])
        {
            cout << "Negative cycle";
            return 0;
        }

    cout << "shortest distance:" << endl;

    for(int i = 0; i < n; i++)
        cout << i << "->" << d[i] << endl;

    return 0;
}
