#include<iostream>
#include<string>
#include<arpa/inet.h>
#include<sys/socket.h>
#include<unistd.h>
using namespace std;

int main()
{
    int s = socket(AF_INET, SOCK_STREAM, 0);

    sockaddr_in a{};
    a.sin_family = AF_INET;
    a.sin_port = htons(8080);

    inet_pton(AF_INET, "127.0.0.1", &a.sin_addr);

    connect(s, (sockaddr*)&a, sizeof(a));

    string name;

    cout << "Enter filename : ";
    cin >> name;

    send(s, name.c_str(), name.size()+1, 0);

    char data[4096] = {};
    int n;

    while((n = read(s, data, sizeof(data))) > 0)
        cout.write(data, n);

    close(s);

    return 0;
}
