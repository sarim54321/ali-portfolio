# Ali Ahmed — Portfolio (Flutter Web)

A professional portfolio site built in Flutter: a home page listing every
project, a detail page per project (images, description, tech, backend,
key features, future plans, etc.), an About/CV page, and a built-in
**Manage Projects** screen to add/edit/delete projects — no backend needed
yet, everything persists locally in the browser.

## 1. Run it locally

This folder is the `lib/`, `assets/`, and `pubspec.yaml` of a Flutter app —
it's missing the platform scaffolding (`web/`, `android/`, etc.) that
`flutter create` generates, because that's auto-generated and shouldn't be
hand-written.

```bash
# 1. Unzip this project somewhere, then inside that folder:
flutter create .          # generates web/, android/, ios/ etc. around the existing lib/
flutter pub get
flutter run -d chrome     # opens it in Chrome for development
```

If `flutter create .` ever asks to overwrite a file, say no — it should only
be adding the missing platform folders, not touching `lib/`.

## 2. Add your real screenshots

Each project already has placeholder image paths wired up under
`assets/images/<project-id>/...`. Until a real image exists at that path,
the app shows a clean placeholder card instead of breaking — so you can
drop screenshots in whenever they're ready:

```
assets/images/lms-app/register.png
assets/images/lms-app/admin-dashboard.png
assets/images/majestic-time/home.png
...
```

You can rename/add image paths any time from the **Manage Projects** page
(bottom of each project's edit form) — just list them as:

```
assets/images/your-project/screen1.png | Label for this screen
```

one per line. After adding new image files, run `flutter pub get` again so
Flutter picks them up (the `assets/images/` folder is already declared in
`pubspec.yaml`).

## 3. Add / edit / remove projects

Go to **Manage** in the nav bar (or `/admin`). You can:
- **Add Project** — fill in name, description, tech stack, backend, key
  features, future plans, screenshots, etc.
- **Edit** any existing project the same way.
- **Delete** a project, or **Reset to defaults** to restore the original
  three projects (LMS App, Majestic Time, MindCare AI).

Everything is saved in the browser's local storage (via `get_storage`) so
it survives refreshes. This is intentionally backend-agnostic: when you
wire up Firebase, you only need to swap the inside of
`lib/controllers/project_controller.dart` (load/add/update/delete) to call
Firestore instead — the rest of the app (UI, screens, forms) stays the same.

## 4. Deploy to Firebase Hosting (with your own domain)

```bash
npm install -g firebase-tools
firebase login

flutter build web --release

firebase init hosting
#  - Public directory: build/web
#  - Configure as single-page app: Yes
#  - Set up automatic builds with GitHub: optional

firebase deploy --only hosting
```

Then in the Firebase console: **Hosting → Add custom domain**, and follow
the DNS steps to point your domain at it.

## Project structure

```
lib/
  main.dart                  # app entry + routes
  theme/                     # colors, type system, responsive breakpoints
  models/                    # ProjectModel, ProfileModel
  data/                      # seed project data (from your original PDF)
  controllers/               # ProjectController (GetX, local persistence)
  screens/                   # home, project detail, about/CV, admin
  widgets/                   # nav bar, footer, project card, form, etc.
assets/images/<project-id>/  # drop your screenshots here
```

## Notes

- State management: **GetX**, matching the stack you already use.
- Persistence for now: **get_storage** (works on Flutter Web via
  localStorage) — swap for Firestore later without touching the UI.
- Routes: `/` (home), `/project/:id` (detail), `/about` (CV), `/admin`
  (manage projects). You may want to gate `/admin` behind a login once
  this is public — right now anyone with the URL can edit projects.
