void main() {
  // Biến với type inference
  var ten = 'Nguyễn Văn A';
  var tuoi = 25;
  var chieuCao = 1.75;
  var laSinhVien = true;

  print('Tên: $ten');
  print('Tuổi: $tuoi');
  print('Chiều cao: $chieuCao m');
  print('Là sinh viên: $laSinhVien');

  // final vs const
  final ngayHomNay = DateTime.now(); // giá trị runtime -> phải dùng final
  const soPi = 3.14159; // giá trị biết trước lúc compile -> dùng const

  print('Hôm nay: $ngayHomNay');
  print('Pi: $soPi');

  // ép kiểu (casting)
  String soStr = '100';
  int soInt = int.parse(soStr);
  double soDouble = double.parse(soStr);
  print('Parse: $soInt (int), $soDouble (double)');

  // ép ngược lại thành String
  print('toString: ${soInt.toString()}');
}
