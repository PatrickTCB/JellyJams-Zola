+++
title = "Tech"
description = "Technical information on how Jelly Jams works"
+++

## Technical Details

Jelly Jams is an open source app, so if you want to know how anything works you can clone the repo and read it. Or you can have an LLM help you read it. I use LLM coding agents when developing Jelly Jams, and I let my LLM fill the code with comments because it makes the LLM understand better. This should also apply if you're using an LLM in interrogate the project.

While building this app, I have benefitted a lot from reading pull requests and solved issues in other Jellyfin music apps. Popular apps have lots of good discussion in their PRs and closed issues, even ones they didn't accept or fix. My app is not currently popular enough for it's GitHub page to have any of this valuable discussion, but I still think that some of the things it does might be interesting ideas for other devs to borrow. If my app does something that you want to borrow and put in your app, I hope this page helps you in that regard.

## Jelly Jams Remote

This is the feature I'm most proud of. I spent months trying to build this using [Kafka](https://kafka.apache.org), my [Jelly Jams Backend](https://github.com/PatrickTCB/JellyJamsBackend), and the [Jellyfin Webhook](https://jellyfin.org/docs/general/server/notifications/). It is possible to do a feature exactly like this using that tech stack. And if I were making a cross platform app that's probably the architecture I would have landed on. But I really felt like I was asking a lot of my users to get it setup. Controlling other devices, like Spotify or iTunes Remote does, is too good of a feature to gate behind my backend service and would violate my goal of making the backend purely an optional add-on and not an essential part of the app.

As of version 2.4, Jelly Jams also supports basic playback controls via Jellyfin's own [Session](https://api.jellyfin.org/#tag/Session/operation/GetSessions) APIs. Depending on your network, you might not have greate performance with these commands because they run via the server instead of device to device. But this is obviously worth it for people looking to automate Jelly Jams via Home Assistant or control their Mac / Apple TV from an Android app like Jellyfin Remote.

My inspiration for the Bonjour service as it exists today in version 2.3 came when I read [the release notes for one of my favourite apps](https://www.caseyliss.com/2026/12/1/callsheet-2026-9). Callsheet uses a Bonjour service to see what inFuse is playing on your TV and that seemed perfect to me. It gives me the option to make both the client, and server be in the Jelly Jams app. It's native on all the Apple platforms where I release Jelly Jams and truly zero config. The setup consists entirely of having two devices with Jelly Jams connected to the same account.

When signed into a Jellyfin server Jelly Jams will advertise a `_jellyjams._tcp` service over Bonjour. This service TXT record contains, among other things; a fingerprint, device class, user specified device name, and listening session id. The fingerprint is just an md5sum of the user's id and the server's id they're using to connect to Jellyfin. This fingerprint's job is to be used by clients as a filter so that they only find other clients signed into the same server with the same user.

The service itself offers 3 endpoints:

### `GET /session`
This API allows clients to poll in order to get information on what's currently playing

### `POST /control`
This API accepts playback management commands like play, pause, queue management, etc.

### `POST /takeover`
This is the API a controlling client uses when it wants to takeover a session. The API responds with all the relevant details on the current playback state and then pauses music on the device that received this request.

These 3 APIs offer everything I need for the control surface.

### Security / Authentication

Bonjour services are LAN and HTTP only, and generally unauthenticated. However, I want to be a little careful with user's Jellyfin tokens. The threat model is some malicious Android TV or something scanning your network for clear text credentials. To that end, the Jelly Jams app uses symmetric encryption with a pre shared key in the app bundle. That means the protection offered here is against anything on your network that is malicious, but also lazy. A dedicated attacker dead set on getting your Jellyfin token won't be stopped by this. If you're in such an environment, just deny Jelly Jams access to the local network and you're all set.

## URL Schema

In order to make Jelly Jams easier to automate and manage in more ways, I added a URL schema `jellyjams://$serverID/$itemId` with an optional parameter `startplayback=true`.

When sharing a song, album, artist, whatever in Jelly Jams you can choose between the Jellyfin URL (the default choice) and a Jelly Jams specific url. 

There's also the optional parameter that starts playback. This gives you the option to run a script on your Mac with something like "open jellyjams://1234/5678?startplayback=true" and then pause the playback later via something like Home Assistant. In theory, you could turn your Mac into a Jelly Jams alarm clock now via cron, similar to the way you've been able to do with your phone/iPad via Shortcuts since v1.

## Siri Support
This is surprisingly hard. I haven't done the fancy iOS 27.3 stuff yet, so maybe lots of this discussion will be out of date soon. But I am pretty happy with how Siri works now.

If you look at in `JellyJams/Siri` you'll see a lot of stuff there. I've basically created 3 different ways for Siri to get at the apps functionality, because I want any device running iOS 27 to be able to access this stuff whether or not it has the new Siri.

To me, what really makes Jelly Jams feel like a default music app is what phrases get you into the app. In `JellyJamsShortcuts` I tried to put a bunch of examples because supposedly if you've got the new LLM powered Siri then it can generalize from them. On my test devices (iPhone SE 2 & iPhone 14) on my real phone (iPhone Duo), and on my HomePod Minis (gen 1), Siri is pretty eager to use Apple Music for any phrase other than the exact ones I've registered here. But, I'm in Germany so it could just be one of the things Apple does to punish EU users for daring to have tech regulations.

That said, these all work. And once I'm using "Play some music using Jelly Jams" a few times on a given device then I can drop the "using Jelly Jams" part and it still uses Jelly Jams. My iPhone Duo is, at the time of writing, about 2 weeks old and it seems to know that Jelly Jams is my music app of choice.

One very hard thing, is actually making Siri parse the words you're saying. Getting it to know the difference between the song 'Stand by Me' and the song 'Stand' by the band 'Me' was tricky for me. As of version 2.3, it is capable of searching for the song 'Stand by Me'. But sometimes it still falls back to lyrics search.

Expect lots of movement in this whole stack. Not just as I adopt iOS 27.3 Siri stuff, but in general as I add more phrases, funnels, and other attempts to get Siri to better understand what I want.

## Lyrics Search

This is part of the [Jelly Jams Backend](https://github.com/PatrickTCB/JellyJamsBackend). As long as you've got a Jellyfin lyrics plugin or somehow added lyrics to you Jellyfin music, then this will let you search it.

There's a python script in the `custodian` container that just takes the first registered backend user's credentials, and then looks up the lyrics for every single song in your library one at a time.

What I like about this solution, is how lazy it is. I use `sqlcipher3` to keep your sqlite3 db safe, but the downside there is that every open/close of the db is a bit slower than it otherwise would be. Normally that doesn't matter, but in the case of populating the lyrics cache I know I'm about to do hundreds or maybe even thousands of queries. So I made the `batchJob` function in `db.py` and use it in the laziest way possible. I always assume the lyrics I get back from Jellyfin are newer and better than what' stored. So for every song with lyrics, what's currently there gets added and anything that was already there for that song id gets deleted. 

Because I batch deletes and then inserts there is a chance that some song is missing when you search, but the odds are very very low and I have tried hard to run into this in the real world and never managed.

## Custom-Jobs

I want people running the Jelly Jams Backend to feel like it's *their* backend for *their* server. So this folder lets you do whatever fancy playlist / library management you want without having to re-invent any part of the Jelly Jams Backend that you'd like to leverage.

My ideal Jelly Jams Backend user would see what functions I ship with the service, get inspired and add two or three of their own jobs which leverage the `lib` files in the container so that with ~50 lines of python they bring some feature from their favourite paid music service to Jellyfin and Jelly Jams.
