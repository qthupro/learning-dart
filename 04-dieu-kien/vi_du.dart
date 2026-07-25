void main() {
  double diem = 7.5;

  if (diem >= 8) {
    print('Xếp loại: Giỏi');
  } else if (diem >= 6.5) {
    print('Xếp loại: Khá');
  } else if (diem >= 5) {
    print('Xếp loại: Trung bình');
  } else {
    print('Xếp loại: Yếu');
  }

  String ngay = 'T2';
  switch (ngay) {
    case 'T2':
    case 'T3':
    case 'T4':
    case 'T5':
    case 'T6':
      print('Ngày làm việc');
    case 'T7':
    case 'CN':
      print('Cuối tuần');
    default:
      print('Không xác định');
  }

  // switch dạng biểu thức (Dart 3+)
  String loaiNgay = switch (ngay) {
    'T7' || 'CN' => 'Cuối tuần',
    _ => 'Ngày làm việc',
  };
  print('Loại ngày: $loaiNgay');
}
