void main() {
  print(tinhDienTichHinhTron(2));

  print(taoLoiChao(ten: 'An'));
  print(taoLoiChao(ten: 'An', ngonNgu: 'en'));

  print(apDung((x) => x * x, 5));
}

double tinhDienTichHinhTron(double banKinh) {
  const pi = 3.14159;
  return pi * banKinh * banKinh;
}

String taoLoiChao({required String ten, String ngonNgu = 'vi'}) {
  return ngonNgu == 'en' ? 'Hello, $ten' : 'Xin chào, $ten';
}

int apDung(int Function(int) ham, int giaTri) {
  return ham(giaTri);
}
