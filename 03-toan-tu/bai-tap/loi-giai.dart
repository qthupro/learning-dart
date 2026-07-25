void main() {
  int a = 17, b = 5;
  print('Cộng: ${a + b}');
  print('Trừ: ${a - b}');
  print('Nhân: ${a * b}');
  print('Chia: ${a / b}');
  print('Chia lấy nguyên: ${a ~/ b}');
  print('Chia lấy dư: ${a % b}');

  String? bietDanh;
  print('Biệt danh: ${bietDanh ?? "Chưa có biệt danh"}');

  double diem = 6.5;
  String ketQua = (diem >= 5) ? 'Đậu' : 'Rớt';
  print('Kết quả: $ketQua');
}
