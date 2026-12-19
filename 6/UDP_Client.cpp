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

    if(bind(s, (sockaddr*)&a, sizeof(a)) < 0)
        return 1;

    char buf[1024];

    while(true)
    {
        int n = recvfrom(s, buf, sizeof(buf), 0, nullptr, nullptr);

        if(n < 0)
            break;

        string msg(buf, n);

        if(msg == "exit")
            break;

        cout << msg << endl;
    }

    close(s);
}
