### 3.4.0

* Update `flutter_keyboard_visibility` to `^7.0.0` (current Android Gradle toolchain, Swift Package Manager support).
* Update `introduction_screen` to `^5.0.1`, the only version compatible with `flutter_keyboard_visibility` 7.
  * `introduction_screen` 5 is built on the standalone `material_ui` package. The onboarding configuration still takes
    Flutter's `ButtonStyle` and converts it internally. A custom `splashFactory` falls back to the theme's default.
  * The introduction screen gets a `material_ui` theme built from the app's Flutter theme (fonts, colors,
    `TextButtonTheme`) and
    `material_ui` localizations, so it keeps looking like the rest of the app.
  * `PageDecoration` and `DotsDecorator` keep the same API, but apps that import `introduction_screen` directly must
    move to `^5.0.1` too.
* Minimum SDK is now Dart 3.12 and Flutter 3.44 (required by `introduction_screen` 5).

### 3.3.0

* Update dependencies for Flutter 3.41 (`reactive_forms` 18, `permission_handler` 12, `geolocator` 14, `introduction_screen` 4).

### 3.2.1

* Added imageBuilder parameter for the onboarding's welcome configuration.

### 3.2.0

* Update Flutter SDK to 3.35.0 and dependencies.

### 3.1.0

* Update Flutter SDK to 3.32.0 and dependencies.

### 3.0.2

* Bugfix for checklist validator which didn't wrap text inside a column.

### 3.0.1

* Bugfix for sign-in password field where validationMessages were not passed down.

### 3.0.0

* Update Flutter SDK to 3.29.0 and dependencies.
* Migrated to Gradle V8
* You might need to run the following steps
  * https://docs.flutter.dev/release/breaking-changes/flutter-gradle-plugin-apply
  * https://developer.android.com/build/configure-app-module#set-namespace

### 2.5.2

* More configurations for the NiceOnboarding.

### 2.5.1

* Deprecate global onboarding config in favor of local widget config.
* Add onboarding `bypass` callback.

### 2.5.0

* Add `VersionUtils`

### 2.4.1

* Add copyWith functions to `NiceFilterQueryModel`.
* Make `NiceBaseListCubit` not lazy when `config.autoLoad` is `true`.

### 2.4.0

* Upgrade dependencies

### 2.3.0

* BREAKING: `BaseListConfigData` now takes an array of order.

### 2.2.3

* `RadioExpandableProvider` now reacts to initial expanded key changes.

### 2.2.2

* Added `onBeforeSearch` callback to `NiceBaseListSearchBar`.

### 2.2.1

* Fix `NiceAuth` listeners triggering too often

## 2.2.0

* Deprecate `NiceBaseListBody.emptyStateBuilder` in favor of `NiceBaseListEmptyState`

### 2.1.1

* Fix for introduction screen

### 2.1.0

* Add NiceLocalizations extension (`context.translate("key")`)

### 2.1.0-rc.2

* Fix worst base list typings

### 2.1.0-rc.1

* Upgrade dart sdk min version to 3.0.0

### 2.0.1

* Fix inverted condition in `NiceBaseListCubit.removeValuesWhere`
* Add loading opacity to `NiceBaseListLoading`

### 2.0.0

* Apply lints

### 2.0.0-rc.2

* Fixed typings for NiceAuth (form 1.4.20)

### 2.0.0-rc.1

RC for version 2.

* Major base list refactor.
* Dart 3 changes.
* Added some utils.

---

### 1.4.22

* Fix for base list

### 1.4.21

* Lints

### 1.4.20

* Fixed typings for NiceAuth

### 1.4.19

* Added padding to `NiceOnboarding`.

### 1.4.18

* Added safearea in `NiceOnboarding`.

### 1.4.17

* Changed deprecated background theme color usage in onboarding.
* Dart 3.0 deprecation warning fixes

### 1.4.16

* Changed onboarding to comply with Apple's guideline

### 1.4.15

* Added `NiceLocalizationsConfig`

### 1.4.14

* Upgrade firebase version

### 1.4.13

* Page view form: pressing back when on first page will now pop

### 1.4.12

* Onboarding layout fixes

### 1.4.11

* Added absorb pointer and opacity overlay to NiceLoadingOverlay.

### 1.4.10

* Added a NiceSignInConfig with the autofillEmailAndPassword argument to NiceSignIn

### 1.4.9

* Minor UI improvements
*

### 1.4.8

* Added the `loading` option to the `NiceBaseListCubit.load` method.

### 1.4.7

* Remove "raw" argument and move it to a new function.

### 1.4.6

* Added "raw" argument to NiceLocalizations' translate method to return translation as a json object
  if a node is reached instead of a leaf.

### 1.4.5

* Update dependencies

### 1.4.4

* Added batch method to NiceFutureUtils

### 1.4.3

* Update dependencies

### 1.4.2

* Added loadOnInit callback to the NiceBaseList

### 1.4.1

* Fixes for Flutter 3.0

### 1.4.0

* Added onCubitCreated callback to NiceBaseList
* Added onChanged callback to RadioExpandable & RadioExpandableCard

## 1.3.0

* Added RadioExpandableProvider
* Added RadioExpandable
* Added RadioExpandableCard

## 1.2.0

* Added NiceFutureUtils

## 1.1.0

* Added NicePageViewForm
* Added NiceCaseUtils
* Added NiceJwtUtils
* Added NiceAuth
* Added NiceSignIn

## 1.0.0

* Initial release
