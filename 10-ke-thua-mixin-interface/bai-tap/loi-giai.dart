void main() {
  List<PhuongTien> danhSach = [XeMay(), XeDap()];
  for (var pt in danhSach) {
    pt.diChuyen();
  }

  var xeMay = XeMay();
  xeMay.choHang();
}

abstract class PhuongTien {
  String get toDo;
  void diChuyen() => print('Di chuyển với tốc độ $toDo');
}

mixin CoTheChoHang {
  void choHang() => print('Đang chở hàng');
}

class XeMay extends PhuongTien with CoTheChoHang {
  @override
  String get toDo => '60km/h';
}

class XeDap extends PhuongTien {
  @override
  String get toDo => '20km/h';
}
