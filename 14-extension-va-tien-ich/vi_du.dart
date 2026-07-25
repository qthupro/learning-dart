extension StringExtension on String {
  String vietHoaChuCai() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  bool get laEmail => contains('@') && contains('.');
}

extension IntExtension on int {
  bool get laSoNguyenTo {
    if (this < 2) return false;
    for (int i = 2; i * i <= this; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }
}

class DiemToaDo {
  final int x, y;
  DiemToaDo(this.x, this.y);

  @override
  bool operator ==(Object khac) =>
      khac is DiemToaDo && khac.x == x && khac.y == y;

  @override
  int get hashCode => Object.hash(x, y);
}

void main() {
  print('an'.vietHoaChuCai());
  print('a@b.com'.laEmail);
  print('không phải email'.laEmail);

  for (int i = 1; i <= 10; i++) {
    if (i.laSoNguyenTo) print('$i là số nguyên tố');
  }

  var d1 = DiemToaDo(1, 2);
  var d2 = DiemToaDo(1, 2);
  print('d1 == d2: ${d1 == d2}'); // true vì đã override ==

  var danhSach = [3, 5, 8];
  var tim = danhSach.firstWhere((n) => n > 100, orElse: () => -1);
  print('Tìm thấy: $tim'); // -1 vì không có phần tử > 100
}
