<h1 align="center">Terreverte World Loading</h1>

<p align="center">A login splash for KDE Plasma 6 inspired by the screen where Minecraft creates a world.</p>

<p align="center">
  <img alt="KDE Plasma 6" src="https://img.shields.io/badge/KDE_Plasma-6-8f9f5c?style=flat-square&logo=kde&logoColor=white">
  <a href="LICENSE"><img alt="License: GPL-3.0" src="https://img.shields.io/badge/license-GPL--3.0-8f9f5c?style=flat-square"></a>
</p>

<p align="center">
  <img src="screenshots/splash.gif" width="720" alt="The chunks of a new world appearing from the center while the number goes up">
</p>

The chunks appear from the center and change color as they are generated, while the number goes up.

## Usage

    git clone https://github.com/ARVV-source/terreverte-world-splash
    cd terreverte-world-splash
    ./install.sh      # install or update, and select it
    ./uninstall.sh    # remove it and go back to the splash of your global theme

To see it without logging out: `ksplashqml terreverte-world-splash --test`

## How it works

- Plasma goes through its first loading stages in an instant, so a splash with one picture per stage looks frozen. Here the animation runs on its own, and closes when the desktop is ready. It does not make the login longer.
- The chunks are drawn live in QML, with the colors of the game.

## Credits

- Based on [Minecraft World Loading KDE Splash](https://github.com/Samsu-F/minecraftworldloading-kde-splash) by Samsu-F (GPLv3). The background comes from there.
- Font: Minecraft Regular by Jacob Debono (JDGraphics Fonts), marked by its author as free for commercial use.

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.

## More from Terreverte

Small pieces for a calm KDE desktop. Each one works on its own.

| | |
|---|---|
| [Style](https://github.com/ARVV-source/terreverte-style) | rounded corners and transparency |
| [Top Bar](https://github.com/ARVV-source/terreverte-top-bar) | active app, clock and system monitor |
| [Dock](https://github.com/ARVV-source/terreverte-dock) | a short dock with a wave |
| [Launcher](https://github.com/ARVV-source/terreverte-launcher) | full-screen app menu |
| [Clock](https://github.com/ARVV-source/terreverte-widget-clock) | big clock and date |
| [Music](https://github.com/ARVV-source/terreverte-widget-music) | what is playing |
| [Resources](https://github.com/ARVV-source/terreverte-widget-resources) | CPU, RAM, GPU and disk in rings |
| [Battery](https://github.com/ARVV-source/terreverte-widget-battery) | charge, time and health |
| [Notes](https://github.com/ARVV-source/terreverte-widget-notes) | quick notes |
| [Comics](https://github.com/ARVV-source/terreverte-widget-comics) | a random comic panel |

License: GPL-3.0-or-later
