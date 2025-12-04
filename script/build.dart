// ignore_for_file: avoid_print
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:crypto/crypto.dart';
import 'package:yaml/yaml.dart';

// 构建结果数据结构
class BuildResult {
  final String env;
  final String buildType;
  final String platform;
  final String? outputPath;
  final bool success;
  final String? error;
  final String? version; // 添加版本号字段

  BuildResult({
    required this.env,
    required this.buildType,
    required this.platform,
    this.outputPath,
    required this.success,
    this.error,
    this.version,
  });
}

// iOS构建结果类
class IosResult {
  final bool success;
  final String? outputFileName;
  final String? error;

  IosResult({required this.success, this.outputFileName, this.error});
}

Future<void> main() async {
  final useFvm = await _checkIfFvmExists();
  final flutterCmd = useFvm ? ['fvm', 'flutter'] : ['flutter'];
  final dartCmd = useFvm ? ['fvm', 'dart'] : ['dart'];

  final buildTypes = await _chooseBuildTypes();
  final platforms = await _choosePlatforms();
  final envs = await _chooseEnv(platforms);
  final androidOutputs = platforms.contains('android') ? await _chooseAndroidOutputs() : <String>[];
  final timestampRaw = DateFormat('yyyyMMdd-HHmm').format(DateTime.now());

  // 构建结果收集
  List<BuildResult> buildResults = [];

  await _cleanAndPrepare(flutterCmd, dartCmd);

  for (final env in envs) {
    // 检查环境和平台的兼容性
    if (env == 'dist' && platforms.contains('android')) {
      print('⚠️  Skipping dist environment for Android (not supported)');
      continue;
    }

    // iOS构建需要在每个环境前执行前置命令
    String? currentIosVersion;
    if (platforms.contains('ios')) {
      print('\n📦 Running iOS pre-build commands for $env...');
      await _runRpsBumpAndPush();
      // 在版本bump后立即获取当前版本号
      currentIosVersion = await _getCurrentVersion();
      print('📋 Current version after bump: v$currentIosVersion');
    }

    // 获取当前环境开始时的版本号（用于Android构建）
    final currentEnvVersion = await _getCurrentVersion();

    for (final buildType in buildTypes) {
      print('\n🔨 Building for ENV=$env, buildType=$buildType...');

      final folderName = '$env-$buildType-$timestampRaw';
      final outputDir = Directory('outputsTarget/$folderName');

      if (!outputDir.existsSync()) {
        outputDir.createSync(recursive: true);
      }

      // Build based on selected platforms and outputs
      if (platforms.contains('android') && env != 'dist') {
        // Build APK if selected
        if (androidOutputs.contains('apk')) {
          final apkResult = await _runFlutterBuild(
            flutterCmd: flutterCmd,
            platform: 'apk',
            buildType: buildType,
            env: env,
          );

          if (apkResult != null) {
            await _moveAndRenameArtifact(
              path: apkResult,
              env: env,
              buildType: buildType,
              timestamp: timestampRaw,
              outputDir: outputDir,
            );

            // 记录Android APK构建结果
            buildResults.add(BuildResult(
              env: env,
              buildType: buildType,
              platform: 'Android APK',
              outputPath: folderName,
              success: true,
              version: currentEnvVersion,
            ));
          } else {
            buildResults.add(BuildResult(
              env: env,
              buildType: buildType,
              platform: 'Android APK',
              success: false,
              error: 'APK build failed',
              version: currentEnvVersion,
            ));
          }
        }

        // Build AAB if selected
        if (androidOutputs.contains('aab')) {
          final aabResult = await _runFlutterBuild(
            flutterCmd: flutterCmd,
            platform: 'appbundle',
            buildType: buildType,
            env: env,
          );

          if (aabResult != null) {
            await _moveAndRenameArtifact(
              path: aabResult,
              env: env,
              buildType: buildType,
              timestamp: timestampRaw,
              outputDir: outputDir,
            );

            // 记录Android AAB构建结果
            buildResults.add(BuildResult(
              env: env,
              buildType: buildType,
              platform: 'Android AAB',
              outputPath: folderName,
              success: true,
              version: currentEnvVersion,
            ));
          } else {
            buildResults.add(BuildResult(
              env: env,
              buildType: buildType,
              platform: 'Android AAB',
              success: false,
              error: 'AAB build failed',
              version: currentEnvVersion,
            ));
          }
        }
      }

      // Build IPA using RPS if iOS platform is selected
      if (platforms.contains('ios')) {
        final iosResult = await _runRpsIosRelease(env);

        if (iosResult.success) {
          // 记录iOS构建结果，使用当前环境的版本号
          buildResults.add(BuildResult(
            env: env,
            buildType: buildType,
            platform: 'iOS',
            outputPath: iosResult.outputFileName,
            success: true,
            version: currentIosVersion,
          ));
        } else {
          buildResults.add(BuildResult(
            env: env,
            buildType: buildType,
            platform: 'iOS',
            success: false,
            error: iosResult.error,
            version: currentIosVersion,
          ));
        }
      }

      // Move mapping file(s) based on selected platforms
      if (platforms.contains('android')) {
        await _moveMappingFiles(env, buildType, outputDir);
      }
      if (platforms.contains('ios')) {
        await _moveIosMappingFiles(outputDir);
      }
    }
  }

  // 输出构建总结
  await _printBuildSummary(buildResults, timestampRaw);

  // 记录构建结束时间到 last_build_time.txt
  await _recordBuildTime();
}

