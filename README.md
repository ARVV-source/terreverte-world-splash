# Terreverte World Loading

A login splash for KDE Plasma 6 inspired by the screen where Minecraft creates a world: the chunks appear from the center and change color as they are generated, while the number goes up.

![The chunks of a new world at 44%](package/contents/previews/splash.png)

## Usage

    ./install.sh      # install or update, and select it
    ./uninstall.sh    # remove it and go back to the splash of your global theme

To see it without logging out: `ksplashqml terreverte-world-splash --test`

## How it works

- Plasma goes through its first loading stages in an instant, so a splash with one picture per stage looks frozen. Here the animation runs on its own, and closes when the desktop is ready. It does not make the login longer.
- Everything is drawn from code: the chunks and the numbers in QML, and the soil with `tools/make-background.py`. No files from the game, and no fonts.

## Credits

Inspired by [Minecraft World Loading KDE Splash](https://github.com/Samsu-F/minecraftworldloading-kde-splash) by Samsu-F.

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.

License: GPL-3.0-or-later
