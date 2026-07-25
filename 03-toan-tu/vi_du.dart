void main() {
  int a = 10, b = 3;

  print('a + b = ${a + b}');
  print('a / b = ${a / b}');   // 3.333... (double)
  print('a ~/ b = ${a ~/ b}'); // 3 (int, chia lấy nguyên)
  print('a % b = ${a % b}');   // 1 (chia lấy dư)

  bool laNguoiLon = a >= 18;
  print('a >= 18? $laNguoiLon');

  // Toán tử null-aware
  String? ten;
  print('Tên: ${ten ?? "Ẩn danh"}');
  ten ??= 'Khách';
  print('Tên sau khi gán mặc định: $ten');

  // Cascade
  var danhSach = [3, 1, 2]
    ..sort()
    ..add(4);
  print('Danh sách sau cascade: $danhSach');

  // Ternary
  int tuoi = 20;
  String loai = (tuoi >= 18) ? 'Người lớn' : 'Trẻ em';
  print('Phân loại: $loai');
}
