# Start from alpine as buildbusybox
FROM alpine AS buildbusybox
# Build busybox with pam support
RUN apk update && apk add git gcc musl-dev make linux-headers linux-pam-dev

RUN git clone https://github.com/mirror/busybox.git && \
    cd busybox && \
    make defconfig && \
    sed -i 's/# CONFIG_PAM is not set/CONFIG_PAM=y/' .config && \
    make && \
    make install

# Start from alpine
FROM alpine
# Install nss-pam-ldapd and pam-krb5
RUN apk update && apk add --no-cache \
    dcron \
    heimdal \
    linux-pam \
    musl-nscd \
    nss-pam-ldapd \
    openrc \
    openssh-server-krb5 \
    pam-krb5 \
    pam-winbind \
    samba \
    samba-libnss-winbind \
    samba-winbind \
    samba-winbind-clients \
    --repository=http://dl-cdn.alpinelinux.org/alpine/edge/testing/

    # Prepare openrc to manage the annoying bits
RUN mkdir -p /run/openrc && touch /run/openrc/softlevel && \
    # Link the special version fo sshd
    ln -s /usr/sbin/sshd.krb5 /usr/sbin/sshd && \
    # Initiate samba db directory
    mkdir -p /var/lib/samba/private && \
    # bad ideas here, set suid for busybox so users can `su root`
    chmod 4755 /bin/busybox

#Copy busybox and openssh from buildbusybox and buildssh
COPY --from=buildbusybox /bin/busybox /bin/busybox
COPY ./ssh/etc/conf.d/samba /etc/conf.d/samba
COPY ./ssh/etc/krb5.conf /etc/krb5.conf
COPY ./ssh/etc/motd /etc/motd
COPY ./ssh/etc/nslcd.conf /etc/nslcd.conf
COPY ./ssh/etc/nsswitch.conf /etc/nsswitch.conf
COPY ./ssh/etc/pam.d/base-account /etc/pam.d/base-account
COPY ./ssh/etc/pam.d/base-auth /etc/pam.d/base-auth
COPY ./ssh/etc/pam.d/base-password /etc/pam.d/base-password
COPY ./ssh/etc/pam.d/base-session /etc/pam.d/base-session
COPY ./ssh/etc/pam.d/base-session-noninteractive /etc/pam.d/base-session-noninteractive
COPY ./ssh/etc/samba/smb.conf /etc/samba/smb.conf
COPY ./ssh/etc/skel /etc/skel
COPY ./ssh/etc/ssh/sshd_config.d/sshd_config.conf /etc/ssh/sshd_config.d/sshd_config.conf
COPY ./ssh/entrypoint.sh /entrypoint.sh

RUN chmod 0600 /etc/nslcd.conf

CMD ["/entrypoint.sh"]