Future<bool> _checkIfFvmExists() async {
  try {
    print('🔍 Checking if FVM is available...');
    final result = await Process.run('fvm', ['--version']).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        print('⚠️  FVM check timed out, using system Flutter');
        return ProcessResult(0, 1, '', 'Timeout');
      },
    );

    if (result.exitCode == 0) {
      print('✅ FVM detected, using FVM Flutter');
      return true;
    } else {
      print('ℹ️  FVM not available, using system Flutter');
      return false;
    }
  } catch (e) {
    print('ℹ️  FVM not found ($e), using system Flutter');
    return false;
  }
}

Future<void> _cleanAndPrepare(List<String> flutterCmd, List<String> dartCmd) async {
  print('🧹 Cleaning and preparing build environment...\n');

  final steps = [
    [...flutterCmd, 'clean'],
    [...flutterCmd, 'pub', 'get'],
    [...dartCmd, 'run', 'build_runner', 'build', '--delete-conflicting-outputs'],
    [...flutterCmd, 'gen-l10n'],
  ];

  for (var cmd in steps) {
    final result = await Process.run(cmd.first, cmd.sublist(1));
    if (result.exitCode != 0) {
      print('❌ Step failed: ${cmd.join(' ')}\n${result.stderr}');
      exit(1);
    }
    print('✅ ${cmd.join(' ')} completed.');
  }
}

Future<void> _runRpsBumpAndPush() async {
  print('⬆️  Running rps bump build...');
  final bumpResult = await Process.run('rps', ['bump', 'build']);
  if (bumpResult.exitCode != 0) {
    print('❌ rps bump build failed:\n${bumpResult.stderr}');
    exit(1);
  }
  print('✅ Version bumped successfully');

  print('📤 Pushing to git...');
  final pushResult = await Process.run('git', ['push']);
  if (pushResult.exitCode != 0) {
    print('❌ git push failed:\n${pushResult.stderr}');
    exit(1);
  }
  print('✅ Git push completed');
}

Future<IosResult> _runRpsIosRelease(String env) async {
  print('▶️ Running: rps release ios $env');
  final result = await Process.run('rps', ['release', 'ios', env]);

  if (result.exitCode != 0) {
    print('❌ RPS iOS release failed for $env:\n${result.stderr}');
    return IosResult(
      success: false,
      error: result.stderr.toString(),
    );
  }

  print('✅ RPS iOS release completed for $env');

  // 显示构建输出
  if (result.stdout.toString().isNotEmpty) {
    print('📋 Build output:\n${result.stdout}');
  }

  // 从输出中提取IPA文件名（根据实际输出格式调整）
  final outputFileName = _extractIpaFileName(result.stdout.toString(), env);

  return IosResult(
    success: true,
    outputFileName: outputFileName,
  );
}

Future<List<String>> _chooseEnv(List<String> platforms) async {
  // 根据平台选择确定可用的环境
  List<String> availableEnvs;

  if (platforms.contains('android') && platforms.contains('ios')) {
    // 如果同时选择了Android和iOS，使用共同的环境
    availableEnvs = ['sit', 'uat', 'prod', 'v2'];
    print('🌐 Select environment (Android + iOS compatible):');
  } else if (platforms.contains('ios')) {
    // 只选择了iOS，支持所有环境包括dist
    availableEnvs = ['sit', 'uat', 'prod', 'dist', 'v2'];
    print('🌐 Select iOS environment:');
  } else {
    // 只选择了Android或其他，不包含dist
    availableEnvs = ['sit', 'uat', 'prod', 'v2'];
    print('🌐 Select Android environment:');
  }

  print('  1. all');
  for (var i = 0; i < availableEnvs.length; i++) {
    print('  ${i + 2}. ${availableEnvs[i]}');
  }
  stdout.write('Enter number: ');
  final input = stdin.readLineSync();
  if (input == '1') return availableEnvs;
  return [availableEnvs[int.parse(input!) - 2]];
}

