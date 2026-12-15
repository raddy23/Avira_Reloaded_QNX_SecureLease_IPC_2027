#include <iostream>
#include <thread>
#ifdef __QNXNTO__
#include <sys/neutrino.h>
#include <sys/netmgr.h>
#endif
int main(){unsigned generation=1, token=generation;int expiry=5;bool before=token==generation&&2<expiry; if(6>=expiry)++generation;bool stale=token==generation;bool fresh=generation==2;std::cout<<"initial="<<before<<" stale accepted="<<stale<<" new generation="<<generation<<"\n";return before&&!stale&&fresh?0:1;}
