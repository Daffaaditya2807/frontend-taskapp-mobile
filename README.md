# Task App

Task App adalah aplikasi Flutter untuk autentikasi dan pengelolaan task. Project ini memakai pendekatan feature-first dengan pemisahan layer `data`, `domain`, dan `presentation`.

## Screenshots

| Splash Screen | Login | Daftar Task |
| --- | --- | --- |
| <img src="docs/splash_screen.jpg" alt="Splash Screen" width="220"> | <img src="docs/login.jpg" alt="Login" width="220"> | <img src="docs/task.jpg" alt="Daftar Task" width="220"> |

| Tambah Task | Detail Task | Edit Task |
| --- | --- | --- |
| <img src="docs/tambak%20task.jpg" alt="Tambah Task" width="220"> | <img src="docs/detail%20task.jpg" alt="Detail Task" width="220"> | <img src="docs/edit%20task.jpg" alt="Edit Task" width="220"> |

## Cara Menjalankan Project

Pastikan Flutter SDK sudah terpasang dan device/emulator tersedia.

```bash
flutter pub get
flutter devices
flutter run
```

Command penting lain:

```bash
flutter analyze
flutter test
flutter build apk
flutter build web
```

- `flutter pub get`: mengambil dependency dari `pubspec.yaml`.
- `flutter run`: menjalankan aplikasi di device, emulator, atau browser.
- `flutter analyze`: menjalankan static analysis dan lint.
- `flutter test`: menjalankan unit test dan widget test.
- `flutter build apk` / `flutter build web`: membuat build production.

Base URL API saat ini ada di `lib/core/constants/api_constant.dart`:

```dart
static const String baseUrl = 'http://192.168.1.3:8080/api';
```

Sesuaikan alamat tersebut dengan backend lokal atau environment yang digunakan.

## Architecture Explanation

Struktur utama project:

```text
lib/
  core/
    constants/
    network/
    routing/
    theme/
    widgets/
  features/
    auth/
      data/
      domain/
      presentation/
    task/
      data/
      domain/
      presentation/
    splash/
      presentation/
```

`core` berisi kode bersama seperti API client, route, konstanta, tema, dan reusable widget. `features` berisi modul per domain aplikasi.

Layer yang digunakan:

- `data`: implementasi teknis seperti datasource, model JSON, local storage, dan repository implementation.
- `domain`: entity, repository contract, dan use case. Layer ini menjadi pusat aturan bisnis.
- `presentation`: page, widget, form state, dan provider/controller untuk kebutuhan UI.

Contoh alur task:

```text
TaskPage -> TaskController -> GetTasksUseCase -> TaskRepository -> Remote/LocalDatasource
```

Dengan alur ini, UI tidak langsung bergantung pada API atau storage. Perubahan API cukup ditangani di layer `data`.

## State Management Explanation

Project ini menggunakan `flutter_riverpod`.

Provider dependency sederhana memakai `Provider`, misalnya:

- `apiClientProvider`
- `sharedPreferencesProvider`
- `taskRepositoryProvider`
- `getTasksUseCaseProvider`

State UI yang berubah memakai `NotifierProvider`, misalnya:

- `loginControllerProvider` untuk proses login.
- `taskControllerProvider` untuk daftar task, pagination, search, loading, error, dan cache state.
- `taskFormControllerProvider` untuk create/update task.
- `splashControllerProvider` untuk menentukan tujuan awal setelah cek auth.

State dibuat immutable melalui class seperti `TaskState` dan diperbarui dengan `copyWith`. Pola ini membuat perubahan state lebih eksplisit, mudah dites, dan mengurangi efek samping di widget.

## Alasan Memilih Approach Ini

Feature-first dipilih agar kode auth, task, dan splash tidak bercampur. Saat fitur bertambah, file baru tetap punya lokasi yang jelas.

Clean architecture sederhana dipilih karena aplikasi memiliki API, local cache, autentikasi, dan use case bisnis. Pemisahan `data`, `domain`, dan `presentation` membuat kode lebih mudah dirawat dan dites.

Riverpod dipilih karena dependency injection dan state management dapat ditulis tanpa `BuildContext`. Ini memudahkan controller membaca use case, melakukan override dependency saat test, dan menghindari widget yang terlalu banyak berisi logic.

Repository pattern dipakai untuk menyembunyikan detail remote datasource, local datasource, token refresh, dan cache dari layer UI. UI cukup memanggil use case dan menerima entity/result yang sudah siap dipakai.

`go_router` digunakan untuk routing deklaratif. Route didefinisikan di `lib/core/routing/app_router.dart`, sementara nama route dipusatkan di `route_names.dart` agar navigasi konsisten.

## Testing

Test berada di folder `test/`.

Contoh yang tersedia:

- Unit test model: `test/features/task/data/models/task_model_test.dart`
- Unit test entity: `test/features/task/domain/entities/task_entity_test.dart`
- Widget test: `test/widget_test.dart`
- Widget test task: `test/features/task/presentation/widgets/task_card_test.dart`
- Widget test empty state: `test/features/task/presentation/widgets/task_empty_view_test.dart`

Jalankan semua test:

```bash
flutter test
```

Tambahkan test baru untuk perubahan logic parsing, use case, provider/controller, dan widget state penting seperti loading, error, empty, dan success.
