# MuniFind: Municipal Service Finder

MuniFind is a Flutter prototype for helping Santiago residents find
municipal services, office information, and sample directions.

## Features

- Browse and search municipal services, requirements, and procedures.
- Browse municipal offices and search their sample locations and hours.
- View office phone and email when an administrator has entered them; missing
  contacts are explicitly shown as not provided.
- Use sample directions and switch between resident, staff, and administrator
  views. Staff can review and respond to sample inquiry records.
- Adapt the interface to mobile, tablet, and desktop layouts, with light and
  dark themes.

MuniFind uses direct service and keyword search; it does not use AI concern
matching.

## Prototype data

Office locations and hours are sample information and must be verified before
use. Contact details are not invented; administrators can add or edit optional
phone and email fields in the Offices section. These contacts are not verified
by the app and should be confirmed before use. All prototype changes are kept
in memory and reset when the app restarts. The app does not currently use a
database or persist administrator edits.

## Run and test

```shell
flutter pub get
flutter run
flutter test
flutter build web
```
