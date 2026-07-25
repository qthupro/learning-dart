void main() {
  var tk = TaiKhoanNganHang(chuSoHuu: 'Nguyễn Văn A');
  tk.napTien(500000);
  tk.rutTien(200000);
  tk.rutTien(10000000);
  print(tk.thongTin);
}

class TaiKhoanNganHang {
  final String chuSoHuu;
  double soDu;

  TaiKhoanNganHang({required this.chuSoHuu, this.soDu = 0});

  void napTien(double soTien) {
    soDu += soTien;
  }

  void rutTien(double soTien) {
    if (soTien <= soDu) {
      soDu -= soTien;
    } else {
      print('Số dư không đủ');
    }
  }

  String get thongTin => 'Chủ sở hữu: $chuSoHuu, Số dư: $soDu';
}
