# 09. OOP - Class

## Khai báo class cơ bản
```dart
class NguoiDung {
  String ten;
  int tuoi;

  // constructor
  NguoiDung(this.ten, this.tuoi);

  void gioiThieu() {
    print('Tôi là $ten, $tuoi tuổi');
  }
}

var nd = NguoiDung('An', 20);
nd.gioiThieu();
```

## Named constructor
```dart
class DiemAnh {
  int x, y;
  DiemAnh(this.x, this.y);
  DiemAnh.goc() : x = 0, y = 0; // constructor đặt tên
}
var goc = DiemAnh.goc();
```

## Getter / Setter
```dart
class HinhChuNhat {
  double rong, dai;
  HinhChuNhat(this.rong, this.dai);

  double get dienTich => rong * dai; // getter
  set chieuRong(double v) {          // setter
    if (v > 0) rong = v;
  }
}
```

## Constructor với tham số named + default value
```dart
class SanPham {
  final String ten;
  final double gia;
  SanPham({required this.ten, this.gia = 0});
}
var sp = SanPham(ten: 'Bút', gia: 5000);
```

## ✅ Best Practice
- Ưu tiên `final` cho các thuộc tính không đổi sau khi khởi tạo (immutable) — an toàn hơn.
- Dùng cú pháp rút gọn `this.ten` trong constructor thay vì gán thủ công trong body.
- Dùng named constructor (`ClassName.tenKhac()`) để tạo nhiều cách khởi tạo object có ý nghĩa rõ ràng.
- Đặt tên class theo `PascalCase` (VD: `NguoiDung`, `SanPham`).
- Dùng getter cho các giá trị **tính toán** từ thuộc tính khác, không lưu trữ riêng — tránh dữ liệu bị không đồng bộ.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
