void main() {
  print('0912345678'.laSoDienThoaiVN); // true
  print('abc'.laSoDienThoaiVN); // false

  print([1, 2, 3, 4].trungBinh); // 2.5
  print(<int>[].trungBinh); // 0

  var sp1 = SanPham('SP001');
  var sp2 = SanPham('SP001');
  print('sp1 == sp2: ${sp1 == sp2}'); // true
}

extension KiemTraChuoi on String {
  bool get laSoDienThoaiVN => RegExp(r'^[0-9]{10}$').hasMatch(this);
}

extension ThongKeSo on List<int> {
  double get trungBinh {
    if (isEmpty) return 0;
    return reduce((a, b) => a + b) / length;
  }
}

class SanPham {
  final String ma;
  SanPham(this.ma);

  @override
  bool operator ==(Object khac) => khac is SanPham && khac.ma == ma;

  @override
  int get hashCode => ma.hashCode;
}
