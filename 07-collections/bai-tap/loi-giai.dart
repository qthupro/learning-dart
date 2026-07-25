void main() {
  List<int> diem = [8, 5, 9, 3, 7, 6];
  var dau = diem.where((d) => d >= 5).toList();
  print('Điểm đậu: $dau');

  var trungBinh = diem.fold(0, (t, d) => t + d) / diem.length;
  print('Điểm trung bình: $trungBinh');

  Map<String, int> gioHang = {'Táo': 3, 'Cam': 5, 'Xoài': 2};
  gioHang.forEach((loai, soLuong) => print('$loai: $soLuong quả'));

  var tongSoLuong = gioHang.values.fold(0, (t, v) => t + v);
  print('Tổng số lượng: $tongSoLuong');

  var chuCai = {'A', 'B', 'A', 'C', 'B'};
  print('Set không trùng: $chuCai');
}
