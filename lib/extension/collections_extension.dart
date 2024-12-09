extension AssociateBy<T> on List<T> {
  Map<K, T> associateBy<K>(K Function(T) keySelector) {
    return {for (var element in this) keySelector(element): element};
  }
}

extension MapParsing on Map<String, dynamic> {
  double parseDouble(String key) {
    return this[key] == null ? 0 : double.parse(this[key].toString());
  }
}
