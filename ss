#!/bin/sh
# ss tool.
# deps: flameshot, xclip
r=$((RANDOM %25+15))
varrandom=$(cat /dev/urandom | tr -dc "[:alnum:]" | head -c$r)
sspath=$HOME/Pictures/Screenshots

if [ ! -d "$sspath" ]; then mkdir -p $sspath ; fi

flameshot config --showgelp false  gui --clipboard --path "$sspath/$varrandom.png"
