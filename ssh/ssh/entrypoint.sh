#!/bin/bash

echo $DOMAIN_PASSWORD | realm join --unattended -U $DOMAIN_USERNAME $REALM --computer-name $AD_HOSTNAME --install=/
sed -i -e "s/use_fully_qualified_names = True/use_fully_qualified_names = False/g" /etc/sssd/sssd.conf
sed -i -e "s/fallback_homedir = \/home\/%u@%d/fallback_homedir = \/home\/%u/g" /etc/sssd/sssd.conf
service sssd restart

echo "search $DOMAIN" >> /etc/resolv.conf
echo "domain $DOMAIN" >> /etc/resolv.conf

touch /root/.bashrc
echo "unset -v DOMAIN_PASSWORD" >> /root/.bashrc
echo "unset -v ROOT_PASSWORD" >> /root/.bashrc
echo "unset -v ROOT_PUB_KEY" >> /root/.bashrc

service ssh start

echo "SSH is ready, log in with domain or system creds"

sleep infinity