void main() {
  print(timSanPham('bút') ?? 'Không tìm thấy');
  print(timSanPham('sách') ?? 'Không tìm thấy');

  Map<String, int>? tonKho;
  print('Tồn kho bút: ${tonKho?['bút'] ?? 0}');
}

String? timSanPham(String ten) {
  if (ten == 'bút') return 'Bút bi Thiên Long';
  return null;
}
