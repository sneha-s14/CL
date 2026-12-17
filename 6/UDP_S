#include <iostream>
#include <sys/socket.h>
#include <netinet/in.h>
#include <unistd.h>
#include <string>
using namespace std;

int main()
{
    int s = socket(AF_INET, SOCK_DGRAM, 0);

    sockaddr_in a{};
    a.sin_family = AF_INET;
    a.sin_port = htons(9090);
    a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);

    string msg;

    cout << "Enter messages (exit to stop):" << endl;

    while(getline(cin, msg))
    {
        sendto(s, msg.c_str(), msg.size(), 0,
               (sockaddr*)&a, sizeof(a));

        if(msg == "exit")
            break;
    }

    close(s);
}
