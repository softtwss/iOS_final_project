# Dear Universe

An astronomy app for iOS: see NASA's Astronomy Picture of the Day, travel back to any date, explore the planets, save discoveries to an archive and open a calm daily message from the cosmos.

## Team

- _Add team member name(s) here_ (individual or pair, as approved by the lecturer)
- Topics owned by each partner (pairs only): _fill in_

## Features

- **Space** – yesterday's NASA picture, short description, "did you know" fact, daily planet discovery and recent NASA discoveries
- **Recent Discoveries** – up to 20 NASA entries in a table, with detail navigation and saving.
- **Calendar** – pick any date (16 Jun 1995 until today; future dates are blocked) and load that day's picture
- **Space Details** – large image, title, date, full explanation, credit, favorite button
- **Daily Message** – interactive card with locally stored inspirational messages; reveal another at any time
- **Planets** – list of eight planets from local reference data, **Sort & Filter** modal (sends choices back through a delegate), planet detail screen
- **Archive** – saved discoveries, persisted in `UserDefaults`, swipe to delete, empty state
- **Profile** – app identity and statistics calculated from real local data
- Loading, error (with retry), offline and empty states; Kingfisher image caching

## APIs

| API | Documentation |
| --- | --- |
| NASA Astronomy Picture of the Day (`/wp-json/wp/v2/apod-basic`) | https://api.nasa.gov |

## Swift packages

| Package | Why |
| --- | --- |
| [Kingfisher](https://github.com/onevcat/Kingfisher) (8.x) | Downloads and caches APOD images and removes wrong-image-after-scrolling problems in reused cells |

`Package.resolved` must be committed: it is created by Xcode on the first package resolution at
`DearUniverse.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved`. It is not git-ignored.

## Technologies

Swift 5, UIKit only, Storyboard + Auto Layout (no constraints in code), `URLSession` + `Codable` (with `CodingKeys`), `UINavigationController` inside `UITabBarController`, a custom delegate protocol, Swift Package Manager.

## Run the project

1. Open `DearUniverse.xcodeproj` in Xcode 15 or newer.
2. Wait for Xcode to resolve the Kingfisher package (File ▸ Packages ▸ Resolve Package Versions if needed).
3. Select the **DearUniverse** target ▸ *Signing & Capabilities*, choose your Team and, if required, change the bundle identifier (`com.example.DearUniverse`).
4. Run on an iPhone simulator (iOS 16+).

## API configuration

The NASA APOD Basic endpoint currently used by the app does not require a personal API key. Planet information is local reference data. Do not commit personal credentials.

## Project structure

```
DearUniverse/
  App/              AppDelegate
  Models/           APODItem, Planet, Planet+Formatting, PlanetFilterOptions
  Services/         NetworkClient, APODService, PlanetService, FavoritesStore, AppStats, AppConfig, APIError, ContentLibrary
  Extensions/       theme colours, date formats, image loading, navigation helpers
  Views/            StatusView, PlanetOrbView, GradientView, StatRowView, PlanetCell, FavoriteCell
  ViewControllers/  one controller per screen (all well under 300 lines)
  Resources/        Main.storyboard, LaunchScreen.storyboard, Assets.xcassets (app icon, accent, launch logo)
  SupportingFiles/  Info.plist
Config/             Config.xcconfig, Secrets.example.xcconfig
```

## Screenshots

Add screenshots of every screen, including loading and error states:

- Space · Calendar · Space Details · Daily Message · Planets · Sort & Filter · Planet Details · Archive (filled and empty) · Profile · Loading · Error

## Design

[Figma design](https://www.figma.com/design/AYA563pFgzMaBEpR2AuTz3/Untitled?node-id=0-1)

## Demo video

Coming soon.

## Verification notes
Build, layout and live API requests must be verified in Xcode on macOS.
