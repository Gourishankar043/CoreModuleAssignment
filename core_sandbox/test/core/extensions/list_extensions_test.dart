
import 'package:equatable/equatable.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/extensions/list_extensions.dart';

class TestUser extends Equatable {
  const TestUser({
    required this.id,
    required this.name,
  });

  final int id;
  final String name;

  @override
  List<Object?> get props => [id, name];
}

void main() {
  group('ListExtensions', () {
    test('adds a value when it is not present', () {
      final list = <String>['Sales', 'Customer'];

      list.addIfNotPresent('Growth');

      expect(list, ['Sales', 'Customer', 'Growth']);
    });

    test('does not add a value when it is already present', () {
      final list = <String>['Sales', 'Customer'];

      list.addIfNotPresent('Sales');

      expect(list, ['Sales', 'Customer']);
    });

    test('treats equal Equatable objects as the same value', () {
      final firstUser = TestUser(id: 1, name: 'Adam');
      final secondUser = TestUser(id: 1, name: 'Adam');

      final users = <TestUser>[firstUser];

      users.addIfNotPresent(secondUser);

      expect(users.length, 1);
      expect(users.first, firstUser);
    });
  });
}
