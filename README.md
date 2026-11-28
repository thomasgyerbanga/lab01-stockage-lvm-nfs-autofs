# Lab 01 - Stockage : LVM + NFS + AutoFS

## Objectif
Serveur : LVM 500MiB -> /home/export/data
Partage : NFS
Client : AutoFS -> /mnt/nfs/data

## Serveur
- 01-lvm.sh : creation PV, VG, LV
- 02-nfs.sh : export NFS + firewall

## Client
- 03-autofs.sh : montage automatique

## Verification
- server: lvs, exportfs -v, ls /mnt/nfs/data
  
- client: showmount -e 192.168.122.151, ls -lh /home/export/data/alice /home/export/data/debo

## Preuves - Captures

### 1. LVM
[LVM](01-lvm-ok.png)

### 2. NFS
[NFS](02-nfs-ok.png)

### 3. Users
[Users](03-users-ok.png)
