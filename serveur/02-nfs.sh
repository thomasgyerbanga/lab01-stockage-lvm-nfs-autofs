#!/bin/bash
sudo dnf install -y nfs-utils
echo "/home/export/data *(rw,sync,no_root_squash)" > /etc/exports
exportfs -rv
firewall-cmd --permanent --add-service=nfs --add-service=mountd --add-service=rpc-bind
firewall-cmd --reload
systemctl enable --now nfs-server
systemctl enable --now rpc-bind
exportfs -v

