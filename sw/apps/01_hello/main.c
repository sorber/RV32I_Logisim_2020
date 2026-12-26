
#include "main.h"
#include "dtty.h"

int main(void)
{
    for (int i = 0; i < 5; i++)
    {
        char buffer[100];
        buffer[0] = '0' + i;
        buffer[1] = 0;
        tty_write(buffer);
        tty_write(": Hello \n");
    };
}
