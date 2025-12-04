// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

final stringLiteralRegex = RegExp(r'''(['"])(?:(?=(\\?))\2.)*?\1''');
final skipLineRegex = RegExp(r'^\s*(import|export|part)\s');
final importPartRegex = RegExp(r'^\s*(import|part)\s');
final skipFilePattern = RegExp(r'\.(g|freezed)\.dart$');
final commentLine = RegExp(r'^\s*\/\/');
final blockCommentStart = RegExp(r'\/\*');
final blockCommentEnd = RegExp(r'\*\/');
final annotationRegex = RegExp(r'@[a-zA-Z_][a-zA-Z0-9_]*(\([^)]*\))?');

// 排除的目录列表 - 添加generated目录
final excludedDirectories = ['generated'];

void main(List<String> args) async {
  final projectDir = Directory('${Directory.current.path}${Platform.pathSeparator}lib');
  final dartFiles = <File>[];

  print('🔍 正在扫描 lib 目录下的 Dart 文件（排除 ${excludedDirectories.join(', ')}）...');

  await for (var entity in projectDir.list(recursive: true)) {
    if (entity is File &&
        entity.path.endsWith('.dart') &&
        !skipFilePattern.hasMatch(entity.path) &&
        !_isInExcludedDirectory(entity.path)) {
      dartFiles.add(entity);
    }
  }

  print('📄 发现 Dart 文件数量: ${dartFiles.length}');
  final results = <Map<String, dynamic>>[];

  for (var file in dartFiles) {
    final lines = await file.readAsLines();
    bool inBlockComment = false;
    bool inImportPart = false;

    // 使用绝对路径
    final absolutePath = file.path;

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      final lineNumber = i + 1; // 行号从1开始

      // 处理块注释 - 改进版本
      String processedLine = _removeComments(line, inBlockComment);

      // 更新块注释状态
      inBlockComment = _updateBlockCommentState(line, inBlockComment);

      // 如果处理后的行为空或只有空白字符，跳过
      if (processedLine.trim().isEmpty) {
        continue;
      }

      // 检查并处理 import/part 语句 - 改进版本
      final importPartState = _processImportPartLine(processedLine, inImportPart);
      inImportPart = importPartState['inImportPart'] as bool;

      // 如果在 import/part 语句中，跳过
      if (importPartState['shouldSkip'] as bool) {
        continue;
      }

      // 检查整行是否为注解
      if (_isAnnotationLine(processedLine)) {
        continue;
      }

      // 在原始行上进行字符串匹配，但需要验证位置是否有效
      final matches = stringLiteralRegex.allMatches(line);
      for (final match in matches) {
        final literal = match.group(0)!;

        // 检查这个字符串是否在应该排除的区域中（注释、import等）
        if (_isStringInExcludedArea(line, match.start, match.end, inBlockComment)) {
          continue;
        }

        if (literal.length > 2 &&
            !_isLikelyPathOrKey(literal) &&
            !_isOnlyVariableInterpolation(literal) &&
            !_isRegexPattern(literal) &&
            !_isTimeFormatPattern(literal) &&
            !_isInAnnotation(line, match.start) &&
            !_isOnlyNumbersOrSymbols(literal) &&
            !_isMapKey(line, match.start, match.end) &&
            !_isInTernaryExpression(line, match.start, match.end) &&
            !_isInStringInterpolation(line, match.start, match.end) &&
            !_isTestString(literal) &&
            !_isApiEndpoint(literal)) {
          results.add({
            'content': literal,
            'file': absolutePath,
            'line': lineNumber,
            'column': match.start + 1,
            'fullLine': line.trim(),
          });
        }
      }
    }
  }

  print('\n✅ 提取到可能的硬编码文案：${results.length} 条');
  for (final item in results) {
    // 使用 VSCode 风格的格式：file://path:line:column
    final clickableLink = 'file://${item['file']}:${item['line']}:${item['column']}';
    print('$clickableLink - ${item['content']}');
  }

  final output = File('script/hardcoded_strings.json');
  await output.writeAsString(JsonEncoder.withIndent('  ').convert(results));
  print('\n📁 结果已保存到 script/hardcoded_strings.json');
}

/// 检查文件路径是否在排除目录中
bool _isInExcludedDirectory(String filePath) {
  return excludedDirectories.any((dir) =>
  filePath.contains('${Platform.pathSeparator}$dir${Platform.pathSeparator}') ||
      filePath.endsWith('${Platform.pathSeparator}$dir'));
}

