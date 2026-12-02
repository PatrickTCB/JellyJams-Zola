+++
title = "Features"
description = "A detailed look at the features offered"
+++

## Out of the Box

My goal is to make Jelly Jams the best Jellyfin music client out there out of the box. I use this app all day, every day, and want to make it a good experience for me and everyone who uses it.

While I have an optional backend/sidecar service it is truly optional. All the best features of Jelly Jams work with a normal Jellyfin server right out of the box.

{% <smallFeature title="Downloads and Offline Mode"> %}
<p><i>Works on: macOS, iOS, iPadOS</i></p>
Download your music and listen to it offline. The app prioritizes downloaded audio whenever it exists in order to save bandwidth, and when there's no connection with the server it jumps straight to your download section for you.
{% </smallFeature> %}

{% <smallFeature title="Lyrics"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Full support for Jellyfin lyrics, including timestamp based highlights.
{% </smallFeature> %}

{% <smallFeature title="Context Menus Everywhere"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Do more with each item via long press/right click.
{% </smallFeature> %}

{% <smallFeature title="Pinned Items"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Pin up to 5 of your favourite items directly to the home screen.
{% </smallFeature> %}

{% <smallFeature title="Expanded Artist Pages"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Show all of an artist's albums just like Jellyfin, but Jelly Jams also adds the individual songs an artist has on compilation CDs in your library.
{% </smallFeature> %}

{% <smallFeature title="Instant Mix"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Start an instant mix from any song, album, artist, or playlist!
{% </smallFeature> %}

{% <smallFeature title="Siri Support"> %}
<p><i>Works on: iOS, iPadOS, tvOS</i></p>
With or without Apple Intelligence / Siri AI you should be able to ask for any song, artist, album, or playlist and get it. You can also choose what the app does in response the generic "Hey Siri, play some music using Jelly Jams" phrase.
{% </smallFeature> %}

{% <smallFeature title="CarPlay"> %}
<p><i>Works on: iOS</i></p>
Full CarPlay support with easy access to your pins.
{% </smallFeature> %}

{% <smallFeature title="Handoff"> %}
<p><i>Works on: macOS, iOS, iPadOS</i></p>
Open the album, artist, or playlist you're playing on one device from another.
{% </smallFeature> %}

## With the Jelly Jams Backend

There are some things that I want my music app to do that Jellyfin doesn't do, and might actually be a poor fit for the project so I can't just submit a pull request to Jellyfin in order to add it. 

That's where the Jelly Jams Backend comes in. It leverages the excellent <a href="https://github.com/NeptuneHub/AudioMuse-AI" target="_blank">AudioMuse-AI</a> project to provide some enhancements that bring Jelly Jams + Jellyfin closer to the experience of paid services like Apple Music or Spotify. Without costing you any money or privacy.

{% <smallFeature title="Mixtapes"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Automatically generate playlists, called Mixtapes in the UI, that pull from your recent listens, and some special AudioMuse-AI alchemy in order to build you 10 or so great tapes every day.
{% </smallFeature> %}

{% <smallFeature title="Server Playlist"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Combines the listening, favourites, and musical taste of every user on your Jellyfin server who opts in into one big playlist everyone can get something out of.
{% </smallFeature> %}

{% <smallFeature title="Custom Mixtapes"> %}
<p><i>Works on: macOS, iOS, iPadOS</i></p>
You specify a formula for creating your own mixtape. Expose yourself to corners of your library you haven't visited in a while, or create a list of your top jams. Whatever you choose, the backend will make you a fresh new version of this mixtape every day.
{% </smallFeature> %}

{% <smallFeature title="Infinite Queue"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Keep the party going with an infinite queue. When you're listening to whole albums it'll pick the next album, and when you're listening to a playlist it'll just extend that playlist into eternity tweaking it as you go based on which you've played all the way through and what you've skipped in this listening session.
{% </smallFeature> %}

{% <smallFeature title="Lyrics Search"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
A little custodian script will cache and index all the lyrics on your server so that you can seamlessly search for "A mosquito my libido yeah" or "Smells Like Teen Spirit" to get to the same song.
{% </smallFeature> %}

{% <smallFeature title="Per User Bans"> %}
<p><i>Works on: macOS, iOS, iPadOS, tvOS</i></p>
Because all of the automated mixtapes, queue extensions, and so on rely heavily on your recent listens Jelly Jams offers you the option to ban certain songs, albums, or artists from all automated features. Helpful so that you can play music for your kids all day without worrying that this will dominate your mixtapes and queue extensions for weeks.
{% </smallFeature> %}
-----
... and more. Check out the code yourself to see everything that the app and the backend can do.
