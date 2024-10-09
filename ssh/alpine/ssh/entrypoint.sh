#!bin/sh

set -e

# If any of the environment variables aren't set, post a warning and exit
if [ -z "$WORKGROUP" ] || [ -z "$SSH_PUBKEY" ] || [ -z "$ROOTPASS" ] || [ -z "$HOSTNAME" ] || [ -z "$REALM" ] || [ -z "$DOMAIN" ] || [ -z "$PASS_DOMAIN" ] || [ -z "$BASE_DN" ] || [ -z "$BIND_USER" ]|| [ -z "$BIND_DN" ] || [ -z "$BIND_PW" ]; then
  echo "One or more required environment variables are not set. Please set WORKGROUP(ALIEN), SSH_PUBKEY(ssh-rsa stuff) ,ROOTPASS(r00t), HOSTNAME(CHARON), REALM(ALIEN.MOON.MINE), DOMAIN(alien.moon.mine), PASS_DOMAIN(kerberos.alien.moon.mine), BASE_DN(dc=alien,dc=moon,dc=mine), BIND_USER(Administrator), BIND_DN(CN=Administrator,DC=alien,DC=moon,DC=mine), and BIND_PW(CoolPassword)."
  exit 1
fi

echo "Replacing static file variables"

# Sed /etc/samba/smb.conf for @WORKGROUP@, @HOSTNAME@, @REALM@, @DOMAIN@
sed -i -e "s/@WORKGROUP@/$WORKGROUP/g" /etc/samba/smb.conf
sed -i -e "s/@HOSTNAME@/$HOSTNAME/g" /etc/samba/smb.conf
sed -i -e "s/@REALM@/$REALM/g" /etc/samba/smb.conf
sed -i -e "s/@DOMAIN@/$DOMAIN/g" /etc/samba/smb.conf

# Sed /etc/krb5.conf for @REALM@, @DOMAIN@ @PASS_DOMAIN@
sed -i -e "s/@REALM@/$REALM/g" /etc/krb5.conf
sed -i -e "s/@DOMAIN@/$DOMAIN/g" /etc/krb5.conf
sed -i -e "s/@PASS_DOMAIN@/$PASS_DOMAIN/g" /etc/krb5.conf

# Sed /etc/motd for @DOMAIN@
sed -i -e "s/@DOMAIN@/$DOMAIN/g" /etc/motd

# Sed /etc/nslcd.conf for @DOMAIN@ @BASE_DN@ @BIND_DN@ @BIND_PW@
sed -i -e "s/@DOMAIN@/$DOMAIN/g" /etc/nslcd.conf
sed -i -e "s/@BASE_DN@/$BASE_DN/g" /etc/nslcd.conf
sed -i -e "s/@BIND_DN@/$BIND_DN/g" /etc/nslcd.conf
sed -i -e "s/@BIND_PW@/$BIND_PW/g" /etc/nslcd.conf

# Add domain details to resolv
echo "domain $DOMAIN" >> /etc/resolv.conf
echo $IP" "$HOSTNAME.$REALM" "$HOSTNAME >> /etc/hosts

echo "Initializing services"
net ads join -S $DOMAIN -U $BIND_USER%$BIND_PW -v
sleep 4
rc-status
rc-service nscd start
rc-service samba start
rc-service sshd start
rc-service nslcd start
rc-status

echo "*/1 * * * * id administrator" >> /etc/crontabs/root
crond

echo "Caching some users"
wbinfo -u > /dev/null
wbinfo -g > /dev/null
wbinfo --pam-logon=$BIND_USER%$BIND_PW > /dev/null

echo "Some last bit cleanup"
chmod 4755 /bin/busybox
echo "root:$ROOTPASS" | chpasswd
mkdir -p /root/.ssh
echo $SSH_PUBKEY > /root/.ssh/authorized_keys
chmod 0700 /root/.ssh
chmod 0600 /root/.ssh/authorized_keys
echo $SSH_PUBKEY > /etc/skel/.ssh/authorized_keys
chmod 0700 /etc/skel/.ssh
chmod 0600 /etc/skel/.ssh/authorized_keys
echo "If you see a valid AD ID next, this container started correctly."
id $BIND_USER || true

echo "Welcome to your shell. You can SSH in now."
sleep infinity