# 02. Biến & Kiểu dữ liệu

## Khai báo biến
```dart
var ten = 'An';        // Dart tự suy luận kiểu (type inference) -> String
String hoTen = 'An';   // khai báo kiểu tường minh
final tuoi = 20;       // gán 1 lần, giá trị xác định lúc runtime
const pi = 3.14;       // gán 1 lần, giá trị xác định lúc compile-time
dynamic bienDong = 1;  // kiểu có thể thay đổi (hạn chế dùng)
```

## Các kiểu dữ liệu cơ bản
| Kiểu | Ví dụ | Ghi chú |
|------|-------|---------|
| `int` | `10` | số nguyên |
| `double` | `3.14` | số thực |
| `num` | `10` hoặc `3.14` | cha của int & double |
| `String` | `'hello'` | chuỗi ký tự |
| `bool` | `true/false` | luận lý |
| `List<T>` | `[1,2,3]` | danh sách |
| `Map<K,V>` | `{'a':1}` | ánh xạ key-value |

## `final` vs `const`
- `const`: hằng số **biên dịch** (compile-time constant) — giá trị phải biết trước khi chạy.
- `final`: chỉ gán được **1 lần** nhưng giá trị có thể tính lúc runtime (VD: `DateTime.now()`).

## String interpolation
```dart
var ten = 'An';
print('Xin chào $ten');           // chèn biến
print('Độ dài: ${ten.length}');   // chèn biểu thức
```

## ✅ Best Practice
- Ưu tiên `final`/`const` hơn `var` nếu biến không thay đổi giá trị — giúp code an toàn, dễ đọc.
- Tránh dùng `dynamic` trừ khi thực sự cần thiết (mất kiểm tra kiểu lúc biên dịch).
- Đặt tên biến theo `camelCase`, mô tả rõ ý nghĩa (`soLuongSanPham` thay vì `x`).
- Dùng string interpolation (`$bien`) thay vì nối chuỗi bằng `+`.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
