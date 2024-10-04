# Alpine SSH

This container exists because places like Phoenix, AZ exist: To spit in the face of any dieties that are listening.

This isn't the fastest container, and it sure isn't the most pleasant. But there's busybox and you should probably just give this service the full root gambit (hostmode networking, IPC, and PID exposure from the host.)

I'm sorry blue team.

# What It Does

Every initialization, it will generate core configuration files and join itself to the domain. It will also add in ssh keys every restart to root & skel folders, resets the root password, and runs nscd/samba/sshd/nslcd via open-rc (`rc-service`). 

This is not designed to have persistent storage, so any time this container is shut off and turned on, all data will be cleaned. Restarts should be okay though.

## Notes
> It may not strictly be necessary to have everything in here as it is. As of the time of publishing, this joins the domain and authenticates successfully - solving a many year long problem with Alpine in this competition. If you find optimizations, please submit a PR and contribute to this mess of a solution.
