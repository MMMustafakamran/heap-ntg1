#!/usr/bin/env bash
# CI only: runner prep before start-all.sh. Called by the generated .github/workflows/daily.yml.
# The doc's main.py hardcodes workspaces=["/srv/agents/w1"]; /srv needs root on Linux.
# Created here so the published code runs unchanged (FINDINGS minor note).
sudo mkdir -p /srv/agents/w1 && sudo chown -R "$USER" /srv/agents
