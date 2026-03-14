#!/bin/sh

rm -rf /config/.openclaw/browser/openclaw/user-data/SingletonLock
sudo -u abc nohup openclaw gateway > /tmp/openclaw_gateway.log 2>&1 &