FROM debian:bookworm-slim

USER root:root

RUN apt-get update && apt-get install -y\
    adcli \
    curl \
    libnss-sss \
    libpam-sss \
    oddjob \
    oddjob-mkhomedir \
    openssh-server \
    packagekit \
    realmd \
    samba-common-bin \
    sssd \
    sssd-tools \
    vim \
    whois \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN sed -i -e "s/-f//g" /etc/default/sssd

COPY ./ssh/entrypoint.sh /entrypoint.sh
COPY ./ssh/etc/pam.d/common-session /etc/pam.d/common-session
COPY ./ssh/etc/krb5.conf /etc/krb5.conf

CMD ["/bin/sh", "-c", "/entrypoint.sh"]
