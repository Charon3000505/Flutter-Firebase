# auth

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Deploy to Vercel

Push this repository to GitHub/GitLab/Bitbucket, then import it in Vercel.
The included `vercel.json` and `vercel-build.sh` configure Vercel to install
the stable Flutter SDK, build the web app, and serve `build/web`.

- Framework preset: **Other**
- Root directory: repository root
- Build command: `bash vercel-build.sh`
- Output directory: `build/web`

The build settings in `vercel.json` are used automatically. Firebase web
configuration is read from `lib/firebase_options.dart`; add authorized Vercel
domains in Firebase Authentication if sign-in is restricted to specific hosts.
