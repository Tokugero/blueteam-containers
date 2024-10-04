# SSH Containers

This is a collection of SSH containers that were made to be easy to port and modify to fit a scenario. The original purpose is to be a drop in SSH <> AD bound service to permit Wasabi approved SSH sessions on the unholiest of systems, so long as they run a compliant CRI (containerd/docker/etc).

Either take the embedded docker-compose.yml files as is, or modify the structure to fit your particular needs before building and pushing the containers wherever you see fit. These only work with some form of AD available.