#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""device-send.py 'SEQUENCE' - one line to `npm run device -- serve`, its reply printed (macOS nc hangs up before it).

MODWERK_DEV_SOCKET is a Unix path (default /tmp/modwerk-dev.sock) or a TCP port as digits (127.0.0.1),
matching the bridge and serve --share."""
import os, socket, sys

path = os.environ.get('MODWERK_DEV_SOCKET', '/tmp/modwerk-dev.sock')
if path.isdigit():
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    s.connect(('127.0.0.1', int(path)))
else:
    s = socket.socket(socket.AF_UNIX)
    s.connect(path)
s.sendall((' '.join(sys.argv[1:]) + '\n').encode())
sys.stdout.write(s.makefile().read())
