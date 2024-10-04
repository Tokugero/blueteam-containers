# AD Joinable SSH

It's a pain in the butt to join some linux systems to AD. This is an SSH container that joins itself to the domain.

This is a more user friendly SSH container meant to be a simple and quick setup while the rest of the system is built. If you're up against a deadline, throw this bad thing on your system and you're off to the races.

# What It Does

Immediately joins AD via realm/sssd, updates the sssd configuration, then starts the sssd managed suite to connect SSH with AD auth.

It also copiies in keyfiles to root & skel folders.

This was not designed with persistent storage in mind, so any off/on functionality will clear fault & stored data. Restarts should be okay.