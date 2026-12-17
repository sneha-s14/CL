#include<iostream>
#include<string>
using namespace std;

string crc(string data)
{
    string g = "10001000000100001";

    for(int i = 0; i+16 < (int)data.size(); i++)
    {
        if(data[i] == '1')
            for(int j = 0; j < 17; j++)
                data[i+j] = (data[i+j] == g[j]) ? '0' : '1';
    }

    return data.substr(data.size()-16);
}

int main()
{
    string data, r, received;

    cout << "Enter binary data:";
    cin >> data;

    r = crc(data + string(16, '0'));

    cout << "CRC:" << r << endl;
    cout << "Codeword:" << data+r << endl;

    cout << "Enter received codeword:";
    cin >> received;

    if(received.size() < 17)
        return 1;

    if(crc(received) == string(16, '0'))
        cout << "No error detected";
    else
        cout << "Error detected";

    return 0;
}
