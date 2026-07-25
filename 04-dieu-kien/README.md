# 04. Cấu trúc điều kiện

## if / else if / else
```dart
if (diem >= 8) {
  print('Giỏi');
} else if (diem >= 6.5) {
  print('Khá');
} else {
  print('Cần cố gắng');
}
```

## switch (Dart 3+ hỗ trợ pattern matching mạnh mẽ)
```dart
switch (mau) {
  case 'do':
    print('Màu đỏ');
  case 'xanh':
    print('Màu xanh');
  default:
    print('Không xác định');
}
```

## switch dạng biểu thức (Dart 3+)
```dart
String tenMau = switch (mau) {
  'do' => 'Màu đỏ',
  'xanh' => 'Màu xanh',
  _ => 'Không xác định',
};
```

## ✅ Best Practice
- Luôn dùng `{}` cho khối `if`, kể cả khi chỉ có 1 dòng — tránh lỗi khi sửa code sau này.
- Với nhiều điều kiện rời rạc (so sánh 1 biến với nhiều giá trị cố định), ưu tiên `switch` thay vì chuỗi `if/else if`.
- Từ Dart 3, dùng `switch` dạng biểu thức để code ngắn gọn hơn khi trả về giá trị.
- Không quên `break` khi dùng `switch` dạng cũ (thực ra Dart tự break, không rơi xuống case tiếp theo — khác C/Java).

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
