#include <stdio.h>
#include <unistd.h>
#include <fcntl.h>
int main(){
int fd = open("test.txt",O_RDONLY);
char buffer [100];
if(fd<0)

{
printf("failed\n");

}
else{
	int n =read(fd,buffer,sizeof(buffer));
	write(1,buffer,n);
		close(fd);
}}
