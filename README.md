# Umbral

A round-based 3v3 arena shooter built on movement. Play with friends or against bots.

## [Download for Windows](https://github.com/Riptide404/umbral/releases/latest/download/umbral-windows.zip)

1. Right-click the zip, choose **Extract All**, then run `umbral.exe`. There is nothing to install.
2. Windows may say "Windows protected your PC" because the game is not signed. Click **More info**, then **Run anyway**. Some antivirus programs may block it for the same reason.
3. Set your name and mouse sensitivity in **Settings**.

## [Download for Linux](https://github.com/Riptide404/umbral/releases/latest/download/umbral-linux.tar.gz)

1. Extract the file, then run `umbral.x86_64` in the `Umbral` folder. There is nothing to install.
2. It needs a 64-bit PC and a graphics driver with Vulkan.

Windows and Linux players can play together, but everyone in a match needs the same version. The version is at the bottom left of the menu. Older versions are on the [Releases page](https://github.com/Riptide404/umbral/releases).

## Playing with friends

Choose **Play with friends**, then join an address you were given or open a lobby on your own PC. To host over the internet, forward UDP port 27960 to your PC.

## Modes

3v3, 2v2, Duel, Against bots, King of the Hill, Survival, Coin Run, President and Titan.

## If it does not start

Update your graphics driver first. If that does not help, open a command prompt in the game folder and run:

    umbral.exe --rendering-method gl_compatibility

On Linux, run this in a terminal instead:

    ./umbral.x86_64 --rendering-method gl_compatibility

Logs are in `%APPDATA%\umbral\logs` on Windows and `~/.local/share/umbral/logs` on Linux.

## Credits

Made with [Godot Engine](https://godotengine.org). The font is Chakra Petch, under the SIL Open Font License. Full notices are in [`licenses`](licenses) and inside the download.
