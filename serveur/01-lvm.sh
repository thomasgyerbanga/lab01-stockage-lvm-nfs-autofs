#!/bin/bash
sudo pvcreate /dev/vdb2 /dev/vdc3
vgcreate vg-stock /dev/vdb2 /dev/vdc3
lvcreate -L 500MiB -n lv-data vg-stock
mkfs.xfs /dev/vg-stock/lv-data    
mkdir -p /home/export/data
mount /dev/vg-stock/lv-data /home/export/data
echo "/dev/vg-stock/lv-data /home/export/data xfs defaults 0 0" >> /etc/fstab
lvs
df -h | grep data

