
extension ListExtensions<T> on List<T> {
  /// Adds [value] only when it is not already present in the list.
  void addIfNotPresent(T value) {
    if (!contains(value)) {
      add(value);
    }
  }
}
