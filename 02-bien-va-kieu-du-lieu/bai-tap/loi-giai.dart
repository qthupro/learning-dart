void main() {
  String tenSanPham = 'Bàn phím cơ';
  double gia = 500000;
  int soLuong = 2;

  final tongTien = gia * soLuong;
  print('Sản phẩm: $tenSanPham, Tổng tiền: $tongTien');

  const thueVAT = 0.1;
  final tongSauThue = tongTien + tongTien * thueVAT;
  print('Tổng tiền sau thuế: $tongSauThue');

  final soParse = int.parse('42');
  print('Kết quả: ${soParse + 8}');
}