/// 处理 import/part 语句，返回状态信息
Map<String, bool> _processImportPartLine(String line, bool currentInImportPart) {
  final trimmedLine = line.trim();

  // 检查是否是 import 或 part 语句的开始
  if (importPartRegex.hasMatch(trimmedLine)) {
    // 检查是否在同一行结束（包含分号）
    if (trimmedLine.endsWith(';')) {
      // 单行的 import/part 语句，跳过但不改变状态
      return {'inImportPart': currentInImportPart, 'shouldSkip': true};
    } else {
      // 多行的 import/part 语句开始
      return {'inImportPart': true, 'shouldSkip': true};
    }
  }

  // 如果当前在 import/part 语句中
  if (currentInImportPart) {
    // 检查是否结束（包含分号）
    if (trimmedLine.endsWith(';')) {
      // import/part 语句结束
      return {'inImportPart': false, 'shouldSkip': true};
    } else {
      // 仍在 import/part 语句中
      return {'inImportPart': true, 'shouldSkip': true};
    }
  }

  // 检查是否是其他应该跳过的语句（export）
  if (skipLineRegex.hasMatch(trimmedLine)) {
    return {'inImportPart': currentInImportPart, 'shouldSkip': true};
  }

  // 正常的代码行
  return {'inImportPart': false, 'shouldSkip': false};
}

/// 检查字符串是否在应该排除的区域中（注释、import/part等）
bool _isStringInExcludedArea(String line, int stringStart, int stringEnd, bool inBlockComment) {
  // 1. 检查是否在块注释中
  if (inBlockComment) {
    // 检查字符串是否在块注释结束之前
    final blockEndIndex = line.indexOf('*/');
    if (blockEndIndex == -1 || stringStart < blockEndIndex) {
      return true;
    }
  }

  // 2. 检查是否在同一行的块注释中
  if (_isInSameLineBlockComment(line, stringStart, stringEnd)) {
    return true;
  }

  // 3. 检查是否在单行注释中（//后面）
  if (_isInSingleLineComment(line, stringStart)) {
    return true;
  }

  // 4. 检查是否在import/part语句中
  if (_isInImportPartStatement(line, stringStart)) {
    return true;
  }

  // 5. 检查是否在注解中
  if (_isInAnnotation(line, stringStart)) {
    return true;
  }

  return false;
}

/// 检查字符串是否在同一行的块注释中
bool _isInSameLineBlockComment(String line, int stringStart, int stringEnd) {
  int searchPos = 0;

  while (searchPos < line.length) {
    final blockStartIndex = line.indexOf('/*', searchPos);
    if (blockStartIndex == -1 || blockStartIndex > stringStart) {
      break;
    }

    // 检查块注释开始标记是否在字符串内部
    if (_isInStringLiteral(line, blockStartIndex)) {
      searchPos = blockStartIndex + 2;
      continue;
    }

    final blockEndIndex = line.indexOf('*/', blockStartIndex + 2);
    if (blockEndIndex != -1) {
      // 同一行有完整的块注释
      if (stringStart >= blockStartIndex && stringEnd <= blockEndIndex + 2) {
        return true;
      }
      searchPos = blockEndIndex + 2;
    } else {
      // 块注释在这一行开始但没有结束
      if (stringStart >= blockStartIndex) {
        return true;
      }
      break;
    }
  }

  return false;
}

/// 检查字符串是否在单行注释中
bool _isInSingleLineComment(String line, int stringStart) {
  final commentIndex = line.indexOf('//');
  if (commentIndex != -1 && commentIndex < stringStart) {
    // 检查 // 是否在字符串内部
    if (!_isInStringLiteral(line, commentIndex)) {
      return true;
    }
  }
  return false;
}

/// 检查字符串是否在import/part语句中
bool _isInImportPartStatement(String line, int stringStart) {
  final trimmedLine = line.trim();

  // 检查是否是import/part/export语句
  if (skipLineRegex.hasMatch(trimmedLine)) {
    return true;
  }

  return false;
}

