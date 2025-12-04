// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

void main() async {
  try {
    // 读取 un_localizations_text_field.txt 文件
    final unLocalizationsFile = File('un_localizations_text_field.txt');
    final unLocalizationsContent = await unLocalizationsFile.readAsString();
    final unLocalizationsData = jsonDecode(unLocalizationsContent) as Map<String, dynamic>;

    // 读取 app_en.arb 文件
    final appEnFile = File('lib/l10n/app_en.arb');
    final appEnContent = await appEnFile.readAsString();
    final appEnData = jsonDecode(appEnContent) as Map<String, dynamic>;

    // 获取所有需要翻译的键（合并 tl 和 zh 的键）
    final tlKeys = (unLocalizationsData['tl'] as List<dynamic>?)?.cast<String>() ?? <String>[];
    final zhKeys = (unLocalizationsData['zh'] as List<dynamic>?)?.cast<String>() ?? <String>[];
    final allKeys = <String>{...tlKeys, ...zhKeys}.toList()..sort();

    // 创建 CSV 内容
    final csvLines = <String>[];
    csvLines.add('key,en,tl,zh'); // CSV 头部

    for (final key in allKeys) {
      final englishContent = appEnData[key]?.toString() ?? 'NOT FOUND';
      final tlStatus = tlKeys.contains(key) ? 'MISSING' : '';
      final zhStatus = zhKeys.contains(key) ? 'MISSING' : '';

      // 转义 CSV 中的特殊字符
      final escapedEnglish = _escapeCsvValue(englishContent);
      final escapedTl = _escapeCsvValue(tlStatus);
      final escapedZh = _escapeCsvValue(zhStatus);

      csvLines.add('$key,$escapedEnglish,$escapedTl,$escapedZh');
    }

    // 写入 CSV 文件
    final csvFile = File('missing_translations.csv');
    await csvFile.writeAsString(csvLines.join('\n'));

    print('CSV 文件已生成: missing_translations.csv');
    print('总共处理了 ${allKeys.length} 个唯一键');
    print('需要泰语翻译的键: ${tlKeys.length} 个');
    print('需要中文翻译的键: ${zhKeys.length} 个');
  } catch (e) {
    print('错误: $e');
  }
}

/// 转义 CSV 值中的特殊字符
String _escapeCsvValue(String value) {
  // 如果包含逗号、双引号或换行符，需要用双引号包围并转义内部的双引号
  if (value.contains(',') || value.contains('"') || value.contains('\n')) {
    return '"${value.replaceAll('"', '""')}"';
  }
  return value;
}
