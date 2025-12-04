// ignore_for_file: avoid_print
import 'dart:io';

void main() async {
  try {
    // 读取 last_build_time.txt 文件中的时间
    final timeFile = File('last_build_time.txt');
    if (!timeFile.existsSync()) {
      print('错误：找不到 last_build_time.txt 文件');
      return;
    }

    final timeString = await timeFile.readAsString();
    final buildTime = timeString.trim();
    print('上次构建时间：$buildTime');

    // 时间格式已经是 "2025-07-03 01:12"，可以直接使用
    final formattedTime = buildTime;
    print('查询 $formattedTime 之后的提交记录...\n');

    // 执行 git 命令获取指定时间之后的提交记录
    final result = await Process.run(
        'git', ['log', '--since=$formattedTime', '--pretty=format:%H|%ad|%s|%an', '--date=format:%Y-%m-%d %H:%M:%S']);

    if (result.exitCode == 0) {
      final output = result.stdout as String;

      if (output.isEmpty) {
        print('在 $formattedTime 之后没有找到提交记录');
      } else {
        print('找到以下提交记录：\n');
        final lines = output.split('\n');

        for (int i = 0; i < lines.length; i++) {
          final line = lines[i];
          if (line.isNotEmpty) {
            final parts = line.split('|');
            if (parts.length >= 4) {
              final hash = parts[0];
              final date = parts[1];
              final message = parts[2];
              final author = parts[3];

              print('${i + 1}. 提交哈希: ${hash.substring(0, 8)}');
              print('   提交时间: $date');
              print('   提交作者: $author');
              print('   提交信息: $message');
              print('');
            }
          }
        }
      }
    } else {
      print('执行 git 命令时出错：${result.stderr}');
    }
  } catch (e) {
    print('发生错误：$e');
  }
}
