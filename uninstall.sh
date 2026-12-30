#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Goes back to the splash of your global theme and removes this one.
set -euo pipefail
id=terreverte-world-splash
if [[ $(kreadconfig6 --file ksplashrc --group KSplash --key Theme) == "$id" ]]; then
  kwriteconfig6 --file ksplashrc --group KSplash --key Theme --delete
fi
kpackagetool6 -t Plasma/LookAndFeel -r "$id"
