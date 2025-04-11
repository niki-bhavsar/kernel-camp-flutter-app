**<h1 align=center>Kernel Camp</h1>**

<p align="center">
<a href="https://camp.kernelequity.com/"><img src="https://img.shields.io/website?style=for-the-badge&url=https://camp.kernelequity.com/" alt="Web App"></a>
<a href="https://testflight.apple.com/join/SdBFscu7"><img src="https://img.shields.io/badge/App_Store-0D96F6?style=for-the-badge&logo=app-store&logoColor=white" alt="App Store"></a>
<a href="https://play.google.com/store/apps/details?id=com.kernelequity.camp"><img src="https://img.shields.io/badge/Google_Play-414141?style=for-the-badge&logo=google-play&logoColor=white" alt="Play Store"></a>

<p align="center">
<a href="https://flutter.dev/"><img src="https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white" alt="Web App"></a>
<a href="https://dart.dev/"><img src="https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white" alt="Web App"></a>
<a href="https://github.com/Kernel-Equity/kernel-camp-flutter-app/actions"><img src="https://img.shields.io/badge/github%20actions-%232671E5.svg?style=for-the-badge&logo=githubactions&logoColor=white" alt="Web App"></a>
<a href="https://www.figma.com/design/6IOdLbVyOOC9iP49kVg2h6/Kernel-Camp?node-id=0-1&t=qb3lcvSRUunNe41w-1"><img src="https://img.shields.io/badge/figma-%23F24E1E.svg?style=for-the-badge&logo=figma&logoColor=white" alt="Web App"></a>
</p>

## Getting Started

##### 1. Download packages
  ```sh
  flutter pub get
  ```

##### 2. Run Android App
  ```sh
  flutter run --flavor production
  ```

##### 3. Run iOS App
  ```sh
  flutter run --flavor 'KernelCamp[PRD]'
  ```

##### 4. Run Web App
  ```sh
  flutter run
  ```

##### 4. MacOS Desktop

1. Install [appdmg](https://www.npmjs.com/package/appdmg). This is one time setup
    ```sh
    npm install -g appdmg
    ```

2. Build macos app
    ```sh
    flutter build macos
    ```
3. Generate Icns from app logo
   https://cloudconvert.com/png-to-icns

4. Generate dmg installer file
    ```sh
    appdmg "installer/macos/config.json" "Kernel Camp.dmg"
    ```


## Code Guidelines

##### 1. Performs static code analysis
  ```sh
  dart analyze --fatal-infos
  ```

##### 2. Check Dart formatting guidelines
  ```sh
  dart format --line-length 100 lib
  ```

## Fastlane

##### 1. Deploy Playstore (google_play_service_account.json should present in android directory)
  ```sh
  cd android && bundle exec fastlane playstore_deploy config:production
  ```

##### 2. Deploy AppStore (app_store_connect_api_key.p8 should present in ios directory)
  ```sh
  fastlane appstore_deploy config:production app_store_connect_api_key_id:? app_store_connect_api_issuer_id:?
  ```


## Prepare App Build

##### 1. Android App

-  Build android apk
    ```sh
    flutter build apk --flavor production
    ```

- Build android app bundle
    ```sh
    flutter build appbundle --flavor production
    ```    

##### 2. iOS App

- Build macos app
    ```sh
    flutter build ios --flavor 'KernelCamp[PRD]'
    ```

- Retrieve iOS Staging App Version
    ```sh  
    xcodebuild -target Runner -scheme 'KernelCamp[PRD]' -showBuildSettings  | grep -i 'MARKETING_VERSION' | sed 's/[ ]*MARKETING_VERSION = //'
    ```  

- Build AdHoc Production IPA
    ```sh  
    flutter build ipa --release --export-options-plist="ios/ExportOptions-AppStore[PRD].plist"
    ```

##### 3. Web App - Firebase Hosting

-  Build web app
    ```sh
    flutter build web
    ```

-  Install Firebase Tools
    ```sh
    npm install -g firebase-tools
    ```

-  Login to Firebase
    ```sh
    firebase login --reauth
    ```

- Deploy changes
    ```sh
    firebase deploy --only hosting
    ```

##### 4. Web App - Local Deployment

-  Build web app
    ```sh
    flutter build web
    ```

-  Open web build directory
    ```sh
    cd build/web
    ```

-  Deploy changes
    ```sh
    python3 -m http.server 8000
    ```