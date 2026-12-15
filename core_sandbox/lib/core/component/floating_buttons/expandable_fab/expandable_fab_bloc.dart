import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'expandable_fab_event.dart';
part 'expandable_fab_state.dart';

class ExpandableFabBloc extends Bloc<ExpandableFabEvent, ExpandableFabState> {
  ExpandableFabBloc() : super(const ExpandableFabState()) {
    on<ExpandableFabToggled>(
      (event, emit) => emit(state.copyWith(isOpen: !state.isOpen)),
    );

    on<ExpandableFabOpened>(
      (event, emit) => emit(state.copyWith(isOpen: true)),
    );

    on<ExpandableFabClosed>(
      (event, emit) => emit(state.copyWith(isOpen: false)),
    );
  }
}
