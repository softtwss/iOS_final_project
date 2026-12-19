 <div align="center">

# ✦ DearUniverse ✦

### Explore the cosmos. Discover something new. Find your daily inspiration.






**iOS Development · Final Project · 2026**

[Features](#features) · [Screenshots](#screenshots) · [Demo](#demo-video) · [Architecture](#architecture) · [Team](#team)

</div>

---

## 🌌 About DearUniverse

DearUniverse is a native iOS application that brings astronomy and daily inspiration together.

Discover real astronomical images from NASA, explore the Solar System, travel through astronomical discoveries by date, save your favorite moments and receive inspirational messages in a peaceful, space-themed environment.

<p align="center">
  <img src="screenshots/home.png" width="240" alt="Home">
  <img src="screenshots/daily_message.png" width="240" alt="Daily Message">
  <img src="screenshots/planets.png" width="240" alt="Planets">
</p>

## ✨ Features

| Feature               | Description                                                           |
| --------------------- | --------------------------------------------------------------------- |
| 🌌 Space              | Real astronomical images and explanations from NASA                   |
| 🔭 Recent Discoveries | Browse up to 20 recent NASA discoveries                               |
| 📅 Calendar           | Explore astronomical discoveries by selecting a date                  |
| 🪐 Daily Discovery    | Discover interesting planet facts and navigate to planet details      |
| 💌 Daily Message      | Reveal inspirational messages through an interactive card             |
| 🌍 Planets            | Explore all eight planets, their characteristics and scientific facts |
| 🔍 Sort & Filter      | Customize the planet catalogue                                        |
| 🔖 Saved              | Save and revisit favorite astronomical discoveries                    |
| 👤 Profile            | Customize your name, profile photo and view activity statistics       |
| 🎨 Appearance         | Switch between Light and Dark Mode                                    |
| 🔄 Network States     | Loading indicators, error handling and retry functionality            |

---

## 📱 Screenshots

### Space & Recent Discoveries

|                      Home                     |                      Space                     |                      Recent Discoveries                     |
| :-------------------------------------------: | :--------------------------------------------: | :---------------------------------------------------------: |
| <img src="screenshots/home.png" width="240"> | <img src="screenshots/space.png" width="240"> | <img src="screenshots/recent_discoveries.png" width="240"> |

### Calendar & Astronomy Details

|                      Calendar                     |                      Date Selection                     |                     Discovery Details                     |
| :-----------------------------------------------: | :-----------------------------------------------------: | :-------------------------------------------------------: |
| <img src="screenshots/calendar.png" width="240"> | <img src="screenshots/calendar_dates.png" width="240"> | <img src="screenshots/calendar_details.png" width="240"> |

### Explore the Universe

|               Astronomical Discovery               |                 Planet Catalogue                 |                  Planet Details                  |
| :------------------------------------------------: | :----------------------------------------------: | :----------------------------------------------: |
| <img src="screenshots/calendar1.png" width="240"> | <img src="screenshots/planets.png" width="240"> | <img src="screenshots/explore.png" width="240"> |

### Daily Inspiration & Saved Discoveries

|                      Daily Message                     |                       Revealed Message                      |                      Saved                     |
| :----------------------------------------------------: | :---------------------------------------------------------: | :--------------------------------------------: |
| <img src="screenshots/daily_message.png" width="240"> | <img src="screenshots/your_daily_message.png" width="240"> | <img src="screenshots/saved.png" width="240"> |

### Personal Profile

|                      Profile                     |               Profile Customization               |
| :----------------------------------------------: | :-----------------------------------------------: |
| <img src="screenshots/profile.png" width="240"> | <img src="screenshots/profile1.png" width="240"> |

### Loading, Error & Recovery

|                      Loading                     |                      Error                     |                      Retry                     |
| :----------------------------------------------: | :--------------------------------------------: | :--------------------------------------------: |
| <img src="screenshots/loading.png" width="240"> | <img src="screenshots/error.png" width="240"> | <img src="screenshots/retry.png" width="240"> |

---

## 🎬 Demo Video

<div align="center">

<a href="recording/Simulator%20Screen%20Recording%20-%20iPhone%2017%20Pro%20-%202026-12-19%20at%2010.18.06.mov">   <img src="screenshots/home.png" width="220" alt="DearUniverse Demo"> </a>

### [▶ Watch DearUniverse in Action](recording/Simulator%20Screen%20Recording%20-%20iPhone%2017%20Pro%20-%202026-12-19%20at%2010.18.06.mov)

Recorded on iPhone 17 Pro Simulator.

</div>

---

## 🛠 Technology Stack

| Technology            | Purpose                           |
| --------------------- | --------------------------------- |
| Swift                 | Application logic and data models |
| UIKit                 | Native iOS user interface         |
| Storyboard            | Screen design and navigation      |
| Auto Layout           | Adaptive interface layout         |
| UIStackView           | Flexible UI organization          |
| UITableView           | Dynamic lists and reusable cells  |
| URLSession            | HTTP requests and networking      |
| Codable & JSONDecoder | JSON data decoding                |
| Kingfisher            | Remote image loading and caching  |
| UserDefaults          | Local data and preferences        |
| Swift Package Manager | Dependency management             |
| Figma                 | UI/UX design and prototyping      |

## 🛰 API Integration

DearUniverse uses real astronomical content from NASA's Astronomy Picture of the Day (APOD) collection.

### Data Sources

| Resource                               | Source                                                            |
| -------------------------------------- | ----------------------------------------------------------------- |
| NASA Science APOD endpoint             | [APOD Basic](https://science.nasa.gov/wp-json/wp/v2/apod-basic)   |
| NASA API documentation                 | [NASA Open APIs](https://api.nasa.gov/)                           |
| Astronomy Picture of the Day           | [Official APOD Website](https://apod.nasa.gov/apod/astropix.html) |
| Planet information                     | Local reference data                                              |
| Daily messages                         | Local content library                                             |
| User preferences and saved discoveries | UserDefaults                                                      |

The application retrieves astronomical content through NASA Science's public JSON endpoint. No personal API key is required for the current integration.

Recent Discoveries loads up to 20 entries per request. Calendar allows users to explore astronomical content by date.

### Networking Flow

```mermaid
flowchart TD
    A[View Controller] --> B[APODService]
    B --> C[NetworkClient]
    C --> D[URLSession]
    D --> E[NASA Science API]
    E --> F[JSON Response]
    F --> G[JSONDecoder]
    G --> H[APODItem Model]
    H --> I[Update User Interface]
    I --> J[Kingfisher Image Loading]
    C -. Network Error .-> K[Error State and Retry]
```

## 🏗 Architecture

DearUniverse follows the **MVC — Model–View–Controller** architectural pattern with a separate service layer.

| Layer      | Responsibility                                                    |
| ---------- | ----------------------------------------------------------------- |
| Model      | Represents astronomical discoveries, planets and application data |
| View       | Displays information through UIKit and Storyboard                 |
| Controller | Handles user interactions, navigation and interface updates       |
| Services   | Manages networking, content and local persistence                 |

### Project Structure

```text
DearUniverse/
│
├── App/
│   └── Application lifecycle
│
├── Models/
│   └── Data models and formatting
│
├── Services/
│   ├── APODService
│   ├── NetworkClient
│   ├── PlanetService
│   ├── FavoritesStore
│   ├── ContentLibrary
│   ├── AppStats
│   ├── AppConfig
│   └── APIError
│
├── ViewControllers/
│   └── Screen logic and navigation
│
├── Views/
│   └── Reusable UI components and cells
│
├── Extensions/
│   └── Image, theme, date and navigation helpers
│
├── Resources/
│   ├── Main.storyboard
│   ├── LaunchScreen.storyboard
│   └── Assets.xcassets
│
└── SupportingFiles/
    └── Application configuration
```

### Navigation

The application uses UITabBarController and UINavigationController to organize its main sections and detail screens.

Storyboard segues provide navigation between screens, while a custom delegate protocol returns sorting and filtering selections from the planet filter screen.

### External Dependency

[**Kingfisher**](https://github.com/onevcat/Kingfisher)

Kingfisher is integrated through Swift Package Manager to download and cache remote images, simplify asynchronous image loading and manage images in reusable table view cells.

The resolved package version is tracked in `Package.resolved`.

---

## 🎨 UI/UX Design

The visual identity of DearUniverse is inspired by the beauty and calmness of the universe.

The application combines astronomy photography, soft cosmic colors, rounded cards, clean typography and an intuitive navigation experience.

- Space-inspired visual identity
- Interactive daily message card
- Light and Dark Mode
- Adaptive portrait layouts
- Custom application icon and launch screen
- Consistent interface components

<div align="center">



</div>

[View Figma Design](https://www.figma.com/design/AYA563pFgzMaBEpR2AuTz3/Untitled?node-id=0-1)

## 📲 Installation

### Requirements

- macOS
- Xcode with a compatible iOS simulator runtime
- iOS 16 or later
- Internet connection for NASA content and package resolution

### Getting Started

Clone the repository:

```bash
git clone https://github.com/softtwss/iOS_final_project.git
```

Open the project:

```bash
cd iOS_final_project
open DearUniverse.xcodeproj
```

1. Wait for Xcode to resolve Swift packages.
2. Select the DearUniverse scheme.
3. Choose an available iPhone simulator.
4. Press Command + R to build and run the application.

## 🧪 Testing & Compatibility

The application was checked on the following simulators:

| Device        | Platform      |
| ------------- | ------------- |
| iPhone 17 Pro | iOS Simulator |
| iPhone 16 Pro | iOS Simulator |

The screenshot gallery demonstrates the main application screens, loading indicators, error handling and retry functionality.

---

## 👩🏻‍💻 Team

<div align="center">

| Kengesbay Assiya | Mukhametzhan Aizhan |
| :--------------: | :-----------------: |
|   iOS Developer  |    iOS Developer    |

**All project components were developed collaboratively by both team members, including interface design, Swift implementation, API integration and application testing.**

</div>

## 🎓 Academic Project

DearUniverse was developed as a final project for the iOS Development course in 2026.

The project demonstrates practical knowledge of Swift, UIKit, networking, data persistence, navigation, interface design and native iOS application architecture.

## Acknowledgments

- NASA Astronomy Picture of the Day and its credited image contributors.
- Kingfisher open-source library.
- Figma design and prototyping platform.

---

<div align="center">

### ✦ DearUniverse ✦

*The universe is full of wonders waiting to be discovered.*

**Made with curiosity and a love for the universe.**

</div>
