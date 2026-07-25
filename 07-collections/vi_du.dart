void main() {
  // List
  List<int> so = [5, 3, 8, 1, 9];
  so.add(10);
  print('List: $so');
  print('Phần tử đầu: ${so.first}, cuối: ${so.last}');

  // Set
  Set<String> ten = {'An', 'Bình', 'An', 'Chi'};
  print('Set (không trùng): $ten');

  // Map
  Map<String, int> diem = {'An': 8, 'Bình': 7};
  diem['Chi'] = 9;
  print('Map: $diem');
  diem.forEach((k, v) => print('$k được $v điểm'));

  // Functional style
  var gapDoi = so.map((n) => n * 2).toList();
  print('Gấp đôi: $gapDoi');

  var soLon = so.where((n) => n > 5).toList();
  print('Số > 5: $soLon');

  var tong = so.reduce((a, b) => a + b);
  print('Tổng: $tong');

  var trungBinh = diem.values.fold(0, (t, v) => t + v) / diem.length;
  print('Điểm trung bình: $trungBinh');
}
