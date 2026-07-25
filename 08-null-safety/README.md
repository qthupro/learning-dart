# 08. Null Safety

Dart mặc định **không cho phép biến null**, trừ khi bạn khai báo rõ ràng bằng `?`.

## Kiểu nullable vs non-nullable
```dart
String ten = 'An';     // KHÔNG được null
String? bietDanh;       // ĐƯỢC null (mặc định = null)
```

## Toán tử null-aware
```dart
String? ten;
print(ten?.length);        // gọi an toàn: null nếu ten null
print(ten ?? 'Không có');  // giá trị mặc định nếu null
ten ??= 'Khách';            // gán nếu đang null
```

## `!` (null assertion) — ép Dart tin rằng giá trị không null
```dart
String? ten = layTen();
print(ten!.length); // nếu ten thực sự null -> crash runtime
```
⚠️ Chỉ dùng `!` khi **chắc chắn 100%** giá trị không null, nếu không sẽ gây lỗi runtime.

## `late` — khai báo biến non-nullable nhưng gán giá trị sau
```dart
late String ten;
void khoiTao() {
  ten = 'An'; // gán trước khi dùng
}
```

## ✅ Best Practice
- Hạn chế tối đa dùng `!` — mỗi lần dùng là 1 rủi ro crash tiềm ẩn.
- Ưu tiên `??` để cung cấp giá trị mặc định thay vì `!`.
- Chỉ dùng `late` khi chắc chắn biến sẽ được gán giá trị trước khi sử dụng (VD: trong constructor hoặc `initState`).
- Thiết kế API/hàm sao cho càng ít tham số nullable càng tốt — giảm rủi ro lỗi null.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
