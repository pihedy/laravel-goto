#!/bin/sh
# The bootstrap. Its only job is to find /app and step aside.
cd /app || exit 1
exec /app/build/app
