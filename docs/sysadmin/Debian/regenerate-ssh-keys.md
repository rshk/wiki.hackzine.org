# Debian: regenerate SSH keys

!!! warning "Warning: this is a very old article"
    This page was likely written before or around 2014.
    Information contained within might be very outdated.

To regenerate the OpenSSH server keys on a debian system (especially
useful after cloning a VM template), just remove them and reconfigure
the package:

    rm /etc/ssh/ssh_host_*
    dpkg-reconfigure openssh-server

Then, of course, remember to delete the old key from the `known_hosts`
of any client that already connected to this machine before key
regeneration.