/// 移除行中的注释内容，返回不包含注释的部分
String _removeComments(String line, bool inBlockComment) {
  if (inBlockComment) {
    // 如果在块注释中，查找块注释结束标记
    final endIndex = line.indexOf('*/');
    if (endIndex != -1) {
      // 找到块注释结束，处理剩余部分
      final remaining = line.substring(endIndex + 2);
      return _removeComments(remaining, false);
    } else {
      // 整行都在块注释中
      return '';
    }
  }

  String result = line;

  // 处理单行注释 //
  final singleCommentIndex = line.indexOf('//');
  if (singleCommentIndex != -1) {
    // 检查 // 是否在字符串内部
    if (!_isInStringLiteral(line, singleCommentIndex)) {
      result = line.substring(0, singleCommentIndex);
    }
  }

  // 处理块注释开始 /*
  final blockCommentIndex = result.indexOf('/*');
  if (blockCommentIndex != -1) {
    // 检查 /* 是否在字符串内部
    if (!_isInStringLiteral(result, blockCommentIndex)) {
      final beforeComment = result.substring(0, blockCommentIndex);
      final afterCommentStart = result.substring(blockCommentIndex + 2);

      // 查找同一行中的结束标记
      final endIndex = afterCommentStart.indexOf('*/');
      if (endIndex != -1) {
        // 同一行中有完整的块注释
        final afterComment = afterCommentStart.substring(endIndex + 2);
        result = beforeComment + _removeComments(afterComment, false);
      } else {
        // 块注释开始但未结束
        result = beforeComment;
      }
    }
  }

  return result;
}

/// 更新块注释状态
bool _updateBlockCommentState(String line, bool currentState) {
  bool inBlockComment = currentState;

  int searchStart = 0;
  while (searchStart < line.length) {
    if (!inBlockComment) {
      // 查找块注释开始
      final startIndex = line.indexOf('/*', searchStart);
      if (startIndex != -1 && !_isInStringLiteral(line, startIndex)) {
        inBlockComment = true;
        searchStart = startIndex + 2;

        // 检查同一行是否有结束标记
        final endIndex = line.indexOf('*/', searchStart);
        if (endIndex != -1 && !_isInStringLiteral(line, endIndex)) {
          inBlockComment = false;
          searchStart = endIndex + 2;
        } else {
          break;
        }
      } else {
        break;
      }
    } else {
      // 查找块注释结束
      final endIndex = line.indexOf('*/', searchStart);
      if (endIndex != -1) {
        inBlockComment = false;
        searchStart = endIndex + 2;
      } else {
        break;
      }
    }
  }

  return inBlockComment;
}

/// 检查指定位置是否在字符串字面量内部
bool _isInStringLiteral(String line, int position) {
  bool inSingleQuote = false;
  bool inDoubleQuote = false;
  bool escaped = false;

  for (int i = 0; i < position && i < line.length; i++) {
    final char = line[i];

    if (escaped) {
      escaped = false;
      continue;
    }

    if (char == '\\') {
      escaped = true;
      continue;
    }

    if (char == "'" && !inDoubleQuote) {
      inSingleQuote = !inSingleQuote;
    } else if (char == '"' && !inSingleQuote) {
      inDoubleQuote = !inDoubleQuote;
    }
  }

  return inSingleQuote || inDoubleQuote;
}

/// 检查整行是否为注解
bool _isAnnotationLine(String line) {
  final trimmedLine = line.trim();

  // @开头的行
  if (trimmedLine.startsWith('@')) {
    return true;
  }

  // 包含注解的行（注解后可能有其他代码）
  if (annotationRegex.hasMatch(trimmedLine)) {
    return true;
  }

  return false;
}

bool _isLikelyPathOrKey(String value) {
  final v = value.substring(1, value.length - 1); // remove quotes
  return v.contains('/') ||
      v.contains('\\') ||
      v.endsWith('.dart') ||
      v.contains('package:') ||
      v.contains('.') && !v.contains(' ') ||
      v.contains('_') && !v.contains(' ') ||
      v.startsWith('http') ||
      v.startsWith('assets/') ||
      v.startsWith('images/') ||
      v.startsWith('fonts/');
}

/// 检查字符串是否只包含变量插值（如 "$xx", "${xx}" 等）
bool _isOnlyVariableInterpolation(String value) {
  final v = value.substring(1, value.length - 1); // remove quotes

  // 如果字符串为空，不是变量插值
  if (v.isEmpty) {
    return false;
  }

  // 检查是否只包含 $ 和变量名
  final interpolationRegex = RegExp(r'^\$\{?[\w_]+\}?$');

  // 检查完整匹配
  if (interpolationRegex.hasMatch(v)) {
    return true;
  }

  // 检查是否完全由变量插值组成（可能有多个变量）
  final allInterpolationRegex = RegExp(r'^(\$\{?[\w_]+\}?)+$');
  return allInterpolationRegex.hasMatch(v);
}

