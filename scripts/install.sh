#!/bin/bash


sleep 0.5

fastfetch
sleep 1



echo "Continue to terminal? [y/N]"
read -n 1 -r

if [[ $REPLY =~ ^[Yy]$ ]]; then
    exec bash
else
    echo "Exiting..."
    pkill kitty

fi
