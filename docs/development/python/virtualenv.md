# Virtualenv hacks

!!! warning "Warning: this is a very old article"
    This page was likely written before or around 2014.
    Information contained within might be very outdated.

## virtualenvwrapper - custom color prompt prefix

When using virtualenvwrapper, to get custom color prompt prefix:

File: `~/.virtualenvs/postactivate`:

``` bash
PS1="\[\e[1;33;45m\] (`basename \"$VIRTUAL_ENV\"`) \[\e[0m\]$_OLD_VIRTUAL_PS1"
```

To disable virtualenv prompt change (useful when using a custom prompt
that already handles display of virtualenv information):

    VIRTUAL_ENV_DISABLE_PROMPT=1

## Install Node.js packages in virtualenv

File: `~/.virtualenvs/postactivate`:

``` bash
## node.js packages
export npm_config_prefix=$VIRTUAL_ENV
```

## Install ruby gems in virtualenv

File: `~/.virtualenvs/postactivate`:

``` bash
## ruby gems
export GEM_HOME=$VIRTUAL_ENV
export GEM_PATH=""
```
