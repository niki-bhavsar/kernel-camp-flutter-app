import 'package:kernel_camp/util/intl_util.dart';

extension AssociateBy<T> on List<T> {
  Map<K, T> associateBy<K>(K Function(T) keySelector) {
    return {for (var element in this) keySelector(element): element};
  }
}

extension MapParsing on Map<String, dynamic> {
  double parseDouble(String key) {
    return this[key] == null ? 0 : double.parse(this[key].toString());
  }

  DateTime? parseDateTime(String key) {
    return this[key] == null ? null : IntlUtil.parseDate(this[key]) as DateTime;
  }
}
