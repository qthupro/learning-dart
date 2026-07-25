# 14. Extension Methods & Tiện ích code sạch

## Extension method — thêm hàm mới vào 1 kiểu có sẵn (kể cả kiểu của Dart)
```dart
extension StringExtension on String {
  String vietHoaChuCai() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  bool get laEmail => contains('@') && contains('.');
}

print('an'.vietHoaChuCai()); // 'An'
print('a@b.com'.laEmail);     // true
```

## Extension trên kiểu số
```dart
extension IntExtension on int {
  bool get laSoNguyenTo {
    if (this < 2) return false;
    for (int i = 2; i * i <= this; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }
}

print(7.laSoNguyenTo); // true
```

## Một số tiện ích thường dùng trong Dart
- `list.isEmpty` / `list.isNotEmpty` thay vì `list.length == 0`
- `?.let` không có sẵn trong Dart (khác Kotlin) — dùng `if (x != null)` hoặc `??`
- `Object.hashCode`, `==` nên override cùng nhau khi so sánh object theo giá trị
- `Iterable.firstWhere(test, orElse: () => giaTriMacDinh)` để tránh lỗi khi không tìm thấy

## ✅ Best Practice
- Dùng extension để thêm hành vi cho kiểu có sẵn (`String`, `int`, `DateTime`...) mà **không cần** kế thừa hay sửa đổi class gốc.
- Đặt tên extension rõ ràng, kèm hậu tố `Extension` hoặc mô tả rõ (VD: `StringValidation`).
- Không lạm dụng extension để "giấu" logic phức tạp — chỉ nên dùng cho các hàm tiện ích ngắn gọn, dễ hiểu.
- Luôn override cả `==` và `hashCode` cùng lúc khi định nghĩa so sánh giá trị cho 1 class.
- Format code thường xuyên bằng `dart format .` và chạy `dart analyze` trước khi commit — giữ code base sạch, nhất quán.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
