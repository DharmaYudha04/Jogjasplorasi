import 'package:intl/intl.dart';

class AppFormatters {
  static final _currency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  static String rupiah(num value) => _currency.format(value);

  static String time(DateTime dateTime, {String pattern = 'HH:mm'}) => DateFormat(pattern).format(dateTime);
}
