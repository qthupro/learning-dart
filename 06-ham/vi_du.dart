void main() {
  print(cong(3, 5));
  print(cong2(3, 5));

  print(chao('An'));
  print(chao('An', 'Chào buổi sáng'));

  taoNguoiDung(ten: 'Bình');
  taoNguoiDung(ten: 'Bình', tuoi: 25);

  thucThi((a, b) => a * b, 3, 4);
  thucThi(cong, 10, 20);
}

int cong(int a, int b) {
  return a + b;
}

int cong2(int a, int b) => a + b;

String chao(String ten, [String? loiChao]) {
  return '${loiChao ?? "Xin chào"}, $ten!';
}

void taoNguoiDung({required String ten, int tuoi = 18}) {
  print('$ten, $tuoi tuổi');
}

void thucThi(int Function(int, int) phepToan, int a, int b) {
  print('Kết quả: ${phepToan(a, b)}');
}
