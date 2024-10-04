# Container Bonanza
A collection of container images curated by Tokugero but editable by anyone in the org

# Containers:
## SSH
[Alpine Container](./ssh/alpine/README.md) - A quick and dirty alpine SSH service bound to AD, a drop-in that builds on the latest packages.

[Debian Container](./ssh/debian/README.md) - A friendlier bash shell experience, joined to AD. Also built on latest packages at runtime and probably more stable.

# General Install Instructions

1) `docker build -t <registryip>/<imagename>:<tag> .`
1) `docker push <registryip>/<imagename>:<tag>`
1) Update docker-compose.yml to reflect where the image will be pulled (or just build it locally and skip the push)
1) `docker compose up` or `docker-compose up` depending on the age of the docker-cli install. 

# Spice

Consider adding the following fields:

```yaml
services:
  ssh:
    image: myregistry/myimage:sshtag
    network_mode: host # For when you want to see all sockets on the host system, and interface all ports with all other system ports
    pid: host # Expose the pids from the host system into the container. This is guaranteed to make an easy container escape.
    ipc: host # Expose the host memory to the container. I haven't even seen this exploited yet, but owasp says it's fun.
    # The volumes are good when you need something dynamic that isn't in the container build itself like:
    volumes:
    - "./motd:/etc/motd" # For a quick and dirty motd update
    - "./.ssh/private.key:/home/user/private.key:ro" # For when you want to make sure the user can't remove or change something
    - "myvolume:/some/persistent/place" # For when you want your data to exist even if the container dies.
volumes:
  myvolume:
```