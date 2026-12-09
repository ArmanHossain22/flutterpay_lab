extension MoneyFormat on int {
  String asTaka() {
    final sign = this < 0 ? '-' : '';
    final abs = this.abs();                 // never negative from here on
    final taka = abs ~/ 100;
    final poisha = (abs % 100).toString().padLeft(2, '0');
    return '$sign৳$taka.$poisha';
  }
}