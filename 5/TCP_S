#include<iostream>
#include<fstream>
#include<string>
#include<sys/socket.h>
#include<netinet/in.h>
#include<unistd.h>
using namespace std;

int main()
{
    int s = socket(AF_INET, SOCK_STREAM, 0);

    sockaddr_in a{};
    a.sin_family = AF_INET;
    a.sin_port = htons(8080);
    a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);

    bind(s, (sockaddr*)&a, sizeof(a));
    listen(s, 1);

    cout << "waiting for client...\n";

    int c = accept(s, NULL, NULL);

    char name[100] = {};
    read(c, name, sizeof(name)-1);

    ifstream f(name);
    string line, data;

    if(f.is_open())
    {
        while(getline(f, line))
            data += line + "\n";
    }
    else
    {
        data = "file not found ";
    }

    send(c, data.c_str(), data.size(), 0);

    close(c);
    close(s);

    return 0;
}
