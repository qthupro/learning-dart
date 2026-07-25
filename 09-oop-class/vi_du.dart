class NguoiDung {
  String ten;
  int tuoi;

  NguoiDung(this.ten, this.tuoi);

  void gioiThieu() {
    print('Tôi là $ten, $tuoi tuổi');
  }
}

class HinhChuNhat {
  double rong;
  double dai;

  HinhChuNhat(this.rong, this.dai);
  HinhChuNhat.hinhVuong(double canh)
      : rong = canh,
        dai = canh;

  double get dienTich => rong * dai;
  double get chuVi => 2 * (rong + dai);

  set chieuRong(double v) {
    if (v > 0) rong = v;
  }
}

class SanPham {
  final String ten;
  final double gia;

  SanPham({required this.ten, this.gia = 0});

  @override
  String toString() => 'SanPham(ten: $ten, gia: $gia)';
}

void main() {
  var nd = NguoiDung('An', 20);
  nd.gioiThieu();

  var hcn = HinhChuNhat(4, 5);
  print('Diện tích: ${hcn.dienTich}, chu vi: ${hcn.chuVi}');

  var hv = HinhChuNhat.hinhVuong(3);
  print('Hình vuông diện tích: ${hv.dienTich}');

  hcn.chieuRong = 10;
  print('Diện tích sau khi đổi chiều rộng: ${hcn.dienTich}');

  var sp = SanPham(ten: 'Bút bi', gia: 5000);
  print(sp);
}
