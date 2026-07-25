void main() {
  String? bietDanh;
  print('Biệt danh: ${bietDanh ?? "Chưa đặt"}');

  bietDanh ??= 'Bé Ba';
  print('Sau khi gán mặc định: $bietDanh');

  String? tenNguoiDung = timNguoiDung('An');
  if (tenNguoiDung != null) {
    // trong khối if này, Dart tự hiểu tenNguoiDung không null
    print('Độ dài tên: ${tenNguoiDung.length}');
  }

  // Null-aware access
  Map<String, String>? cauHinh;
  print('Giá trị: ${cauHinh?['theme'] ?? "mặc định"}');

  // late
  var xe = Xe();
  xe.khoiDong();
  print(xe.moTa());
}

String? timNguoiDung(String ten) {
  if (ten == 'An') return 'Nguyễn Văn An';
  return null;
}

class Xe {
  late String tenXe; // sẽ gán trong khoiDong(), không gán ngay khi khai báo

  void khoiDong() {
    tenXe = 'Honda Wave';
  }

  String moTa() => 'Xe: $tenXe';
}
