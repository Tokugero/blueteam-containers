#!/bin/bash

echo $DOMAIN_PASSWORD | realm join --unattended -U $DOMAIN_USERNAME $REALM --computer-name $AD_HOSTNAME --install=/ -v
sed -i -e "s/use_fully_qualified_names = True/use_fully_qualified_names = False/g" /etc/sssd/sssd.conf
sed -i -e "s/fallback_homedir = \/home\/%u@%d/fallback_homedir = \/home\/%u/g" /etc/sssd/sssd.conf
echo "ad_hostname=$AD_HOSTNAME.$REALM" >> /etc/sssd/sssd.conf

service sssd restart

echo "root:$ROOT_PASSWORD" | chpasswd
mkdir -p /root/.ssh
mkdir -p /etc/skel/.ssh
echo $ROOT_PUB_KEY > /root/.ssh/authorized_keys
chmod 0700 /root/.ssh
chmod 0600 /root/.ssh/authorized_keys
echo $ROOT_PUB_KEY > /etc/skel/.ssh/authorized_keys
chmod 0700 /etc/skel/.ssh
chmod 0600 /etc/skel/.ssh/authorized_keys

touch /root/.bashrc
echo "unset -v DOMAIN_PASSWORD" >> /root/.bashrc
echo "unset -v ROOT_PASSWORD" >> /root/.bashrc
echo "unset -v ROOT_PUB_KEY" >> /root/.bashrc

service ssh start

echo "SSH is ready, log in with domain or system creds"

sleep infinity