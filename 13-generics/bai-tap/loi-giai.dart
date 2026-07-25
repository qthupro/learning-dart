void main() {
  var ngan = NganXep<int>();
  ngan.push(1);
  ngan.push(2);
  ngan.push(3);

  print(ngan.pop()); // 3
  print(ngan.pop()); // 2

  print(demSoPhanTu<String>(['a', 'b', 'c']));
}

class NganXep<T> {
  final List<T> _danhSach = [];

  void push(T giaTri) => _danhSach.add(giaTri);

  T? pop() {
    if (_danhSach.isEmpty) return null;
    return _danhSach.removeLast();
  }

  bool get rong => _danhSach.isEmpty;
}

int demSoPhanTu<T>(List<T> danhSach) => danhSach.length;
