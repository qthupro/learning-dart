# 03. Toán tử (Operators)

## Số học
`+  -  *  /  ~/ (chia lấy nguyên)  %  (chia lấy dư)`

## So sánh
`==  !=  >  <  >=  <=`

## Logic
`&&  ||  !`

## Gán
`=  +=  -=  *=  /=  ??=`

## Toán tử null-aware (đặc trưng của Dart)
```dart
String? ten;                 // ten có thể null
print(ten ?? 'Ẩn danh');     // nếu ten null -> in 'Ẩn danh'
ten ??= 'Mặc định';          // nếu ten null thì gán 'Mặc định'
print(ten?.length);          // gọi .length chỉ khi ten khác null
```

## Toán tử cascade `..`
Cho phép gọi nhiều method/thuộc tính liên tiếp trên cùng 1 object mà không cần lặp lại tên biến:
```dart
var list = [3, 1, 2]
  ..sort()
  ..add(4);
print(list); // [1, 2, 3, 4]
```

## Toán tử ba ngôi (ternary)
```dart
var ketQua = (tuoi >= 18) ? 'Người lớn' : 'Trẻ em';
```

## ✅ Best Practice
- Ưu tiên `??` và `?.` thay vì viết `if (x != null)` dài dòng khi có thể.
- Tránh lạm dụng toán tử ba ngôi lồng nhau — code khó đọc.
- Dùng `..` (cascade) khi cấu hình nhiều thuộc tính trên 1 object để code gọn.
- Cẩn thận `/` luôn trả về `double`, dùng `~/` khi cần kết quả `int`.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
