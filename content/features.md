+++
title = "Features"
description = "A detailed look at the features offered"
+++

## Out of the Box

My goal is to make Jelly Jams the best Jellyfin music client out there out of the box. I use this app all day, every day, and want to make it a good experience for me and everyone who uses it.

I have three main goals for the app. None of these are currently "done", nor can they ever really be done. They're just the general kinds of features I focus on when building the app.

### Be a good app for Apple Platforms

I want Jelly Jams to feel like a good citizen of the platforms. That's why I make sure it offers integrations with Shortcuts, Siri, AirPlay, Control Centre, Spotlight, the Share Sheet, and anywhere else I think it makes sense. Ideally, Jelly Jams feels to users like it takes full advantage of everything their phone, iPad, tv, or computer can do.

### Be a good Jellyfin app

Jelly Jams is exclusive to Apple platforms (and probably always will be), but Jellyfin isn't. Users might run Jelly Jams on their phone connected to a Jellyfin server on their Ubuntu Desktop. Ideally, this would also feel like it takes full advantage of what Jellyfin has to offer. Such a user would of course have a different desktop client for Jellyfin music, and my goal is to make it so that when they move to their phone the app doesn't feel like a downgrade.

### Be a good open source app

The cool thing about software, is that a good idea in one place might be a good idea in a million places. So open source software lets those good ideas flow, and lets users be sure that they have as much control over their destiny as possible.

I have the code on GitHub, using a copy left license, and I try in this page and in my Tech page to describe the features in a way that readers can understand how to use them or how to implement them in other apps. 

In addition to easily taking ideas from Jelly Jams, you should also be able to easily integrate with Jelly Jams. The URL scheme, `Sessions` API usage, and the Bonjour Jelly Jams Remote service are all deliberately done in a way that makes it easy for Jelly Jams users or other devs to create integrations in places like Home Assistant, a Jellyfin extension, or in the Jelly Jams Backend.

## My Backend Service

While I have an optional backend/sidecar service it is truly optional. All the best features of Jelly Jams work with a normal Jellyfin server right out of the box.

{% <smallFeature title="Jelly Jams Remote" platforms="macOS, iOS, iPadOS, tvOS"> %}
Use Jelly Jams on one device to control Jelly Jams on any other. AirPlay sends your device audio from one place to another, while Jelly Jams lets you control what's already playing from there. You can even open up controlling Jelly Jams on your device to any Jelly Jams user on your LAN (or some other client like a custom Home Assisstant plugin). This is a per device setting, and I use it on my Apple TV where multiple users are installed, but it can be annoying to switch between them. Another Jelly Jams user controlling your device has all the same options you do, other than takeover since I tried that and it felt weird.

It also integrates seamlessly with [Handoff](https://support.apple.com/en-us/102426) so you can be playing music on your iPhone, walk over to your Mac and with one tap the music picks up there right where you left off. You can then use Jelly Jams Remote button to continue controlling the playback session exactly as if it were on your device, but with the audio coming out of your Mac. All while your phone remains available for calls, or any other task that might be annoying to do if you were AirPlaying music out of it.

When you're done listening on your laptop or want to move the session to some other device like an iPad, or Apple TV then you just have to start controlling playback from that device and click "Move playback session here". Or, use Handoff if the device is an iPad, iPhone, or Mac.
{% </smallFeature> %}

{% <smallFeature title="Jelly Jams Remote and Jellyfin's Remote Control" platforms="macOS, iOS, iPadOS, tvOS"> %}
Jellyfin has its own feature for managing remote playback called [`Sessions`](https://api.jellyfin.org/#tag/Session). As of version 2.4 Jelly Jams responds to play/pause/back/forward commands and reports real time info on playback. This allows you to control Jelly Jams from the Jellyfin dashboard, Jellyfin Remote PWA, Finamp, and other apps that use these APIs.
{% </smallFeature> %}

{% <smallFeature title="URL scheme and Sharing" platforms="macOS, iOS, iPadOS"> %}
Sharing can now be done either with Jellyfin URLs or Jelly Jams links which follow the schema `jellyjams://$serverID/$itemId`. For Jelly Jams URLs there's also an optional parameter `startplayback=true` so that you can share a song in a way that starts playback right away. The idea here is to provide more ways for you to automate actions in Jelly Jams.

The URL scheme works on mobile and tablets, but the big benefits are (to me) more flexible automation on macOS. The app has always had deep support for shortcuts, but that's not everyone's favourite way to automate apps.

With the URL scheme, you can run "open jellyjams://1234/5678?startplayback=true" over SSH to start playback and then use the Jellyfin `Sessions` APIs to stop it later. And because these IDs are not Jelly Jams specific but instead your Jellyfin server and the item ID, you don't need Jelly Jams to find the item to play, just get the item ID you care about using Jellyfin's excellent REST APIs, and then easily build a Jelly Jams URL that will open your item and start playback for you.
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