Future<List<String>> _chooseBuildTypes() async {
  const types = ['release', 'debug', 'profile'];
  print('\n⚙️  Select build type:');
  for (var i = 0; i < types.length; i++) {
    print('  ${i + 1}. ${types[i]}');
  }
  print('  4. all');
  stdout.write('Enter number: ');
  final input = stdin.readLineSync();
  if (input == '4') return types;
  return [types[int.parse(input!) - 1]];
}

Future<List<String>> _choosePlatforms() async {
  const platforms = ['android', 'ios'];
  print('\n📱 Select platforms:');
  for (var i = 0; i < platforms.length; i++) {
    print('  ${i + 1}. ${platforms[i]}');
  }
  print('  3. all');
  stdout.write('Enter number: ');
  final input = stdin.readLineSync();
  if (input == '3') return platforms;
  return [platforms[int.parse(input!) - 1]];
}

Future<List<String>> _chooseAndroidOutputs() async {
  const outputs = ['apk', 'aab'];
  print('\n📱 Select Android outputs:');
  for (var i = 0; i < outputs.length; i++) {
    print('  ${i + 1}. ${outputs[i]}');
  }
  print('  3. all');
  stdout.write('Enter number: ');
  final input = stdin.readLineSync();
  if (input == '3') return outputs;
  return [outputs[int.parse(input!) - 1]];
}

Future<String?> _runFlutterBuild({
  required List<String> flutterCmd,
  required String platform,
  required String buildType,
  required String env,
}) async {
  final args = ['build', platform];

  switch (buildType) {
    case 'debug':
      args.add('--debug');
      break;
    case 'release':
      args.add('--release');
      break;
    case 'profile':
      args.add('--profile');
      break;
  }

  args.add('--dart-define=ENV=$env');
  args.add('--flavor');
  args.add(env);

  print('▶️ Running: ${flutterCmd.join(' ')} ${args.join(' ')}');
  final result = await Process.run(flutterCmd.first, [...flutterCmd.sublist(1), ...args]);

  if (result.exitCode != 0) {
    print('❌ Build failed:\n${result.stderr}');
    return null;
  }

  // Locate build artifact
  switch (platform) {
    case 'apk':
      return 'build/app/outputs/apk/$env/$buildType/app-$env-$buildType.apk';
    case 'appbundle':
      return 'build/app/outputs/bundle/$env${buildType[0].toUpperCase() + buildType.substring(1)}/app-$env-$buildType.aab';
    case 'ios':
      final ipaDir = Directory('build/ios/ipa');
      final ipaFile = ipaDir.existsSync()
          ? ipaDir.listSync().whereType<File>().firstWhere((f) => f.path.endsWith('.ipa'), orElse: () => File(''))
          : File('');
      return ipaFile.existsSync() ? ipaFile.path : null;
    default:
      return null;
  }
}

Future<void> _moveAndRenameArtifact({
  required String? path,
  required String env,
  required String buildType,
  required String timestamp,
  required Directory outputDir,
}) async {
  if (path == null || !File(path).existsSync()) {
    print('⚠️  Output not found: $path');
    return;
  }

  final ext = path.split('.').last;
  final newName = 'surf-$env-$buildType.$ext';
  final newPath = '${outputDir.path}/$newName';

  final newFile = File(path).copySync(newPath);
  print('✅ Output: ${newFile.path}');

  // 如果是 APK 文件，生成 version.info 文件
  if (ext == 'apk' || ext == 'aab') {
    await _generateVersionInfo(newFile, timestamp, outputDir);
  }
}

