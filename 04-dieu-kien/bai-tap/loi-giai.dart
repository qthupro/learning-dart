void main() {
  int tuoi = 15;
  if (tuoi < 13) {
    print('Trẻ em');
  } else if (tuoi < 20) {
    print('Thiếu niên');
  } else {
    print('Người lớn');
  }

  int thangSo = 2;
  switch (thangSo) {
    case 1:
      print('Tháng 1');
    case 2:
      print('Tháng 2');
    case 3:
      print('Tháng 3');
    case 4:
      print('Tháng 4');
    case 5:
      print('Tháng 5');
    case 6:
      print('Tháng 6');
    case 7:
      print('Tháng 7');
    case 8:
      print('Tháng 8');
    case 9:
      print('Tháng 9');
    case 10:
      print('Tháng 10');
    case 11:
      print('Tháng 11');
    case 12:
      print('Tháng 12');
    default:
      print('Tháng không hợp lệ');
  }

  print(phanLoaiSo(7));
}

String phanLoaiSo(int n) => (n % 2 == 0) ? 'Chẵn' : 'Lẻ';
