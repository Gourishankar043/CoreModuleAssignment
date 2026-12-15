part of 'expandable_fab_bloc.dart';

class ExpandableFabState extends Equatable {
  final bool isOpen;

  const ExpandableFabState({this.isOpen = false});

  ExpandableFabState copyWith({bool? isOpen}) {
    return ExpandableFabState(isOpen: isOpen ?? this.isOpen);
  }

  @override
  List<Object?> get props => [isOpen];
}
