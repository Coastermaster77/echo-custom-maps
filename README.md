# Echo VR custom maps

Custom maps for Echo VR on PC and Quest, with an installer.

## Install

1. Download this repository (green **Code** button, **Download ZIP**) and unzip it.
2. Double-click **Get Custom Maps.bat**. It downloads the maps (about 3 GB), unpacks them and starts the installer.
3. In the installer tick the maps you want (you can tick them all) and press Install. Close Echo VR first.

When there is a new map or an update, the installer asks **Update now?** as it opens. Say yes, then press **Install**.

## Quest: install (no PC, no cable)

**Before you start:** Echo VR must already be on your headset, installed with the EchoVR installer app, and you must have started it at least once.

### Get the app
1. Put the headset on and open **Browser**.
2. Go to `github.com/Coastermaster77/echo-custom-maps/releases/tag/quest-maps`
3. Scroll down to **Assets** and press **EchoCustomMaps.apk**. (If you cannot see it, press **Show all assets**.)
4. When the download finishes, open the **Files** app and find `EchoCustomMaps.apk`. Press the **⋯** next to it, choose **Open with**, then **Package installer**, and press **Install**. If the headset asks you to allow installing from this source, allow it, then try again.

### Set it up (first time only)
5. Close Echo VR.
6. Open **Echo Custom Maps** (see "Finding the app later").
7. Press **Allow access**. Switch **All files access** on for Echo Custom Maps, then press Back.
8. Wait for the list of maps to appear.
9. Press **Set up Echo for custom maps (needed once)** and wait about a minute.
10. A box appears: press **Update** (or **Install**). If it asks you to allow this app to install apps, switch that on, press Back, and press the set-up button again.
11. The app says **Echo is set up**.

### Get maps
12. Tick the maps you want. Ticking a group heading ticks the whole group.
13. Press **Apply** and wait for **Done**.
14. Start Echo VR and join the match. A map appears when the server starts it. Everyone in the match needs it.

### Finding the app later
Open the **Library** on your headset and choose the **Unknown Sources** filter. The app is called **Echo Custom Maps**.

### Changing maps
Close Echo VR, open the app, tick or untick, press **Apply**, then start Echo.

### Removing it
Open the app and press **Put the original Echo back**, then **Update** or **Install**.

### Updates
When there is a new mod or a changed map, open the app: it shows **UPDATE**. Press it, then **Update** in the box that appears. If you installed this app before 28 December, download it again from this page once.

Racing maps include their checkpoints and laps, a helmet display, and seeing players who are far away. While it is set up, Echo's own updates are switched off. Not every map is tested, and some maps' extra game features are not included.

Quest custom maps use code from [EVR-Runtime](https://github.com/echo-vrce/EVR-Runtime), made by many contributors. The runtime files in that release are EVR-Runtime 1.0.7, changed to add custom maps. Its LICENSE and NOTICE are attached to the release.

## Known limits

- The game has a size limit for custom maps (about 2.1 GB). The installer shows how much of it your ticked maps use and will not let you go over; untick one to make room for another.
- Some servers do not count goals on custom maps.

## Credits

Created by Coastermaster77.

With sincere thanks to:

- **Sprockee**, for providing all of the ReVault game data.
- **He_is_the_cat**, for developing the texture editor and the Blender exporter, and for building and running the server that ties everything together.
- **Paronym** and **Nebula**, for their testing, which was essential in getting everything to function.
- **nmdurkee**, for [Personal Disc Everywhere](https://github.com/nmdurkee/EchoVR-Personal-Disc-Everywhere), included with the PC goalie trainer.

The same acknowledgements appear under the Credits button in the installer.
