# AyMusic-iOS
AyMusic allows you to create playlists with music on **Spotify, Youtube, Deezer, Soundcloud, Bandcamp and locally from your computer or mobile**. You can use this application if you want to create a playlist of music on Spotify but there's some music that you can't find on Spotify but on another platform.

With AyMusic you can do this without any problems. Create a playlist, add your music to one platform and then add it to other platforms and AyMusic will play your favourite music!

![AyMusic](docs/image.png)

This repository is the iOS application for AyMusic.

## How to install the app 
1. Clone submodules
```bash
git submodule update --init --recursive
```
2. Open `AyMusic.xcodeproj` in Xcode

## How to use the app (development mode)
1. Run the app from Xcode on your iOS device or simulator. The Run action uses the `Debug` configuration, which connects to the production server unless you set `CUSTOM_SERV_URL`
2. Trust the developer certificate on your iOS device if you are running the app on a real device

To use another server, create the file `AyMusic/debug.env`, then build the app again:
```
CUSTOM_SERV_URL=https://.../
```

## How to use the app (production mode)
The `Release` configuration always connects to the production server. The IPA is built with it.

To run it from Xcode, set `Product > Scheme > Edit Scheme > Run > Build Configuration` to `Release`.

## How to install the app with AltStore or SideStore
Add this source in AltStore or SideStore, then install AyMusic from it:
```
https://github.com/Shiyukine/AyMusic-iOS/releases/latest/download/altstore.json
```
You can also download `AyMusic.ipa` from the [latest release](https://github.com/Shiyukine/AyMusic-iOS/releases/latest). It is not signed: AltStore or SideStore signs it with your own Apple ID.

## Repos used
- [AyMusic's WebAssets](https://github.com/Shiyukine/AyMusic-WebAssets)

## Other repos
- [Electron application of AyMusic](https://github.com/Shiyukine/AyMusic-Electron)
- [Android application of AyMusic](https://github.com/Shiyukine/AyMusic-Android)