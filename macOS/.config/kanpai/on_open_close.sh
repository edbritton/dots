#!/usr/bin/env sh

set -euo pipefail

before=$(kanpai info windows --count)

sleep 1

case "${1}" in
open)
  echo Opened
  if [[ "$(kanpai info windows --count)" -lt "$before" ]]; then
    exit 0
  fi
  ;;
close)
  echo Closed
  if [[ "$(kanpai info windows --count)" -gt "$before" ]]; then
    exit 0
  fi
  ;;
esac

kanpai autoquit

if [[ "$(kanpai info windows --count --appnames)" == $'1\nYouTube' ]]; then
  kanpai move centre
else
  kanpai action apply --do
fi

if [[ "$(kanpai info windows --count)" -eq 0 ]]; then
  sh ~/.config/kanpai/change_space.sh prev
fi
