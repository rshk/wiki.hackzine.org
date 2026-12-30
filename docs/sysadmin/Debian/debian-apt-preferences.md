# Debian: apt preferences

!!! warning "Warning: this is a very old article"
    This page was likely written before or around 2014.
    Information contained within might be very outdated.

## Install some packages from testing

From: <http://stackoverflow.com/questions/512906>

Add the following to `/etc/apt/preferences`:

``` yaml
Package: *
Pin: release a=testing
Pin-Priority: 200
```


`200` means that new packages in testing still override local packages
that are not in stable (local is always `100`), but not ones that are in
the stable repo as well.

To install packages from testing:

``` shell
apt-get install -t testing <some_package>
```