Future<void> _generateVersionInfo(File apkFile, String timestamp, Directory outputDir) async {
  try {
    // 读取 pubspec.yaml 文件
    final pubspecFile = File('pubspec.yaml');
    if (!pubspecFile.existsSync()) {
      print('⚠️  pubspec.yaml 文件不存在');
      return;
    }

    final pubspecContent = await pubspecFile.readAsString();
    final pubspecYaml = loadYaml(pubspecContent);

    // 解析版本信息
    final version = pubspecYaml['version'] as String;
    final versionParts = version.split('+');
    final versionName = versionParts[0];
    final versionCode = versionParts.length > 1 ? versionParts[1] : '1';

    // 计算文件的 MD5
    final fileBytes = await apkFile.readAsBytes();
    final md5Hash = md5.convert(fileBytes).toString();

    // 生成构建时间
    final buildTime = timestamp;

    // 获取 commit 信息
    final commitInfo = await _getCommitInfo();

    // 判断文件类型
    final fileExtension = apkFile.path.split('.').last.toLowerCase();
    final fileType = fileExtension == 'apk'
        ? 'APK'
        : fileExtension == 'aab'
            ? 'AAB'
            : fileExtension.toUpperCase();

    // 检查是否已经存在 version.txt 文件
    final versionInfoFile = File('${outputDir.path}/version.txt');
    String existingContent = '';

    if (versionInfoFile.existsSync()) {
      existingContent = await versionInfoFile.readAsString();
      print('📋 Found existing version.txt, appending $fileType MD5 info...');
    } else {
      print('📋 Creating new version.txt with $fileType MD5 info...');
    }

    // 构建新的 MD5 信息
    final newMd5Info = '$fileType MD5: $md5Hash';

    // 创建或更新 version.info 文件内容
    String versionInfo;
    if (existingContent.isNotEmpty) {
      // 如果已有内容，检查是否已经包含基本信息
      if (existingContent.contains('App Version Name:')) {
        // 只添加新的 MD5 信息
        // 在第一行后插入新的 MD5 信息
        final lines = existingContent.split('\n');
        final updatedLines = <String>[];

        // 添加现有的 MD5 信息（如果有的话）
        bool foundFirstMd5 = false;
        for (final line in lines) {
          if (line.contains(' MD5:') && !foundFirstMd5) {
            updatedLines.add(line);
            updatedLines.add(newMd5Info);
            foundFirstMd5 = true;
          } else if (!line.contains(' MD5:') || foundFirstMd5) {
            updatedLines.add(line);
          }
        }

        // 如果没有找到任何 MD5 信息，在版本信息后添加
        if (!foundFirstMd5) {
          final insertIndex = lines.indexWhere((line) => line.contains('App Version Name:'));
          if (insertIndex != -1) {
            updatedLines.insert(0, newMd5Info);
          }
        }

        versionInfo = updatedLines.join('\n');
      } else {
        // 如果内容不完整，重新生成完整内容
        versionInfo = '''$newMd5Info
App Version Name: $versionName
App Version Code: $versionCode
Build Time: $buildTime

$commitInfo''';
      }
    } else {
      // 新建文件
      versionInfo = '''$newMd5Info
App Version Name: $versionName
App Version Code: $versionCode
Build Time: $buildTime

$commitInfo''';
    }

    // 写入 version.txt 文件
    await versionInfoFile.writeAsString(versionInfo);

    print('📋 Version info file updated: ${versionInfoFile.path}');
  } catch (e) {
    print('❌ Failed to generate version.info: $e');
  }
}

Future<String> _getCommitInfo() async {
  try {
    print('📋 获取提交信息...');

    // 执行 get_commit_message.dart 脚本
    final result = await Process.run('dart', ['script/get_commit_message.dart']);

    if (result.exitCode == 0) {
      final output = result.stdout as String;
      return 'Commit Information:\n$output';
    } else {
      print('⚠️  获取提交信息时出错: ${result.stderr}');
      return 'Commit Information:\n无法获取提交信息';
    }
  } catch (e) {
    print('⚠️  获取提交信息时出错: $e');
    return 'Commit Information:\n无法获取提交信息';
  }
}

Future<void> _moveMappingFiles(String env, String buildType, Directory outputDir) async {
  final androidMappingDir =
      Directory('build/app/outputs/mapping/$env${buildType[0].toUpperCase() + buildType.substring(1)}');

  if (androidMappingDir.existsSync()) {
    final dest = Directory('${outputDir.path}/mapping');
    _copyDirectory(androidMappingDir, dest);
    print('🗺️  Android mapping/ folder copied.');
  }
}

