#!/bin/sh
# Builds hemo and installs it into DIR (default ~/.local/bin).
set -eu
dir=${1:-"$HOME/.local/bin"}
mkdir -p "$dir"
dir=$(cd "$dir" && pwd)
cd "$(dirname "$0")"
blood build --release -o "$dir/hemo"
echo "installed $dir/hemo"
