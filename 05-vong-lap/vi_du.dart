void main() {
  print('--- for ---');
  for (int i = 1; i <= 5; i++) {
    print('Lần lặp $i');
  }

  print('--- for-in ---');
  var trai = ['táo', 'cam', 'xoài'];
  for (var t in trai) {
    print('Trái cây: $t');
  }

  print('--- while ---');
  int dem = 0;
  while (dem < 3) {
    print('dem = $dem');
    dem++;
  }

  print('--- break & continue ---');
  for (int i = 0; i < 10; i++) {
    if (i % 2 == 0) continue; // bỏ qua số chẵn
    if (i > 7) break;
    print('Số lẻ: $i');
  }

  print('--- tính tổng 1 -> 100 ---');
  int tong = 0;
  for (int i = 1; i <= 100; i++) {
    tong += i;
  }
  print('Tổng: $tong');
}