void _copyDirectory(Directory source, Directory destination) {
  if (!destination.existsSync()) {
    destination.createSync(recursive: true);
  }

  for (var entity in source.listSync(recursive: true)) {
    final relativePath = entity.path.substring(source.path.length + 1);
    final newPath = '${destination.path}/$relativePath';

    if (entity is File) {
      File(newPath).createSync(recursive: true);
      entity.copySync(newPath);
    } else if (entity is Directory) {
      Directory(newPath).createSync(recursive: true);
    }
  }
}

Future<void> _moveIosMappingFiles(Directory outputDir) async {
  final iosDsymDir = Directory('build/ios/archive/Runner.xcarchive/dSYMs');

  if (iosDsymDir.existsSync()) {
    final destDir = Directory('${outputDir.path}/dSYMs');
    iosDsymDir.renameSync(destDir.path);
    print('🗺️  iOS dSYM folder moved.');
  }
}

// 从RPS输出中提取IPA文件名
String _extractIpaFileName(String output, String env) {
  // 这里需要根据实际的RPS输出格式来解析
  // 假设输出格式包含类似 "Generated: surf-uat-release.ipa" 的信息
  final regex = RegExp(r'Generated:\s*(.+\.ipa)', multiLine: true);
  final match = regex.firstMatch(output);

  if (match != null) {
    return match.group(1)!;
  }

  // 如果解析不到，返回默认格式
  return 'surf-$env-release.ipa';
}

// 获取当前版本号的函数
Future<String> _getCurrentVersion() async {
  try {
    final pubspecFile = File('pubspec.yaml');
    if (!pubspecFile.existsSync()) {
      return 'unknown';
    }

    final pubspecContent = await pubspecFile.readAsString();
    final pubspecYaml = loadYaml(pubspecContent);

    final version = pubspecYaml['version'] as String;
    return version;
  } catch (e) {
    return 'unknown';
  }
}

// 构建总结输出函数
Future<void> _printBuildSummary(List<BuildResult> buildResults, String timestamp) async {
  print('\n${'=' * 60}');
  print('📋 构建总结报告');
  print('=' * 60);
  print('🕐 构建时间: $timestamp');
  print('📊 总计构建: ${buildResults.length} 个');

  final successCount = buildResults.where((r) => r.success).length;
  final failureCount = buildResults.where((r) => !r.success).length;

  print('✅ 成功: $successCount 个');
  print('❌ 失败: $failureCount 个');

  if (buildResults.isNotEmpty) {
    print('\n📁 构建详情:');
    print('-' * 60);

    // 按平台分组显示
    final androidResults = buildResults.where((r) => r.platform.startsWith('Android')).toList();
    final iosResults = buildResults.where((r) => r.platform == 'iOS').toList();

    // Android 结果
    if (androidResults.isNotEmpty) {
      print('\n🤖 Android 构建结果:');
      for (final result in androidResults) {
        final status = result.success ? '✅' : '❌';
        final platformInfo = result.platform == 'Android APK' ? 'APK' : 'AAB';
        final version = result.version ?? 'unknown';

        if (result.success) {
          // Android 显示各自的版本号
          print('  $status [${result.env}-${result.buildType}] $platformInfo → ${result.outputPath} (v$version)');
        } else {
          print('  $status [${result.env}-${result.buildType}] $platformInfo → 构建失败: ${result.error}');
        }
      }
    }

    // iOS 结果
    if (iosResults.isNotEmpty) {
      print('\n🍎 iOS 构建结果:');
      for (final result in iosResults) {
        final status = result.success ? '✅' : '❌';
        final version = result.version ?? 'unknown';

        if (result.success) {
          // iOS 显示带版本号的文件名，去除.ipa后缀
          final fileName = result.outputPath?.replaceAll('.ipa', '') ?? 'unknown';
          print('  $status [${result.env}-${result.buildType}] IPA → $fileName (v$version)');
        } else {
          print('  $status [${result.env}-${result.buildType}] IPA → 构建失败: ${result.error}');
        }
      }
    }
  }

  print('\n${'=' * 60}');

  if (failureCount > 0) {
    print('⚠️  注意: 有 $failureCount 个构建失败，请检查上述详情');
  } else {
    print('🎉 所有构建均已成功完成！');
  }

  print('=' * 60);
}

Future<void> _recordBuildTime() async {
  try {
    final now = DateTime.now();
    final timeString = DateFormat('yyyy-MM-dd HH:mm').format(now);

    final timeFile = File('last_build_time.txt');
    await timeFile.writeAsString(timeString);

    print('⏰ 记录构建时间: $timeString');
  } catch (e) {
    print('⚠️  记录构建时间时出错: $e');
  }
}
