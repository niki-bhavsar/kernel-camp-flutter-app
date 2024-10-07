# kernel_camp

Kernel Camp

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

```sh
flutter build appbundle --release --flavor production
```

```sh
flutter run --release --flavor production
```

```sh
flutter build web --dart-define-from-file=.env/prod.json
```
```sh
cd build/web
```
```sh
python3 -m http.server 8000
```

Retrieve iOS Staging App Version
```sh  
xcodebuild -target Runner -showBuildSettings  | grep -i 'MARKETING_VERSION' | sed 's/[ ]*MARKETING_VERSION = //'  
```  

Build AdHoc Production IPA
```sh  
flutter build ipa --release --export-options-plist="ios/ExportOptions-AppStore[PRD].plist"
```

flutter run --flavor dev --dart-define-from-file=.env/prod.json
flutter run --dart-define-from-file=.env/prod.json

zip -r Native-Libs.zip build/app/intermediates/merged_native_libs/productionRelease/out/lib
zip -d Native-Libs.zip "__MACOSX*"