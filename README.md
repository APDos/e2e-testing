# Flutter E2E Sandbox

Small Flutter app for experimenting with end-to-end testing tools.

## Getting started

From the `flutter_e2e_sandbox` directory:

```bash
flutter pub get
flutter run
```

Run the basic widget tests:

```bash
flutter test
```

## App structure

- **Home page** (`/`)
  - Text title and description.
  - Buttons (with `Key`s) to navigate to:
    - Forms Page
    - List Page
    - Details Page

- **Forms Page** (`/forms`)
  - `TextFormField` for name (`Key('name_field')`).
  - `TextFormField` for email (`Key('email_field')`).
  - Submit button (`Key('submit_button')`) that validates and shows a summary label (`Key('submission_summary')`).

- **List Page** (`/list`)
  - Scrollable `ListView` (`Key('items_list')`) with tiles `Key('item_tile_<index>')`.
  - Label indicating the last tapped item (`Key('last_tapped_label')`).

- **Details Page** (`/details`)
  - `Switch` (`Key('feature_switch')`).
  - `Slider` (`Key('value_slider')`) with a label for the current value (`Key('slider_value_label')`).

All interactive widgets and important labels have deterministic `Key`s to make them easier targets for E2E tools.

