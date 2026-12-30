#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p pdf
python render.py
