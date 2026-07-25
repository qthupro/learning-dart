void main() {
  print('--- Bảng cửu chương 5 ---');
  for (int i = 1; i <= 10; i++) {
    print('5 x $i = ${5 * i}');
  }

  print('--- Tổng số chẵn 1-50 ---');
  int tongChan = 0;
  for (int i = 1; i <= 50; i++) {
    if (i % 2 == 0) tongChan += i;
  }
  print('Tổng: $tongChan');

  print('--- Danh sách thành phố ---');
  for (var tp in ['Hà Nội', 'Đà Nẵng', 'TP.HCM']) {
    print('Thành phố: $tp');
  }

  print('--- Fibonacci 10 số đầu ---');
  int a = 0, b = 1, dem = 0;
  while (dem < 10) {
    print(a);
    int tam = a + b;
    a = b;
    b = tam;
    dem++;
  }
}