/// 检查字符串是否为正则表达式模式
bool _isRegexPattern(String value) {
  final v = value.substring(1, value.length - 1); // remove quotes

  // 如果字符串为空，不是正则
  if (v.isEmpty) {
    return false;
  }

  // 正则表达式常见特征
  final regexCharacters = [
    r'\^', r'\$', // 锚点
    r'\*', r'\+', r'\?', // 量词
    r'\[', r'\]', // 字符类
    r'\{', r'\}', // 重复次数
    r'\(', r'\)', // 分组
    r'\|', // 或操作符
    r'\\[a-zA-Z]', // 转义字符如 \d, \w, \s 等
  ];

  // 检查是否包含多个正则特征
  int regexFeatureCount = 0;
  for (final feature in regexCharacters) {
    if (RegExp(feature).hasMatch(v)) {
      regexFeatureCount++;
    }
  }

  // 如果包含2个或以上正则特征，可能是正则表达式
  if (regexFeatureCount >= 2) {
    return true;
  }

  // 检查常见的正则模式
  final commonRegexPatterns = [
    RegExp(r'\\[dwsWDS]'), // \d, \w, \s 等
    RegExp(r'\[\^?[a-zA-Z0-9\-]+\]'), // 字符类 [a-z], [^a-z] 等
    RegExp(r'\{[\d,]+\}'), // 重复次数 {1,3}
    RegExp(r'\(\?\:'), // 非捕获组 (?:
    RegExp(r'\(\?\!'), // 负向先行断言 (?!
    RegExp(r'\(\?\='), // 正向先行断言 (?=
  ];

  // 如果匹配任何常见正则模式
  for (final pattern in commonRegexPatterns) {
    if (pattern.hasMatch(v)) {
      return true;
    }
  }

  return false;
}

/// 检查字符串是否为时间格式化模式
bool _isTimeFormatPattern(String value) {
  final v = value.substring(1, value.length - 1); // remove quotes

  // 如果字符串为空，不是时间格式
  if (v.isEmpty) {
    return false;
  }

  // 时间格式化字符
  final timeFormatChars = ['y', 'Y', 'M', 'd', 'D', 'H', 'h', 'm', 's', 'S', 'a', 'A', 'E'];
  final separators = ['-', '/', ':', ' ', '.', ','];

  // 统计时间格式字符的出现次数
  int timeCharCount = 0;
  for (final char in timeFormatChars) {
    if (v.contains(char)) {
      timeCharCount++;
    }
  }

  // 检查是否包含分隔符
  bool hasSeparator = separators.any((sep) => v.contains(sep));

  // 如果包含2个或以上时间格式字符，且有分隔符，可能是时间格式
  if (timeCharCount >= 2 && hasSeparator) {
    return true;
  }

  // 检查常见的时间格式模式
  final commonTimePatterns = [
    RegExp(r'^[yY]{2,4}[-/][mM]{1,2}[-/][dD]{1,2}$'), // yyyy-MM-dd, yyyy/MM/dd
    RegExp(r'^[dD]{1,2}[-/][mM]{1,2}[-/][yY]{2,4}$'), // dd-MM-yyyy, dd/MM/yyyy
    RegExp(r'^[mM]{1,2}[-/][dD]{1,2}[-/][yY]{2,4}$'), // MM-dd-yyyy, MM/dd/yyyy
    RegExp(r'^[Hh]{1,2}:[mM]{1,2}(:[sS]{1,2})?( ?[aA][mM]?[pP]?[mM]?)?$'), // HH:mm:ss, hh:mm AM/PM
    RegExp(r'^[yY]{2,4}[-/][mM]{1,2}[-/][dD]{1,2}[ T][Hh]{1,2}:[mM]{1,2}(:[sS]{1,2})?$'), // yyyy-MM-dd HH:mm:ss
    RegExp(r'^[EeE]{3,4},? [mM]{3,4} [dD]{1,2},? [yY]{4}$'), // EEE, MMM dd, yyyy
    RegExp(r'^[mM]{3,4} [dD]{1,2},? [yY]{4}$'), // MMM dd, yyyy
    RegExp(r'^[yY]{4}年[mM]{1,2}月[dD]{1,2}日$'), // 中文日期格式
    RegExp(r'^[mM]{1,2}月[dD]{1,2}日$'), // 中文月日格式
  ];

  // 如果匹配任何常见时间格式模式
  for (final pattern in commonTimePatterns) {
    if (pattern.hasMatch(v)) {
      return true;
    }
  }

  // 检查是否主要由时间格式字符和分隔符组成
  final cleanedValue = v.replaceAll(RegExp(r'[yYMdDHhmsSSaAeE\-/: .,]'), '');
  if (cleanedValue.length <= 2 && timeCharCount >= 2) {
    return true;
  }

  return false;
}

