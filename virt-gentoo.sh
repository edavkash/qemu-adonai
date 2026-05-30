#!/bin/bash

qcowfile="gentoo.qcow2"

if [ -f "$qcowfile" ];then
    printf "%s\n" "[+] file exist"
    printf "%s\n" "[+] skipping generating disk file"
else
    printf "%s\n" "[-] file not found"
    printf "%s\n" "generating file"
    qemu-img create -f qcow2 gentoo.qcow2 20G
fi

qemu-system-x86_64 \
    -enable-kvm \
    -m 2G \
    -boot order=d \
    -display gtk,gl=on \
    -device virtio-vga \
    -device virtio-keyboard \
    -device virtio-mouse \
    -netdev user,id=net0 \
    -device virtio-net-pci,netdev=net0 \
    -cdrom distro/gentoo-distro.iso \
    -drive file=gentoo.qcow2,format=qcow2
