abstract class HinhHoc {
  double get dienTich;
  void moTa() => print('Hình học có diện tích: $dienTich');
}

class HinhTron extends HinhHoc {
  double banKinh;
  HinhTron(this.banKinh);

  @override
  double get dienTich => 3.14 * banKinh * banKinh;
}

class HinhVuong extends HinhHoc {
  double canh;
  HinhVuong(this.canh);

  @override
  double get dienTich => canh * canh;
}

class DongVat {
  String ten;
  DongVat(this.ten);
  void keu() => print('$ten kêu...');
}

mixin CoTheBoi {
  void boi() => print('Đang bơi dưới nước');
}

class Vit extends DongVat with CoTheBoi {
  Vit(super.ten);

  @override
  void keu() => print('$ten kêu: Cạp cạp!');
}

void main() {
  List<HinhHoc> danhSachHinh = [HinhTron(3), HinhVuong(4)];
  for (var h in danhSachHinh) {
    h.moTa();
  }

  var vit = Vit('Donald');
  vit.keu();
  vit.boi(); // có được từ mixin
}
