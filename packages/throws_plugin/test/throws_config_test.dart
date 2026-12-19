import 'package:analyzer_testing/resource_provider_mixin.dart';
import 'package:test/test.dart';
import 'package:throws_plugin/src/throws_config.dart';

class _Files with ResourceProviderMixin {}

void main() {
  late _Files files;

  setUp(() => files = _Files());

  group('packageRootOf', () {
    test('finds the package of a folder inside it', () {
      files.newFile('/pkg/pubspec.yaml', 'name: pkg');

      expect(
        packageRootOf(files.newFolder('/pkg/lib/src')).path,
        files.convertPath('/pkg'),
      );
    });

    test('takes the package itself', () {
      files.newFile('/pkg/pubspec.yaml', 'name: pkg');

      expect(
        packageRootOf(files.getFolder('/pkg')).path,
        files.convertPath('/pkg'),
      );
    });

    test('takes the nearest package of nested ones', () {
      files
        ..newFile('/app/pubspec.yaml', 'name: app')
        ..newFile('/app/packages/kit/pubspec.yaml', 'name: kit');

      expect(
        packageRootOf(files.newFolder('/app/packages/kit/lib')).path,
        files.convertPath('/app/packages/kit'),
      );
    });

    test('keeps a folder outside any package', () {
      expect(
        packageRootOf(files.newFolder('/loose/lib')).path,
        files.convertPath('/loose/lib'),
      );
    });
  });
}
