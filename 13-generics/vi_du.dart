class Hop<T> {
  T noiDung;
  Hop(this.noiDung);

  void hienThi() => print('Nội dung: $noiDung (kiểu ${T.toString()})');
}

class CapDoi<K, V> {
  K khoa;
  V giaTri;
  CapDoi(this.khoa, this.giaTri);

  @override
  String toString() => '$khoa: $giaTri';
}

T layPhanTuDauTien<T>(List<T> danhSach) {
  return danhSach.first;
}

T layGiaTriLon<T extends num>(T a, T b) {
  return a > b ? a : b;
}

// Class generic mô phỏng kết quả API
class KetQuaApi<T> {
  final bool thanhCong;
  final T? duLieu;
  final String? loi;

  KetQuaApi.thanhCong(this.duLieu)
      : thanhCong = true,
        loi = null;

  KetQuaApi.thatBai(this.loi)
      : thanhCong = false,
        duLieu = null;
}

void main() {
  var hopSo = Hop<int>(10);
  var hopChu = Hop<String>('Xin chào');
  hopSo.hienThi();
  hopChu.hienThi();

  var capDoi = CapDoi<String, int>('tuổi', 20);
  print(capDoi);

  print(layPhanTuDauTien<int>([5, 6, 7]));
  print(layPhanTuDauTien<String>(['a', 'b']));

  print('Số lớn hơn: ${layGiaTriLon<int>(3, 9)}');
  print('Số lớn hơn: ${layGiaTriLon<double>(1.5, 0.8)}');

  var kq = KetQuaApi<String>.thanhCong('Dữ liệu người dùng');
  print('Thành công: ${kq.thanhCong}, dữ liệu: ${kq.duLieu}');
}
