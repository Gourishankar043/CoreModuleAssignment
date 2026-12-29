extension ListExtensions<T> on List<T> {
  void addIfNotPresent(T value) {
    if (!contains(value)) {
      add(value);
    }
  }
}
