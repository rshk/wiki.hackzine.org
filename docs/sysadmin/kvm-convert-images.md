# KVM: Convert disk images

!!! warning "Warning: this is a very old article"
    This page was likely written before or around 2014.
    Information contained within might be very outdated.

Export image from virtualbox:

``` shell
VBoxManage clonehd my-disk.vdi my-disk.img --format raw
```

Convert raw image to qcow2:

``` shell
qemu-img convert -f raw my-disk.img -O qcow2 my-disk.qcow2
```