/// 检查字符串是否在注解中 - 增强版本
bool _isInAnnotation(String line, int stringPosition) {
  final trimmedLine = line.trim();

  // 检查行是否以@开头（注解）
  if (trimmedLine.startsWith('@')) {
    return true;
  }

  // 检查字符串前面是否有@符号（可能在同一行）
  final beforeString = line.substring(0, stringPosition);

  // 查找最后一个@符号
  final atIndex = beforeString.lastIndexOf('@');
  if (atIndex != -1) {
    // 检查@符号到字符串之间是否只有注解名称和参数
    final afterAt = line.substring(atIndex + 1, stringPosition);

    // 更严格的注解模式检查
    final annotationPattern = RegExp(r'^[a-zA-Z_][a-zA-Z0-9_]*(\s*\(\s*[^)]*)?$');
    if (annotationPattern.hasMatch(afterAt.trim())) {
      return true;
    }

    // 检查是否在注解参数中
    final paramPattern = RegExp(r'^[a-zA-Z_][a-zA-Z0-9_]*\s*\([^)]*$');
    if (paramPattern.hasMatch(afterAt.trim())) {
      return true;
    }
  }

  return false;
}

/// 检查字符串是否只包含数字或符号
bool _isOnlyNumbersOrSymbols(String value) {
  final v = value.substring(1, value.length - 1); // remove quotes

  // 如果字符串为空，不算纯数字或符号
  if (v.isEmpty) {
    return false;
  }

  // 检查是否为纯数字（包括小数点、正负号）
  final numberRegex = RegExp(r'^[+\-]?\d*\.?\d+$');
  if (numberRegex.hasMatch(v)) {
    return true;
  }

  // 检查是否为纯数字（不包括小数点，如 "0", "123"）
  final pureNumberRegex = RegExp(r'^[+\-]?\d+$');
  if (pureNumberRegex.hasMatch(v)) {
    return true;
  }

  // 检查是否为纯符号（包括空格）
  final symbolRegex = RegExp(r'^[^\w]+$');
  if (symbolRegex.hasMatch(v)) {
    return true;
  }

  // 检查常见的纯符号组合（包括空格）
  final commonSymbols = [
    '+', '-', '*', '/', '=', '!', '@', '#', '\$', '%', '^', '&',
    '(', ')', '[', ']', '{', '}', '|', '\\', ':', ';', '<', '>',
    ',', '.', '?', '~', '`', '_', ' ', '\t', '\n', '\r' // 添加空白字符
  ];

  // 如果字符串只包含这些符号和空白字符，认为是纯符号
  final cleanedValue = v.split('').where((char) => !commonSymbols.contains(char)).join('');
  if (cleanedValue.isEmpty && v.isNotEmpty) {
    return true;
  }

  return false;
}

/// 检查字符串是否为 map 的 key（如 map['key'] 形式）
bool _isMapKey(String line, int stringStart, int stringEnd) {
  // 检查字符串前面是否有 '['
  if (stringStart > 0 && line[stringStart - 1] == '[') {
    // 检查字符串后面是否有 ']'
    if (stringEnd < line.length && line[stringEnd] == ']') {
      return true;
    }
  }

  // 检查更复杂的情况，可能有空格
  final beforeString = line.substring(0, stringStart).trim();
  final afterString = line.substring(stringEnd).trim();

  // 检查前面是否以 '[' 结尾
  if (beforeString.endsWith('[')) {
    // 检查后面是否以 ']' 开头
    if (afterString.startsWith(']')) {
      return true;
    }
  }

  return false;
}

