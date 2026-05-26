#!/usr/bin/env bash
set -e

# Render يحدد المنفذ عبر متغير PORT
PORT="${PORT:-80}"
if grep -q '^Listen ' /etc/apache2/ports.conf; then
    sed -i "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
else
    echo "Listen ${PORT}" >> /etc/apache2/ports.conf
fi

exec "$@"
