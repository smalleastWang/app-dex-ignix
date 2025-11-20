# IGNIX App

## Build Environment
- Flutter (Use 'FVM')
  - Version: 3.35.2
  - Dart: 3.9.0
- Android(Only Phone)
  - Min / Target Version: 28 / 34 
  - NDK: 27.0.12077973
  - JDK: 17
  - Gradle: 8.9.1
  - Kotlin: 2.1.0
  - Android Studio: Meerkat | 2024.3.1 Patch 1
- iOS(Only Phone)
  - Min Version: iOS 16
  - Swift: 5
  - XCode 16.4(16F6)

## Install FVM
https://fvm.app/documentation/getting-started/installation

## Architecture Mode
+ [Clean Architecture](https://docs.flutter.dev/app-architecture): UseCase, Domain, Data
+ [GetIt](https://pub.dev/packages/get_it): DI 
+ [BLoC](https://pub.dev/packages/flutter_bloc): UI State Manage 
+ [GoRouter](https://pub.dev/packages/go_router) / [GoRouterBuilder](https://pub.dev/packages/go_router_builder): Route And TypeSafe 
+ [FlutterScreenutil](https://pub.dev/packages/flutter_screenutil): Auto adaptation device size

## UI Verify Device
iPhone 13 Pro Max

## Build Script
### 生成APP图标和启动图
flutter pub run flutter_native_splash:create


Clean & Build & ReGenerate code / l10n 
```shell
fvm flutter clean && fvm flutter pub get && fvm dart run build_runner build --delete-conflicting-outputs && fvm flutter gen-l10n
```

Run all available and connected device (Android & iPhone)
```shell
fvm flutter run -d all
```
#### 打包安装
```shell
flutter build apk --flavor sit --dart-define=ENV=sit
flutter install --use-application-binary build/app/outputs/flutter-apk/app-sit-release.apk
```

## Assemble config
Android: ./android/config/KeyStore.info, All key info.

## Code component
Use flutter_gen lib to generate defined code file. 
- assets/color, defined color use xml -> run build script after re generate 'generated/ColorName.gen.dart'
- assets/images, add image file to folder, run build script after re generate 'generated/Assets.gen.dart'
- assets/fonts, add font file to folder, run build script after re generate 'generated/Fonts.gen.dart'

Core And UI component.
- lib/core/surf_app.dart, App
- lib/core/extensions, ext
- lib/core/constants.dart, preference keys defined
- lib/core/env.dart, env defined
- lib/generated, build_runner & flutter_gen generate code
- lib/l10n, text arb
- lib/ui/common/shared, widget create helper

## Declare widget size
For example:  FlutterScreenutil](https://pub.dev/packages/flutter_screenutil)
```dart
SizeBox(
  width: 10.w, -> Adapted to screen width
  height: 20.w -> Adapted to screen width
);

Text(
  'Test',
  style: TextStyle(
    color: Colors.black,
    fontSize: 16.sp, -> Adapter font
  ),
),
```
## Git
### Git Flow
1. create new `feature_xx` from `dev` branch
2. `feature_xx` edit completed, create Pull Request to `dev`
3. Review PR, approval completed, code merge to `dev` 
4. All Feature edit completed in current version, Create `release_xx` branch from `dev`
5. Fixed bugs in `release_xx` branch / Editing new feature in `dev` branch 
6. Upload release to market, merge `release_xx` branch to `master` or `dev`

### Commit Message Type:
- Fixed #notion_task_id 
- New Feature: New features not recorded in notion
- Refactor
- UI Design
- Optimize
- Other

For example:
```text
[Fixed #APP-1]
Desc: $notion title

[New Feature]
Desc: ...
```

### Set git commit template
```shell
git config .commit.template ./.commit_template
```

### 构建 (rps 命令)

```shell
# 工具安装 / 更新
dart pub global activate fvm
dart pub global activate rps
dart pub global activate cider
dart pub global activate fastforge

$ rps bump build            # 1.0.0+1 -> 1.0.0+2
$ git push
$ rps release ios sit
$ rps release ios uat      
$ rps release ios prod
$ rps release ios dist
$ rps release ios v2
$ rps release android prod
$ rps release android aab
```
