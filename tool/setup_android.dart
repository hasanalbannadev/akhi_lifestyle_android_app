// One-command Android setup. Run from the project root:
//
//   dart run tool/setup_android.dart
//
// The repo already contains the Akhi Lifestyle launcher icon, native splash,
// manifest and MainActivity under android/. This script asks *your* Flutter SDK
// to generate the remaining Gradle files (so they match your Flutter version)
// and then patches them: minSdk 23 + core-library desugaring.
import 'dart:io';

const _desugar = 'com.android.tools:desugar_jdk_libs:2.0.4';

Future<void> main() async {
  if (!File('pubspec.yaml').existsSync()) {
    stderr.writeln('Run this from the project root (the folder with pubspec.yaml).');
    exit(1);
  }

  stdout.writeln('1/3  Generating Android project files with `flutter create` ...');
  final r = await Process.run(
    'flutter',
    ['create', '--org', 'com.akhilifestyle', '--project-name', 'akhi_lifestyle', '--platforms=android', '.'],
    runInShell: true,
  );
  if (r.exitCode != 0) {
    stderr.writeln(r.stdout);
    stderr.writeln(r.stderr);
    stderr.writeln('flutter create failed. Is Flutter on your PATH? (flutter doctor)');
    exit(r.exitCode);
  }

  // `flutter create` may add the sample counter test, which does not fit this app.
  final sample = File('test/widget_test.dart');
  if (sample.existsSync() && sample.readAsStringSync().contains('Counter increments')) {
    sample.deleteSync();
  }

  stdout.writeln('2/3  Patching Gradle (minSdk 23 + desugaring) ...');
  final kts = File('android/app/build.gradle.kts');
  final groovy = File('android/app/build.gradle');
  final file = kts.existsSync() ? kts : groovy;
  if (!file.existsSync()) {
    stderr.writeln('Could not find android/app/build.gradle(.kts).');
    exit(1);
  }
  final isKts = file.path.endsWith('.kts');
  final out = patchGradle(file.readAsStringSync(), kts: isKts);
  file.writeAsStringSync(out);

  stdout.writeln('3/3  Done.\n');
  stdout.writeln('Next:\n  flutter pub get\n  flutter run --dart-define=API_URL=https://api.akhilifestyle.com/api/v1');
}

/// Pure function so it can be unit-tested.
String patchGradle(String src, {required bool kts}) {
  var s = src;

  // minSdk 23
  s = s.replaceAllMapped(
    RegExp(r'minSdkVersion\s+(flutter\.minSdkVersion|\d+)'),
    (_) => 'minSdkVersion 23',
  );
  s = s.replaceAllMapped(
    RegExp(r'minSdk\s*=\s*(flutter\.minSdkVersion|\d+)'),
    (_) => 'minSdk = 23',
  );

  // desugaring flag inside compileOptions { ... }
  if (!s.contains('oreLibraryDesugaringEnabled')) {
    final flag = kts ? 'isCoreLibraryDesugaringEnabled = true' : 'coreLibraryDesugaringEnabled true';
    s = s.replaceFirstMapped(
      RegExp(r'compileOptions\s*\{'),
      (m) => '${m[0]}\n        $flag',
    );
  }

  // desugaring dependency
  if (!s.contains('coreLibraryDesugaring(') && !s.contains("coreLibraryDesugaring '")) {
    final dep = '    coreLibraryDesugaring("$_desugar")';
    final block = RegExp(r'^dependencies\s*\{', multiLine: true);
    if (block.hasMatch(s)) {
      s = s.replaceFirstMapped(block, (m) => '${m[0]}\n$dep');
    } else {
      s = '$s\ndependencies {\n$dep\n}\n';
    }
  }
  return s;
}
