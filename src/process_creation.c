#include <stdio.h>
#include <unistd.h>
int main(){
pid_t pid = fork();
if (pid == 0) { 
printf("This is the child process. PID: %d\n", getpid());
}
else {
printf("Fork failed \n");
}
return 0;
}
