# Accessing Java classes via pyjnius

!!! warning "Warning: this is a very old article"
    This page was likely written before or around 2014.
    Information contained within might be very outdated.

Some notes about using [pyjnius](https://github.com/kivy/pyjnius) to
access Java libraries from Python.

~~Have a look at [this post on my blog](http://www.hackzine.org/using-apache-tika-from-python-with-jnius.html)
for more information on what I did with it.~~

## Installing pyjnius

Pretty straight-forward:

    pip install cython
    pip install git+git://github.com/kivy/pyjnius.git

## Importing classes

Just use `autoclass()` to import java classes inside Python:

``` python
from jnius import autoclass
Tika = autoclass('org.apache.tika.Tika')
Metadata = autoclass('org.apache.tika.metadata.Metadata')
FileInputStream = autoclass('java.io.FileInputStream')
```

And then use them right away:

``` python
tika = Tika()
meta = Metadata()
text = tika.parseToString(FileInputStream(filename), meta)
```

!!! warning
    I'm currently experiencing memory leaks when using Tika like that..
    I'm currently debugging the thing, but maybe I missed something related
    to garbage collection..
