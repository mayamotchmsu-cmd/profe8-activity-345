# yamot_activity3

A new Flutter project.

## Recent additions (by the assistant)

- Provider-based shopping cart (`CartProvider`) with sample `Product` model and `ShopScreen` + `CartScreen`.
- Theme switching using `ThemeProvider` (light/dark) with AppBar toggle buttons in Shop and To-Do screens.
- To-Do list implemented with `TodoProvider` and `TodoScreen`.
- Media demos:
	- `MediaScreen`: demonstrates `Image.network`, circular image with `BoxDecoration`, and a GridView of images.
	- `VideoPlayerScreen`: plain video playback using `video_player`.
	- `ChewieVideoScreen`: enhanced controls via `chewie`.
	- `AudioPlayerScreen`: play/pause sample audio using `audioplayers`.
- Icons demo using Material Icons and FontAwesome (`IconsDemoScreen`) and `google_fonts` for custom fonts.

## How to run

1. Ensure Flutter is installed and on your PATH.
2. From the repo root:

```powershell
flutter pub get
flutter run -d windows
```

Replace `-d windows` with your target device.

## Routes

Key named routes:

- `/login`, `/home`, `/shop`, `/cart`, `/todo`, `/media`, `/video`, `/chewie`, `/audioplay`, `/icons`.

If you want a release tag or a GitHub Release created, tell me the version string and I will add it.
