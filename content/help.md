+++
title = "Help"
description = "Info on setting up and troubleshooting Jelly Jams."
+++

## What you need

A [Jellyfin](https://jellyfin.org/) server with a music library — the app is
built against the Jellyfin 12 API. Get Jelly Jams on the
[App Store](https://apps.apple.com/us/app/jelly-jams-music/id6804514014)
(iOS, iPadOS, tvOS) or from
[GitHub releases](https://github.com/PatrickTCB/JellyJams/releases) (macOS).

## Connecting to Jellyfin

Enter your server's address in the app (e.g. `http://192.168.1.10:8096` or `https://jellyfin.example.ca`) and
approve the Quick Connect code it shows you on your Jellyfin server. Quick
Connect must be enabled there (Dashboard → General). Nothing you enter leaves
your network.

## The optional backend

The [Jelly Jams Backend](https://github.com/PatrickTCB/JellyJamsBackend) adds
AI mixtapes, Jelly Jams Radio, personal bans, an infinite queue, and lyric
search. It runs in Docker next to your Jellyfin server; the
[backend README](https://github.com/PatrickTCB/JellyJamsBackend#setup) walks
through setup. Install the Playback Reporting plugin first, and expect the
initial library analysis to take hours or days.

## Connecting the backend

In the app: Settings → *Jelly Jams Backend*, enter the backend address, save,
then approve the Quick Connect code on your Jellyfin server. If the app runs
on a different device than the backend, set `REST_IP` in the backend's `.env`
to your server's LAN IP — by default it only listens on loopback.

## Updates

macOS builds update themselves via [Sparkle](https://sparkle-project.org/);
the GitHub release is the cutting edge, the App Store build is a little slower because of the way App Review works. iOS and tvOS update through the App Store.

## Something wrong?

- **App can't reach the backend:** `REST_IP` is probably still `127.0.0.1`.
- **Registration stuck:** Quick Connect must be enabled on Jellyfin, and
  codes expire after ~10 minutes.
- **Nothing smart yet:** AudioMuse analysis and clustering must finish first.
- **Songs missing from lyrics search:** The lyrics come from your Jellyfin server, so make sure LrcLib Lyrics plugin is active. After initial activation, it might take time for Jellyfin to get all the lyrics for your library. But once they're in Jellyfin, they'll be indexed by the Jelly Jams Backend.

More in the
[backend troubleshooting list](https://github.com/PatrickTCB/JellyJamsBackend#troubleshooting);
app bugs belong in [GitHub issues](https://github.com/PatrickTCB/JellyJams/issues).