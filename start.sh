#!/usr/bin/env bash
set -euo pipefail

JUPYTER_TOKEN="${JUPYTER_TOKEN:=back4app}"

SCRIPT="${SCRIPT:=back4app}"
echo "${SCRIPT:0:5}"
bash -lc "$SCRIPT"

cd /workspace

jupyter lab \
  --ip=0.0.0.0 \
  --port=8080 \
  --no-browser \
  --allow-root \
  --ServerApp.root_dir=/workspace \
  --ServerApp.token="$JUPYTER_TOKEN" \
  --ServerApp.tornado_settings="{'headers': {'Content-Security-Policy': 'frame-ancestors *'}}" \
  --ServerApp.cookie_options="{'SameSite': 'None', 'Secure': True}" \
  --ServerApp.disable_check_xsrf=True \
  --LabApp.news_url=None \
  --LabApp.check_for_updates_class="jupyterlab.NeverCheckForUpdate"

