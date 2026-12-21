#!/bin/bash
# Revert all lab VMs to a snapshot (default: lab-ready) and start them.
# Usage: ./labreset.sh [snapshot-name]
SNAP="${1:-lab-ready}"
VMS="ansible-control node1 node2 node3"
for v in $VMS; do
  virsh -c qemu:///system snapshot-revert "$v" "$SNAP" || exit 1
done
for v in $VMS; do
  virsh -c qemu:///system start "$v"
done
