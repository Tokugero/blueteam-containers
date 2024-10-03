# AD Joinable SSH
It's a pain in the butt to join some linux systems to AD. This is an SSH container that joins itself to the domain.

## Example run command
```
docker run -d --restart unless-stopped --network host --pid host --ipc host -e DOMAIN_PASSWORD=teampass -e DOMAIN_USERNAME=teamuser -e REALM=adrealm_uppercase -e DOMAIN=addomain_lowercase -e AD_HOSTNAME=whateveryouwantthistobeinAD_under15chars myregistry/ssh
```
This assumes the host is using the ip of the domain controller as its nslookup. It will also give the user a debian bash shell, so mount a custom .bashrc with all your dreams in /etc/skel as it will be copied into any AD user that signs in here and be mindful if you really want this to be something more rugged like hannah-montana-linux. 