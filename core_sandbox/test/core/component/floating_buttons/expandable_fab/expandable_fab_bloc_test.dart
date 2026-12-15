import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:win/core/component/floating_buttons/expandable_fab/expandable_fab_bloc.dart';

void main() {
  group('ExpandableFabBloc', () {
    test('initial state is closed', () {
      final bloc = ExpandableFabBloc();

      expect(bloc.state, const ExpandableFabState());
      expect(bloc.state.isOpen, false);

      bloc.close();
    });

    blocTest<ExpandableFabBloc, ExpandableFabState>(
      'toggles FAB from closed to open',
      build: ExpandableFabBloc.new,
      act: (bloc) => bloc.add(const ExpandableFabToggled()),
      expect: () => [const ExpandableFabState(isOpen: true)],
    );

    blocTest<ExpandableFabBloc, ExpandableFabState>(
      'toggles FAB from open to closed',
      build: ExpandableFabBloc.new,
      seed: () => const ExpandableFabState(isOpen: true),
      act: (bloc) => bloc.add(const ExpandableFabToggled()),
      expect: () => [const ExpandableFabState(isOpen: false)],
    );

    blocTest<ExpandableFabBloc, ExpandableFabState>(
      'opens FAB',
      build: ExpandableFabBloc.new,
      act: (bloc) => bloc.add(const ExpandableFabOpened()),
      expect: () => [const ExpandableFabState(isOpen: true)],
    );

    blocTest<ExpandableFabBloc, ExpandableFabState>(
      'closes FAB',
      build: ExpandableFabBloc.new,
      seed: () => const ExpandableFabState(isOpen: true),
      act: (bloc) => bloc.add(const ExpandableFabClosed()),
      expect: () => [const ExpandableFabState(isOpen: false)],
    );

    blocTest<ExpandableFabBloc, ExpandableFabState>(
      'does not emit a new state when FAB is already open',
      build: ExpandableFabBloc.new,
      seed: () => const ExpandableFabState(isOpen: true),
      act: (bloc) => bloc.add(const ExpandableFabOpened()),
      expect: () => [],
      verify: (bloc) {
        expect(bloc.state.isOpen, true);
      },
    );
  });

  group('ExpandableFabState', () {
    test('two states with the same values are equal', () {
      const first = ExpandableFabState(isOpen: true);
      const second = ExpandableFabState(isOpen: true);

      expect(first, equals(second));
    });

    test('states with different values are not equal', () {
      const first = ExpandableFabState(isOpen: true);
      const second = ExpandableFabState(isOpen: false);

      expect(first, isNot(equals(second)));
    });

    test('copyWith updates isOpen when argument is provided', () {
      const state = ExpandableFabState(isOpen: false);

      final result = state.copyWith(isOpen: true);

      expect(result.isOpen, true);
      expect(state.isOpen, false);
    });

    test('copyWith retains isOpen when no argument is provided', () {
      const state = ExpandableFabState(isOpen: true);

      final result = state.copyWith();

      expect(result.isOpen, true);
      expect(result, equals(state));
    });
  });
}
