# Dynamic Video Wallpaper

Dynamic Video Wallpaper is a Plasma 6 wallpaper plugin for looping videos on the KDE desktop and lock screen. It is based on [Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn) and focuses on time-of-day video schedules.

## Features

- Play videos as a KDE Plasma wallpaper.
- Use the same Plasma wallpaper configuration surface as other wallpaper plugins.
- Schedule videos by local time of day.
- Use custom start times for two or more videos.
- Use sunrise/sunset mode for two videos: day starts at sunrise, night starts at sunset.
- Choose video positioning and the background fill used when preserving aspect ratio.

## Time-Of-Day Playback

Set **Schedule** to **Custom Times**, then assign each enabled video a 24-hour start time in `HH:MM` format.

Example:

- `08:00` morning video
- `17:00` evening video
- `22:00` night video

At startup, Plasma selects the latest enabled video whose start time is less than or equal to the current local time. If the current time is before the first configured slot, it wraps to the last slot from the previous day. With the example above:

- `08:00` through `16:59` loops the morning video
- `17:00` through `21:59` loops the evening video
- `22:00` through `07:59` loops the night video

The schedule is evaluated in the user's local system timezone and checked while Plasma is running.

## Sunrise And Sunset Playback

Set **Schedule** to **Sunrise and Sunset** and enable exactly two videos.

- The first enabled video is the day video and starts at the configured sunrise time.
- The second enabled video is the night video and starts at the configured sunset time.

Sunrise and sunset are currently editable wall-clock times. Automatic location-based sun times can be added later.

## Install From Source

Install these dependencies or your distribution's equivalents:

```txt
git gcc cmake extra-cmake-modules libplasma qt6-multimedia qt6-multimedia-ffmpeg
```

Then install:

```sh
./install.sh
```

Restart Plasma if the wallpaper type does not appear immediately.

## Package For KDE Store

```sh
./package.sh
```

The generated archive contains the Plasma wallpaper package metadata and QML files.

## Credits

This project is a GPLv2+ derivative of Smart Video Wallpaper Reborn by Luis Bocanegra, Rog131, and adhe.
