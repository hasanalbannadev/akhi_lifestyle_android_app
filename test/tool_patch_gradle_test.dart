import 'package:flutter_test/flutter_test.dart';
import '../tool/setup_android.dart';

const _kts = '''
android {
    defaultConfig {
        minSdk = flutter.minSdkVersion
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
    }
}
''';

const _groovy = '''
android {
    defaultConfig {
        minSdkVersion flutter.minSdkVersion
    }
    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
    }
}
dependencies {
    implementation 'x:y:1'
}
''';

void main() {
  test('Kotlin DSL: sets minSdk, enables desugaring, adds the dependency', () {
    final s = patchGradle(_kts, kts: true);
    expect(s, contains('minSdk = 23'));
    expect(s, contains('isCoreLibraryDesugaringEnabled = true'));
    expect(s, contains('coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")'));
  });

  test('Groovy: patches inside an existing dependencies block', () {
    final s = patchGradle(_groovy, kts: false);
    expect(s, contains('minSdkVersion 23'));
    expect(s, contains('coreLibraryDesugaringEnabled true'));
    expect(RegExp('coreLibraryDesugaring\\(').allMatches(s).length, 1);
    expect(s, contains("implementation 'x:y:1'"));
  });

  test('running the patch twice changes nothing', () {
    final once = patchGradle(_kts, kts: true);
    expect(patchGradle(once, kts: true), once);
  });
}
