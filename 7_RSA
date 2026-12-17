#include<iostream>
using namespace std;

int power(int a, int b, int n)
{
    int result = 1;

    for(int i = 0; i < b; i++)
        result = (result * a) % n;

    return result;
}

int main()
{
    int p, q, n, phi, e, d, msg;

    cout << "enter the first prime number:";
    cin >> p;

    cout << "enter the second prime number:";
    cin >> q;

    n = p * q;
    phi = (p-1) * (q-1);

    cout << "enter public key (e):";
    cin >> e;

    for(d = 1; d < phi; d++)
    {
        if((e*d) % phi == 1)
            break;
    }

    if(d == phi)
    {
        cout << "Invalid public key";
        return 0;
    }

    cout << "enter message as number:";
    cin >> msg;

    int encrypted = power(msg, e, n);
    int decrypted = power(encrypted, d, n);

    cout << "\n-----rsa encyrption and decryption-----\n";

    cout << "public key (e,n):(" << e << "," << n << ")\n";
    cout << "private key (d,n):(" << d << "," << n << ")\n";

    cout << "original message:" << msg << endl;
    cout << "encrypted message:" << encrypted << endl;
    cout << "decrypted message:" << decrypted << endl;

    return 0;
}
