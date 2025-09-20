#!/bin/bash

CGROUP_NAME="test_oom"

sudo dmesg -C

sudo cgcreate -a $USER -t $USER -g memory,cpu:$CGROUP_NAME

cd /sys/fs/cgroup/$CGROUP_NAME

echo max > memory.high
echo 75M > memory.max
echo max > memory.swap.high
echo 25M > memory.swap.max

echo "330000 1000000" > cpu.max

sudo cgexec -g memory,cpu:$CGROUP_NAME time stress --vm 1 --vm-bytes 100M --cpu 1 --timeout 30s

cat cpu.stat

sudo dmesg | grep -i "killed process"

sudo cgdelete -g memory,cpu:$CGROUP_NAME
