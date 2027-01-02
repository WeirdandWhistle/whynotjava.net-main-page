#!/bin/bash

sudo echo "//" > defaults/pref/autoconfig.js
sudo echo 'pref("general.config.filename", "mozilla.cfg");'; > defaults/pref/autoconfig.js
sudo echo 'pref("general.config.obscure_value", 0);'; > defaults/pref/autoconfig.js

sudo cat defaults/pref/autoconfig.js

sudo echo '//'; > mozilla.cfg
sudo echo 'unlockPref("browser.nova.enabled");'; > mozilla.cfg

sudo cat mozilla.cfg

echo "Now you can toggle browser.nova.enabled in about:config"