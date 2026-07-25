# 10. Kế thừa, Interface, Mixin

## Kế thừa (extends)
```dart
class DongVat {
  String ten;
  DongVat(this.ten);
  void keu() => print('$ten kêu...');
}

class Cho extends DongVat {
  Cho(super.ten);

  @override
  void keu() => print('$ten sủa: Gâu gâu!');
}
```

## Abstract class (không thể khởi tạo trực tiếp)
```dart
abstract class HinhHoc {
  double get dienTich; // buộc lớp con phải cài đặt
}

class HinhTron extends HinhHoc {
  double banKinh;
  HinhTron(this.banKinh);

  @override
  double get dienTich => 3.14 * banKinh * banKinh;
}
```

## Interface (Dart không có từ khóa `interface` riêng — mọi class đều có thể làm interface qua `implements`)
```dart
class CoTheBay {
  void bay() => print('Đang bay');
}

class ChimSeVietNam implements CoTheBay {
  @override
  void bay() => print('Chim sẻ vỗ cánh bay');
}
```

## Mixin (tái sử dụng code giữa các class không liên quan qua kế thừa)
```dart
mixin CoTheBoi {
  void boi() => print('Đang bơi');
}

class Vit extends DongVat with CoTheBoi {
  Vit(super.ten);
}
```

## ✅ Best Practice
- Dùng `extends` khi có quan hệ "is-a" thực sự rõ ràng (Chó LÀ Động vật).
- Dùng `implements` khi muốn định nghĩa 1 "hợp đồng" (contract) mà nhiều class không liên quan phải tuân theo.
- Dùng `mixin` để chia sẻ hành vi (behavior) giữa các class không cùng cây kế thừa — tránh lặp code.
- Luôn dùng `@override` khi ghi đè phương thức — giúp Dart cảnh báo nếu chữ ký (signature) sai.
- Ưu tiên `abstract class` khi muốn định nghĩa khung sườn chung, ép các lớp con implement 1 số phương thức bắt buộc.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
