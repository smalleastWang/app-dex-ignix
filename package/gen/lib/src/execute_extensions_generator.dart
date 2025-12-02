import 'package:source_gen/source_gen.dart';
import 'package:build/build.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:gen/execute_extensions_annotations.dart';

class ExecuteExtensionsGenerator extends GeneratorForAnnotation<GenerateExecuteExtensions> {
  @override
  String generateForAnnotatedElement(Element element, ConstantReader annotation, BuildStep buildStep) {
    final classElement = element as ClassElement;
    final className = classElement.name;
    final pkg = buildStep.inputId.package;
    final libPath = buildStep.inputId.path.replaceFirst('lib/', '');
    final sourceImport = "package:$pkg/$libPath";

    final buffer = StringBuffer();
    buffer.writeln("// dart format width=80");
    buffer.writeln("// GENERATED CODE - DO NOT MODIFY BY HAND");
    buffer.writeln("\n// **************************************************************************\n// ExecuteExtensionsGenerator\n// **************************************************************************\n");
    buffer.writeln("import 'package:dartz/dartz.dart';");
    buffer.writeln("import 'package:ignix/data/base/result_state.dart';");
    buffer.writeln("import 'package:ignix/core/utils/network_utils.dart';");
    buffer.writeln("import '$sourceImport';");

    final importUris = <String>{};
    final methodsOut = StringBuffer();

    for (final method in classElement.methods.where((m) => m.isAbstract)) {
      final name = method.displayName;
      final returnType = method.returnType.getDisplayString();
      final paramsSig = _paramsSignature(method);
      final argsCall = _argsCall(method);
      _collectImportUris(method.returnType, importUris);
      for (final p in method.parameters) {
        _collectImportUris(p.type, importUris);
      }

      if (returnType.startsWith('Future<BaseResponse<')) {
        final inner = _extractInner(returnType, 'Future<BaseResponse<');
        methodsOut.writeln("Future<Either<Failure, $inner>> ${name}E($paramsSig) { return executeRequest(() => $name($argsCall)); }");
        continue;
      }

      // Handle raw BaseResponse without type arguments
      if (returnType == 'Future<BaseResponse>' || returnType.startsWith('Future<BaseResponse>')) {
        methodsOut.writeln("Future<Either<Failure, dynamic>> ${name}E($paramsSig) { return executeRequest(() => $name($argsCall)); }");
        continue;
      }

      if (returnType.startsWith('Future<HttpResponse<')) {
        final inner = _extractInner(returnType, 'Future<HttpResponse<');
        if (inner == 'void') {
          methodsOut.writeln("Future<Either<Failure, Unit>> ${name}E($paramsSig) async { final resp = await $name($argsCall); final code = resp.response.statusCode ?? 0; if (code == 200 || code == 204) { return const Right(unit); } return Left(Failure.server(errno: code.toString(), message: 'Ping failed')); }");
        } else {
          methodsOut.writeln("Future<Either<Failure, $inner>> ${name}E($paramsSig) async { final resp = await $name($argsCall); return Right(resp.data); }");
        }
        continue;
      }
    }

    for (final uri in importUris) {
      if (uri.isNotEmpty) buffer.writeln("import '$uri';");
    }
    buffer.writeln('extension ${className}X on $className {');
    buffer.write(methodsOut.toString());
    buffer.writeln('}');
    return buffer.toString();
  }

  String _paramsSignature(MethodElement m) {
    final pos = <String>[];
    final named = <String>[];
    final params = m.parameters;
    for (final p in params) {
      final t = p.type.getDisplayString();
      final n = p.name;
      if (p.isNamed) {
        var req = p.isRequiredNamed ? 'required ' : '';
        final dv = p.defaultValueCode;
        if (dv != null && dv.isNotEmpty) {
          named.add('$req$t $n = $dv');
        } else {
          if (!t.endsWith('?')) {
            req = 'required ';
          }
          named.add('$req$t $n');
        }
      } else {
        pos.add('$t $n');
      }
    }

    if (named.isEmpty) {
      return pos.join(', ');
    }
    return '${pos.join(', ')}${pos.isNotEmpty ? ', ' : ''}{${named.join(', ')}}';
  }

  String _argsCall(MethodElement m) {
    final pos = <String>[];
    final named = <String>[];
    final params = m.parameters;
    for (final p in params) {
      if (p.isNamed) {
        named.add('${p.name}: ${p.name}');
      } else {
        pos.add(p.name);
      }
    }
    if (named.isEmpty) {
      return pos.join(', ');
    }
    return '${pos.join(', ')}${pos.isNotEmpty ? ', ' : ''}${named.join(', ')}';
  }
}

String _extractInner(String type, String prefix) {
  final start = type.indexOf(prefix);
  if (start == -1) return '';
  final chars = type.substring(start + prefix.length).runes.toList();
  int depth = 1;
  final buf = StringBuffer();
  for (int i = 0; i < chars.length; i++) {
    final ch = String.fromCharCode(chars[i]);
    if (ch == '<') {
      depth++;
      buf.write(ch);
    } else if (ch == '>') {
      // Close current generic scope; stop when top-level closes
      depth--;
      if (depth == 0) {
        break;
      }
      buf.write(ch);
    } else {
      buf.write(ch);
    }
  }
  return buf.toString();
}

void _collectImportUris(DartType type, Set<String> out) {
  if (type is! InterfaceType) return;
  final name = type.element.name;
  if (name == 'Future' || name == 'BaseResponse' || name == 'HttpResponse') {
    for (final ta in type.typeArguments) {
      _collectImportUris(ta, out);
    }
    return;
  }
  final uri = type.element.library.source.uri;
  if (uri.scheme == 'package') {
    out.add(uri.toString());
  }
  for (final ta in type.typeArguments) {
    _collectImportUris(ta, out);
  }
}
