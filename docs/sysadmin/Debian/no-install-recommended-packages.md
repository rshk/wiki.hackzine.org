# Debian: prevent installation of recommended packages

!!! warning "Warning: this is a very old article"
    This page was likely written before or around 2014.
    Information contained within might be very outdated.

To prevent apt from suggesting/installing recommended packages add this
to `/etc/apt/apt.conf`:

    APT::Install-Recommends "false";
    APT::Install-Suggests "false";
