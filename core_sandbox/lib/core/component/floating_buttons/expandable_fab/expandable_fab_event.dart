part of 'expandable_fab_bloc.dart';

abstract class ExpandableFabEvent extends Equatable {
  const ExpandableFabEvent();

  @override
  List<Object?> get props => [];
}

class ExpandableFabToggled extends ExpandableFabEvent {
  const ExpandableFabToggled();
}

class ExpandableFabOpened extends ExpandableFabEvent {
  const ExpandableFabOpened();
}

class ExpandableFabClosed extends ExpandableFabEvent {
  const ExpandableFabClosed();
}
