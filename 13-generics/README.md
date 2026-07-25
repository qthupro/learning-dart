# 13. Generics

Generics cho phép viết code **dùng lại được** với nhiều kiểu dữ liệu khác nhau
mà vẫn giữ được kiểm tra kiểu (type-safety) lúc biên dịch.

## Class generic
```dart
class Hop<T> {
  T noiDung;
  Hop(this.noiDung);

  void hienThi() => print('Nội dung: $noiDung');
}

var hopSo = Hop<int>(10);
var hopChu = Hop<String>('Xin chào');
```

## Hàm generic
```dart
T layPhanTuDauTien<T>(List<T> danhSach) {
  return danhSach.first;
}

print(layPhanTuDauTien<int>([1, 2, 3]));       // 1
print(layPhanTuDauTien<String>(['a', 'b']));   // a
```

## Bounded type — giới hạn kiểu generic
```dart
// T phải là kiểu con của num (int hoặc double)
T layGiaTriLon<T extends num>(T a, T b) {
  return a > b ? a : b;
}

print(layGiaTriLon<int>(3, 7));      // 7
print(layGiaTriLon<double>(1.5, 0.5)); // 1.5
```

## Generic với nhiều kiểu
```dart
class CapDoi<K, V> {
  K khoa;
  V giaTri;
  CapDoi(this.khoa, this.giaTri);
}

var capDoi = CapDoi<String, int>('tuoi', 20);
```

## ✅ Best Practice
- Dùng generic khi viết class/hàm dùng chung cho nhiều kiểu (VD: `List<T>`, `ApiResponse<T>`) thay vì lặp code hoặc dùng `dynamic`.
- Đặt tên tham số kiểu ngắn gọn theo quy ước: `T` (Type), `K`/`V` (Key/Value), `E` (Element).
- Dùng bounded types (`<T extends SomeClass>`) khi cần đảm bảo kiểu generic có 1 số hành vi/thuộc tính nhất định.
- Generics giúp phát hiện lỗi kiểu dữ liệu ngay lúc biên dịch thay vì runtime — ưu tiên hơn `dynamic` bất cứ khi nào có thể.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
