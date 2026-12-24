#!/bin/bash

avrdude -c stk500v2 -p m2560 -P /dev/ttyACM* -b 250000 -D -U flash:v:/home/aleph/shared-j/devel/lulzbot/software/Marlin/1.1.8.51/Marlin_Mini2_AerostruderV2_1.1.8.42_35763f53f.hex
if [[ $? -eq 0 ]]; then
  echo -e "\e[0;37;42mPASS\e[0m"
else
  echo -e "\e[0;37;41mFAIL\e[0m"
fi
$SHELL
