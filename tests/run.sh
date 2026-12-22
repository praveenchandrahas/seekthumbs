#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
# The tests start seekthumbs as a subprocess; with the real HOME it would read the user's own config.ini (a debrid
# WebDAV address with its login) and send requests for the test films to it. Give every run an empty home of its own.
T_HOME=$(mktemp -d); trap 'rm -rf "$T_HOME"' EXIT; export HOME="$T_HOME"
python3 -m py_compile ../seekthumbs.py ../seekthumbs_web.py ../realdebrid.py ../live.py ../tools/live-check.py
python3 test_seekthumbs.py
python3 test_web.py
python3 test_realdebrid.py
python3 test_live.py
