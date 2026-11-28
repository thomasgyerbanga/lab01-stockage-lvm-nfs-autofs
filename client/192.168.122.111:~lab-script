#!/bin/bash
sudo dnf install -y autofs nfs-utils
showmout -e 192.168.122.151
echo "/home/export/data /etc/auto.misc" >> /etc/auto.master

# * = n'importe quel user, & = le nom tape par l'user
echo "* -fstype=nfs,rw,sync 192.168.122.151:/home/export/data/&" > /etc/auto.misc

systemctl enable --now autofs
# Test : n'importe quel user peut se connecter
ls /mnt/nfs/alice
ls /mnt/nfs/debo
