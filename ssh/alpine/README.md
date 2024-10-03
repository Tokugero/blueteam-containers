TODO:
auto join script
1) update /etc/hosts
1) update /etc/resolv.conf
1) update any refrence to ALIEN.MOON.MINE as appropriate
1) mount overrides as appropriate
1) echo "password" | net ads join -S <realm> -U Administrator
1) rc-status # init the init
1) rc-service nscd start
1) rc-service samba start
1) rc-service sshd start
1) test - `id administrator` `getent passwd administrator`