/// 检查字符串是否在三元表达式中
bool _isInTernaryExpression(String line, int stringStart, int stringEnd) {
  // 在字符串前面查找最近的 ? 和 :
  int questionMarkIndex = -1;
  int colonIndex = -1;

  // 从字符串位置向前搜索
  for (int i = stringStart - 1; i >= 0; i--) {
    if (line[i] == '?' && questionMarkIndex == -1) {
      questionMarkIndex = i;
    }
    if (line[i] == ':' && colonIndex == -1) {
      colonIndex = i;
    }
    // 如果遇到了分号、大括号等语句分隔符，停止搜索
    if (line[i] == ';' || line[i] == '{' || line[i] == '}') {
      break;
    }
  }

  // 在字符串后面查找最近的 ? 和 :
  for (int i = stringEnd; i < line.length; i++) {
    if (line[i] == '?' && questionMarkIndex == -1) {
      questionMarkIndex = i;
    }
    if (line[i] == ':' && colonIndex == -1) {
      colonIndex = i;
    }
    // 如果遇到了分号、大括号等语句分隔符，停止搜索
    if (line[i] == ';' || line[i] == '{' || line[i] == '}') {
      break;
    }
  }

  // 如果找到了 ? 和 :，且顺序正确，则可能在三元表达式中
  if (questionMarkIndex != -1 && colonIndex != -1 && questionMarkIndex < colonIndex) {
    // 检查字符串是否在 ? 和 : 之间（true 分支）
    if (stringStart > questionMarkIndex && stringEnd < colonIndex) {
      return true;
    }
    // 检查字符串是否在 : 之后（false 分支）
    if (stringStart > colonIndex) {
      // 确保这个字符串很可能是三元表达式的一部分
      // 通常三元表达式中的字符串都比较短
      final content = line.substring(stringStart + 1, stringEnd - 1); // 去掉引号
      if (content.length <= 5) {
        // 短字符串更可能是三元表达式的值
        return true;
      }
    }
  }

  return false;
}

/// 检查字符串是否在字符串插值 ${} 内部
bool _isInStringInterpolation(String line, int stringStart, int stringEnd) {
  // 查找最近的 ${ 和 }
  int dollarBraceStart = -1;
  int braceEnd = -1;

  // 从字符串位置向前搜索最近的 ${
  for (int i = stringStart - 1; i >= 0; i--) {
    if (i > 0 && line[i] == '{' && line[i - 1] == '\$') {
      dollarBraceStart = i - 1; // 包含 $ 的位置
      break;
    }
    // 如果遇到了字符串边界（引号），停止搜索
    if (line[i] == '"' || line[i] == "'") {
      // 检查这个引号是否是字符串的开始
      bool isStringStart = true;
      for (int j = i - 1; j >= 0; j--) {
        if (line[j] == '\\') {
          continue; // 跳过转义字符
        }
        break;
      }
      if (isStringStart) {
        break;
      }
    }
  }

  // 从字符串位置向后搜索最近的 }
  if (dollarBraceStart != -1) {
    for (int i = stringEnd; i < line.length; i++) {
      if (line[i] == '}') {
        braceEnd = i;
        break;
      }
      // 如果遇到了字符串边界（引号），停止搜索
      if (line[i] == '"' || line[i] == "'") {
        break;
      }
    }
  }

  // 如果找到了完整的 ${...}，且字符串在其中
  if (dollarBraceStart != -1 && braceEnd != -1 && stringStart > dollarBraceStart && stringEnd < braceEnd) {
    return true;
  }

  return false;
}

/// 检查字符串是否为测试相关字符串
bool _isTestString(String value) {
  final v = value.substring(1, value.length - 1); // remove quotes

  // 常见的测试相关字符串
  final testKeywords = [
    'test',
    'Test',
    'TEST',
    'mock',
    'Mock',
    'MOCK',
    'fake',
    'Fake',
    'FAKE',
    'stub',
    'Stub',
    'STUB',
    'example',
    'Example',
    'EXAMPLE',
    'sample',
    'Sample',
    'SAMPLE',
  ];

  return testKeywords.any((keyword) => v.contains(keyword));
}

/// 检查字符串是否为API端点
bool _isApiEndpoint(String value) {
  final v = value.substring(1, value.length - 1); // remove quotes

  // API端点模式
  return v.startsWith('/api/') ||
      v.startsWith('/v1/') ||
      v.startsWith('/v2/') ||
      v.contains('/api/') ||
      (v.startsWith('/') && v.contains('/')); // 简单的路径模式
}
