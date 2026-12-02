#!/bin/bash
# Killercoda background setup: install deps + clone the public labs repo.
export DEBIAN_FRONTEND=noninteractive
{
  apt-get update -y
  apt-get install -y python3 python3-pip git curl
  pip3 install --quiet flask defusedxml lxml markupsafe
  cd /root
  [ -d cobra-redteam-labs ] || git clone --depth 1 https://github.com/Jakkxbt/cobra-redteam-labs.git
} >/var/log/cobra-setup.log 2>&1
echo "ready" > /tmp/cobra-ready
