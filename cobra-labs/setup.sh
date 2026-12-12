#!/bin/bash
# Killercoda background setup: install deps + clone the public labs repo.
# Writes /tmp/cobra-ready ONLY once Flask actually imports, so the shell's
# `while [ ! -f /tmp/cobra-ready ]` wait can't pass on a failed install.
export DEBIAN_FRONTEND=noninteractive
LOG=/var/log/cobra-setup.log
{
  echo "[*] $(date) cobra-labs setup starting"
  apt-get update -y
  apt-get install -y python3 python3-pip git curl
  # Prefer distro packages: no PEP-668 "externally-managed" refusal, and they
  # land on the system python3 so the documented `python3 vulnerable.py` works.
  apt-get install -y python3-flask python3-defusedxml python3-lxml python3-markupsafe || true
  # Backfill anything still missing via pip (modern images need the override).
  if ! python3 -c "import flask, defusedxml, lxml, markupsafe" 2>/dev/null; then
    pip3 install --break-system-packages --quiet flask defusedxml lxml markupsafe \
      || pip3 install --quiet flask defusedxml lxml markupsafe
  fi
  cd /root
  [ -d cobra-redteam-labs ] || git clone --depth 1 https://github.com/Jakkxbt/cobra-redteam-labs.git
  echo "[*] $(date) install block finished"
} >"$LOG" 2>&1

# Signal ready ONLY if the deps truly import; otherwise signal failure loudly.
if python3 -c "import flask, defusedxml, lxml, markupsafe" >>"$LOG" 2>&1; then
  echo "ready" > /tmp/cobra-ready
else
  echo "setup FAILED — run: cat $LOG" > /tmp/cobra-failed
  tail -n 25 "$LOG" > /tmp/cobra-setup.tail 2>/dev/null
fi
