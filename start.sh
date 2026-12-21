#!/bin/sh
mkdir -p ~/.ssh
echo "$SSH_PRIVATE_KEY" > ~/.ssh/id_ed25519
chmod 600 ~/.ssh/id_ed25519

autossh -M 0 \
  -o "StrictHostKeyChecking=no" \
  -o "ServerAliveInterval 60" \
  -o "ServerAliveCountMax 3" \
  -i ~/.ssh/id_ed25519 \
  $PRIZED_USER@$PRIZED_HOST \
  "while true; do sleep 60; done"
