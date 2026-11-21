#!/bin/sh

ten_percent=6554

if [ "$(brightnessctl get)" -lt "$ten_percent" ]; then
  brightnessctl -s
else
  brightnessctl -s && brightnessctl set "$ten_percent"
fi
