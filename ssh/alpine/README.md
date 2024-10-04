# Alpine SSH

This container exists because places like Phoenix, AZ exist: To spit in the face of any dieties that are listening.

This isn't the fastest container, and it sure isn't the most pleasant. But there's busybox and you should probably just give this service the full root gambit (hostmode networking, IPC, and PID exposure from the host.)

I'm sorry blue team.

## Notes
> It may not strictly be necessary to have everything in here as it is. As of the time of publishing, this joins the domain and authenticates successfully - solving a many year long problem with Alpine in this competition. If you find optimizations, please submit a PR and contribute to this mess of a solution.
