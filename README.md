# Instagram Clone – Flutter UI/UX Challenge

A pixel-perfect replication of the Instagram Home Feed built using Flutter.  
The goal of this project was to recreate the exact feel, layout, and interactions of the Instagram feed while maintaining clean architecture and high performance.

---

## 🚀 Features

### UI & Interaction
- Pixel-perfect **Instagram Home Feed layout**
- **Stories Tray**
- **Post Feed with multiple media types**
- **Carousel posts** with smooth horizontal scrolling
- **Dot indicator synchronization**
- **Pinch-to-Zoom overlay interaction**
- **Like ❤️ and Save 🔖 toggle states**
- Custom **Snackbar for unimplemented actions**

---

## ⚡ Performance & UX

- **Smooth scrolling feed**
- **Lazy loading pagination**
- **Shimmer loading state**
- **Cached network images**
- **Graceful handling of image loading failures**

---

## 🧠 Architecture

The project follows **Clean Architecture principles** with proper separation of concerns.

```
## 📂 Project Structure

```
lib
│
├── models
│   ├── post_model.dart
│   ├── story_model.dart
│   └── user_model.dart
│
├── providers
│   └── feed_provider.dart
│
├── screens
│   ├── home_screen.dart
│   ├── placeholder_screen.dart
│   └── root_shell.dart
│
├── services
│   └── post_repository.dart
│
├── widgets
│   │
│   ├── common
│   │   ├── instagram_app_bar.dart
│   │   └── instagram_bottom_nav.dart
│   │
│   ├── feed
│   │   ├── carousel_media.dart
│   │   ├── pinch_zoom_media.dart
│   │   ├── post_actions.dart
│   │   ├── post_card.dart
│   │   └── post_header.dart
│   │
│   ├── shimmer
│   │   ├── shimmer_post.dart
│   │   └── shimmer_stories.dart
│   │
│   └── stories
│       ├── stories_tray.dart
│       └── story_avatar.dart
│
└── main.dart
```

### State Management
This project uses **Provider** to manage state and separate UI from business logic.

---

## 📡 Data Layer

A **PostRepository** simulates a backend API.

Features:
- Returns data using **Future**
- Simulates **1.5 second network latency**
- Handles **pagination**
- Provides **mock post data**

---

## 🖼 Asset Strategy

Images are loaded using **public URLs** instead of bundling assets.

The project uses:

- `cached_network_image`
- `photo_view`
- `flutter_svg`

This ensures:
- Memory optimization
- Disk caching
- Better scrolling performance

---

## 🔄 Infinite Scroll

Pagination is implemented with **lazy loading**.

When the user reaches **two posts before the bottom**, the next **10 posts** are fetched automatically and appended to the feed.

---

## 🎥 Demo

The demo shows:

- Shimmer loading state
- Infinite scrolling
- Pinch-to-zoom interaction
- Like & Save toggle interactions

(Attach Loom or MP4 recording here)

---

## 🛠 Installation

Clone the repository:

```bash
git clone https://github.com/Sabeen-Ahmad/instagram_clone.git
```

Navigate to the project folder:

```bash
cd instagram_clone
```

Install dependencies:

```bash
flutter pub get
```

Run the project:

```bash
flutter run
```

---

## 📚 Packages Used

- cached_network_image
- photo_view
- flutter_svg
- provider
- shimmer

---

## 👩‍💻 Author

**Sabeen Ahmad**

Final-year Computer Science student passionate about Flutter development and building polished mobile applications.
