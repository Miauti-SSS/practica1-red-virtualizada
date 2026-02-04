#!/bin/bash
echo "------------------------"
echo "DIAGNOSTICP ROCKY LINUX"
echo "------------------------"
echo "Nombre del Host: $(hostname)"
IP=$(ip addr show enp0s8 | grep "inet" | awk '{print $2} | cut -d/ -f1)
echo "ip actual de enp0s8: $IP"
echo " "
df -h --total
echo "------------------------"