import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';
import 'src/execute_extensions_generator.dart';

Builder executeExtensions(BuilderOptions options) => LibraryBuilder(ExecuteExtensionsGenerator(), generatedExtension: '.exec.g.dart');
