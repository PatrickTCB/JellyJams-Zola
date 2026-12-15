#!/bin/bash
URL=$(curl https://api.altstore.io/adps/$1 | jq '.downloadURL' | tr -d '"')
wget -O JellyJams.zip $URL