+++
title = "Features"
description = "A detailed look at the features offered"
+++

## Out of the Box

My goal is to make Jelly Jams the best Jellyfin music client out there out of the box. I use this app all day, every day, and want to make it a good experience for me and everyone who uses it.

While I have an optional backend/sidecar service it is truly optional. All the best features of Jelly Jams work with a normal Jellyfin server right out of the box.

{% <smallFeature title="Jelly Jams Remote" platforms="macOS, iOS, iPadOS, tvOS"> %}
Use Jelly Jams on one device to control Jelly Jams on any other. AirPlay sends your device audio from one place to another, while Jelly Jams lets you control what's already playing from there.

It also integrates seamlessly with [Handoff](https://support.apple.com/en-us/102426) so you can be playing music on your iPhone, walk over to your Mac and with one tap the music picks up there right where you left off. You can then use Jelly Jams Remote button to continue controlling the playback session exactly as if it were on your device, but with the audio coming out of your Mac. All while your phone remains available for calls, or any other task that might be annoying to do if you were AirPlaying music out of it.

When you're done listening on your laptop or want to move the session to some other device like an iPad, or Apple TV then you just have to start controlling playback from that device and click "Move playback session here". Or, use Handoff if the device is an iPad, iPhone, or Mac.
{% </smallFeature> %}

{% <smallFeature title="Downloads and Offline Mode" platforms="macOS, iOS, iPadOS"> %}
Download your music and listen to it offline. The app prioritizes downloaded audio whenever it exists in order to save bandwidth, and when there's no connection with the server it jumps straight to your download section for you.
{% </smallFeature> %}

{% <smallFeature title="Lyrics" platforms="macOS, iOS, iPadOS, tvOS"> %}
Full support for Jellyfin lyrics, including timestamp based highlights.
{% </smallFeature> %}

{% <smallFeature title="Context Menus Everywhere" platforms="macOS, iOS, iPadOS, tvOS"> %}
Do more with each item via long press/right click.
{% </smallFeature> %}

{% <smallFeature title="Pinned Items" platforms="macOS, iOS, iPadOS, tvOS"> %}
Pin up to 5 of your favourite items directly to the home screen.
{% </smallFeature> %}

{% <smallFeature title="Expanded Artist Pages" platforms="macOS, iOS, iPadOS, tvOS"> %}
Show all of an artist's albums just like Jellyfin, but Jelly Jams also adds the individual songs an artist has on compilation CDs in your library.
{% </smallFeature> %}

{% <smallFeature title="Instant Mix" platforms="macOS, iOS, iPadOS, tvOS"> %}
Start an instant mix from any song, album, artist, or playlist!
{% </smallFeature> %}

{% <smallFeature title="Siri Support" platforms="iOS, iPadOS, tvOS"> %}
With or without Apple Intelligence / Siri AI you should be able to ask for any song, artist, album, or playlist and get it. You can also choose what the app does in response to the generic "Hey Siri, play some music using Jelly Jams" phrase.
{% </smallFeature> %}

{% <smallFeature title="CarPlay" platforms="iOS"> %}
CarPlay support with easy access to your pins.
{% </smallFeature> %}

## With the Jelly Jams Backend

There are some things that I want my music app to do that Jellyfin doesn't do, and might actually be a poor fit for the project so I can't just submit a pull request to Jellyfin in order to add it. 

That's where the Jelly Jams Backend comes in. It leverages the excellent <a href="https://github.com/NeptuneHub/AudioMuse-AI" target="_blank">AudioMuse-AI</a> project to provide some enhancements that bring Jelly Jams + Jellyfin closer to the experience of paid services like Apple Music or Spotify. Without costing you any money or privacy.

{% <smallFeature title="Mixtapes" platforms="macOS, iOS, iPadOS, tvOS"> %}
Automatically generate playlists, called Mixtapes in the UI. These pull from your recent listens and some special AudioMuse-AI alchemy in order to build you 10 or so great tapes every day.
{% </smallFeature> %}

{% <smallFeature title="Server Playlist" platforms="macOS, iOS, iPadOS, tvOS"> %}
Combines the listening, favourites, and musical taste of every user on your Jellyfin server who opts in in to one big playlist everyone can get something out of.
{% </smallFeature> %}

{% <smallFeature title="Custom Mixtapes" platforms="macOS, iOS, iPadOS"> %}
You specify a formula for creating your own mixtape. Expose yourself to corners of your library you haven't visited in a while, or create a list of your top jams. Whatever you choose, the backend will make you a fresh new version of this mixtape every day.
{% </smallFeature> %}

{% <smallFeature title="Infinite Queue" platforms="macOS, iOS, iPadOS, tvOS"> %}
Keep the party going with an infinite queue. When you're listening to whole albums it'll pick the next album, and when you're listening to a playlist it'll just extend that playlist into eternity tweaking it as you go based on which you've played all the way through and what you've skipped in this listening session.
{% </smallFeature> %}

{% <smallFeature title="Lyrics Search" platforms="macOS, iOS, iPadOS, tvOS"> %}
A little custodian script will cache and index all the lyrics on your server so that you can seamlessly search for "A mosquito my libido yeah" or "Smells Like Teen Spirit" to get to the same song.
{% </smallFeature> %}

{% <smallFeature title="Per User Bans" platforms="macOS, iOS, iPadOS, tvOS"> %}
Because all of the automated mixtapes, queue extensions, and so on rely heavily on your recent listens Jelly Jams offers you the option to ban certain songs, albums, or artists from automated features (with some minor exceptions). Helpful so that you can play music for your kids all day without worrying that this will dominate your mixtapes and queue extensions for weeks.
{% </smallFeature> %}
-----
... and more. Check out the code yourself to see everything that the app and the backend can do.
