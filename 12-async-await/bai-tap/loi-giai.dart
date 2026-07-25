Future<String> taiTepTin(String tenTep) async {
  await Future.delayed(Duration(seconds: 1));
  return 'Đã tải xong: $tenTep';
}

Future<int> kiemTraTuoi(int tuoi) async {
  if (tuoi < 0) throw Exception('Tuổi không hợp lệ');
  return tuoi;
}

void main() async {
  var ketQua1 = await taiTepTin('baigiang.pdf');
  print(ketQua1);

  try {
    await kiemTraTuoi(-5);
  } catch (e) {
    print('Lỗi: $e');
  }

  var danhSachKetQua = await Future.wait([
    taiTepTin('a.pdf'),
    taiTepTin('b.pdf'),
  ]);
  print('Kết quả tải song song: $danhSachKetQua');
}
