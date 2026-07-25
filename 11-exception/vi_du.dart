class SoDuKhongDuException implements Exception {
  final String message;
  SoDuKhongDuException(this.message);

  @override
  String toString() => 'SoDuKhongDuException: $message';
}

void rutTien(double soDu, double soTien) {
  if (soTien > soDu) {
    throw SoDuKhongDuException('Số dư không đủ để rút $soTien');
  }
  print('Rút $soTien thành công');
}

void main() {
  try {
    var ketQua = int.parse('abc'); // ném FormatException
    print(ketQua);
  } on FormatException catch (e) {
    print('Lỗi định dạng: $e');
  } finally {
    print('Kết thúc khối try 1');
  }

  try {
    rutTien(100000, 500000);
  } on SoDuKhongDuException catch (e) {
    print('Lỗi nghiệp vụ: $e');
  } catch (e) {
    print('Lỗi khác: $e');
  }

  print('Chương trình tiếp tục chạy bình thường');
}
