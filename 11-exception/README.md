# 11. Xử lý ngoại lệ (Exception)

## try / catch / finally
```dart
try {
  int ketQua = 10 ~/ 0; // ném IntegerDivisionByZeroException
} catch (e) {
  print('Lỗi: $e');
} finally {
  print('Luôn chạy dù có lỗi hay không');
}
```

## Bắt lỗi cụ thể + stack trace
```dart
try {
  // ...
} on FormatException catch (e) {
  print('Lỗi định dạng: $e');
} on RangeError catch (e, stackTrace) {
  print('Lỗi phạm vi: $e');
  print(stackTrace);
} catch (e) {
  print('Lỗi khác: $e');
}
```

## Custom exception (tự định nghĩa)
```dart
class SoDuKhongDuException implements Exception {
  final String message;
  SoDuKhongDuException(this.message);

  @override
  String toString() => 'SoDuKhongDuException: $message';
}

void rutTien(double soDu, double soTien) {
  if (soTien > soDu) {
    throw SoDuKhongDuException('Số dư không đủ để rút $soTien');
  }
}
```

## ✅ Best Practice
- Bắt lỗi **cụ thể** trước (`on FormatException`), lỗi chung (`catch (e)`) sau cùng.
- Không nên "nuốt" lỗi (catch rồi không làm gì) — ít nhất phải log lại.
- Tạo custom exception cho các lỗi nghiệp vụ (business logic) để code dễ đọc và dễ debug hơn `Exception('lỗi chung chung')`.
- Dùng `finally` để dọn dẹp tài nguyên (đóng file, đóng kết nối) — luôn chạy bất kể có lỗi hay không.
- Không dùng exception để điều khiển luồng chương trình thông thường (VD: dùng try/catch thay cho if/else) — chỉ dùng cho tình huống ngoại lệ thực sự.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
