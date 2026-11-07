# FingerScanner

A Flutter proof of concept for camera capture with live image-quality feedback,
using Clean Architecture and Riverpod. It captures images and checks their quality;
it does not match fingerprints or verify a person's identity.

The project is governed by the proprietary proof-of-concept terms in [LICENSE](LICENSE).
It is not distributed under an open-source license.

## Features

- **Camera Preview**: Real-time camera feed using the `camera` package.
- **Real-time Quality Analysis**: 
    - **Throttled Stream**: Processes camera frames at ~6-7 FPS.
    - **Background Isolate**: Offloads heavy image processing to a background thread to keep UI smooth.
    - **Quality Checks**:
        - **Sharpness**: Laplacian variance.
        - **Brightness**: Mean pixel intensity.
        - **Position**: Checks whether the largest detected contour is centered and occupies enough of the frame.
- **Dynamic UI Guide**: Visual guide changes color (Red/Green) based on analysis results.
- **Capture Gate**: Enables capture after five consecutive passing quality results.
- **Display Settings**: Toggle the guide, quality indicators, status text, and debug information.
- **Clean Architecture**: Separation of concerns into Core, Data, Domain, and Presentation layers.
- **State Management**: Powered by `flutter_riverpod` (Notifier).

## Getting Started

Use a Flutter SDK compatible with the Dart SDK constraint `^3.8.1` in
[pubspec.yaml](pubspec.yaml). Start with a physical Android or iOS device for
camera testing. For iOS, configure Xcode and device signing as required by your
Flutter installation.

From a local checkout:

1.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

2.  **Run on Device**:
    Connect a physical device, enable development access, and confirm that Flutter
    can see it. Grant camera permission when prompted.
    ```bash
    flutter devices
    flutter run
    ```

3.  **Try a Capture**:
    - Keep the subject in the center guide and adjust lighting and focus.
    - Wait for five consecutive passing results to enable the capture button.
    - Capture an image; the success screen shows its path and preview.
    - On native builds, the image is copied to the app's documents directory.
      Use **Scan Again** to return to the camera.

## Browser Preview and Simulation

The web build uses [a stub analysis service](lib/core/services/image_analysis_stub.dart)
that always returns passing quality values. Browser quality indicators are
simulated, even when a real camera preview is available; they do not measure the
camera image. Native builds select the OpenCV-backed analysis service instead.

If camera initialization fails, the error screen offers **Retry Camera** and
**Run Simulation Mode Instead**. Automatic simulated quality updates currently
run only on web. Native simulation does not produce the passing results needed
to enable capture.

Browser camera access also depends on permissions, a secure context (HTTPS or
localhost), and image-stream support. Validate actual quality analysis on a
physical native device.

## Permissions

- **iOS**: `NSCameraUsageDescription` and `NSMicrophoneUsageDescription` are added to [Info.plist](ios/Runner/Info.plist).
- **Android**: `android.permission.CAMERA` is added to [AndroidManifest.xml](android/app/src/main/AndroidManifest.xml).
- The camera controller is configured with audio disabled.

## Development Checks

```bash
flutter analyze
flutter test
```

The existing provider tests cover initial state and entering simulation mode.
Camera permissions, image quality, and capture still need device testing.

## Architecture

- **Domain Layer**: Entities (`ScanResult`, `QualityStatus`), Repositories (Interface), UseCases (`ScanFingerprint`).
- **Data Layer**: DataSources (`CameraDataSource`), Repository Implementation.
- **Presentation Layer**: Riverpod Providers (`ScannerNotifier`), Screens (`ScannerScreen`), Widgets (`CameraPreviewWidget`, `FingerprintGuidePainter`).
- **Core**: Services (`ImageProcessorIsolate` using `opencv_dart`).

See [MODIFICATION_DESIGN.md](MODIFICATION_DESIGN.md) and
[MODIFICATION_IMPLEMENTATION.md](MODIFICATION_IMPLEMENTATION.md) for the original
processing design and implementation notes. The current source determines runtime
behavior; some details in those earlier documents describe planned behavior.
