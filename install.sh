#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Installs or updates the splash and selects it. Safe to run several times.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
id=terreverte-world-splash
if kpackagetool6 -t Plasma/LookAndFeel -s "$id" >/dev/null 2>&1; then
  kpackagetool6 -t Plasma/LookAndFeel -u package
else
  kpackagetool6 -t Plasma/LookAndFeel -i package
fi
kwriteconfig6 --file ksplashrc --group KSplash --key Engine KSplashQML
kwriteconfig6 --file ksplashrc --group KSplash --key Theme "$id"
echo "Ready for your next login. To see it now: ksplashqml $id --test"
