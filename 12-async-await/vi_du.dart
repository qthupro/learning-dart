Future<String> layThongTinNguoiDung() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Nguyễn Văn A';
}

Future<int> layTuoiNguoiDung() async {
  await Future.delayed(Duration(seconds: 1));
  return 25;
}

Future<int> chiaAsync(int a, int b) async {
  if (b == 0) throw Exception('Không thể chia cho 0');
  return a ~/ b;
}

Stream<int> demNguoc(int tu) async* {
  for (int i = tu; i >= 1; i--) {
    await Future.delayed(Duration(milliseconds: 300));
    yield i;
  }
}

void main() async {
  print('--- await tuần tự ---');
  String ten = await layThongTinNguoiDung();
  print('Tên: $ten');

  print('--- Future.wait (chạy song song) ---');
  var ketQua = await Future.wait([
    layThongTinNguoiDung(),
    layTuoiNguoiDung(),
  ]);
  print('Kết quả song song: $ketQua');

  print('--- Xử lý lỗi async ---');
  try {
    await chiaAsync(10, 0);
  } catch (e) {
    print('Bắt được lỗi: $e');
  }

  print('--- Stream ---');
  await for (var so in demNguoc(3)) {
    print('Đếm ngược: $so');
  }
  print('Xong!');
}
