# VCare

VCare is a Flutter app for booking doctor appointments. A patient signs in, browses the doctors on the platform, searches for a doctor by name, filters doctors by city, books an appointment and keeps a profile up to date.

The app is built around a clean feature split: each feature owns its data source, its bloc and its screens, and the widgets never talk to the network directly.

## Screenshots

| Home | Login |
| --- | --- |
| ![Doctor list](docs/screenshots/home.png) | ![Login](docs/screenshots/login.png) |

Both are the release web build running on the demo data.

## Screens

| Screen | What it does |
| --- | --- |
| Login | Email and password sign in. The token is stored on the device and reused for the next requests. |
| Register | Creates an account with name, email, phone and password. |
| Home | Lists the doctors returned by the API. Tapping a doctor opens the booking screen with that doctor already selected. |
| Search doctors | Live search by doctor name as the user types. |
| Filter doctors | Filters the doctor list by city. |
| Booking | Books an appointment for a doctor, a start time and optional notes. |
| Profile | Loads the signed in user and saves changes to name, email and phone. |

## Demo data

The app runs on local sample data by default. The VCare training API it was written against (`vcare.integration25.com`) is offline, so a `DemoApiConsumer` answers every endpoint with a fixed set of doctors, a sample profile and a successful booking, in the same JSON shape the original API used. That keeps the whole flow clickable with no backend running.

To point the app at a live API again, set `AppConfig.useDemoData` to `false` in `lib/core/config/app_config.dart` and update `EndPoints.baseUrl`. Nothing else changes: the screens, cubits and repositories are the same code path in both modes.

## Stack

- **Flutter** for the UI.
- **flutter_bloc** for state management. Every feature has a cubit and an explicit state class.
- **Dio** behind a small `ApiConsumer` abstraction, so the HTTP client can be swapped or faked in tests.
- **get_it** as a service locator, registered in one place in `lib/core/di`.
- **shared_preferences** for the auth token, wrapped in `CacheHelper`.

## Architecture

```
lib/
  core/
    api/            ApiConsumer interface, Dio implementation, endpoint constants
    di/             get_it registrations for repositories and cubits
    errors/         ErrorModel, turns a DioException into the API error shape
    routing/        named routes, one cubit provider per route
    utils/          CacheHelper over shared_preferences
    features/
      auth/         data/ (AuthRepo) logic/ (AuthCubit, AuthState) presentation/ (screens)
      home/         data/ (HomeRepo) logic/ (HomeCubit, HomeState) presentation/ (HomeScreen)
      doctor/       data/ (DoctorRepo) logic/ (DoctorCubit, DoctorState) presentation/ (search, filter)
      appointment/  data/ (AppointmentRepo) logic/ (AppointmentCubit, AppointmentState) presentation/
      profile/      data/ (ProfileRepo) logic/ (ProfileCubit, ProfileState) presentation/
```

Each feature follows the same three layers: a repository that calls the API, a cubit that turns the result into a state, and screens that render that state. Network failures are converted into the same `{status, message}` map the API returns, so a screen shows a readable message instead of a raw exception.

## Getting started

```bash
flutter pub get
flutter run
```

The app targets Android, iOS and web.

## Tests

```bash
flutter test
```

The test suite covers the login flow (success and rejected credentials), the doctor list on the home screen including the authorization header, the demo data source (search, city filter, login, booking validation), the token helper and the error mapping. Network calls are replaced with a fake or demo `ApiConsumer`, so the tests run offline.

## Backend

The app was written against the VCare training API at `https://vcare.integration25.com/api/`, and the endpoints in `lib/core/api/end_points.dart` are the ones that backend exposes (login, register, home, doctor search and filter, appointment store, profile). That server is no longer online, which is why the published app runs on the demo data described above instead of pretending to reach a dead backend.
