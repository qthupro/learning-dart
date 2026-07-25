# 06. Hàm (Functions)

## Khai báo cơ bản
```dart
int cong(int a, int b) {
  return a + b;
}

// Arrow function (1 biểu thức duy nhất)
int cong2(int a, int b) => a + b;
```

## Tham số optional (positional) — trong `[]`
```dart
String chao(String ten, [String? loiChao]) {
  return '${loiChao ?? "Xin chào"}, $ten!';
}
chao('An');                 // Xin chào, An!
chao('An', 'Chào buổi sáng'); // Chào buổi sáng, An!
```

## Tham số named — trong `{}`
```dart
void taoNguoiDung({required String ten, int tuoi = 18}) {
  print('$ten, $tuoi tuổi');
}
taoNguoiDung(ten: 'Bình');            // Bình, 18 tuổi
taoNguoiDung(ten: 'Bình', tuoi: 25);  // Bình, 25 tuổi
```

## Hàm là 1st-class citizen (truyền như biến)
```dart
void thucThi(int Function(int, int) phepToan, int a, int b) {
  print(phepToan(a, b));
}
thucThi((a, b) => a * b, 3, 4); // 12
```

## ✅ Best Practice
- Dùng **named parameters** (`{}`) khi hàm có nhiều tham số — giúp code gọi hàm dễ đọc, tránh nhầm thứ tự.
- Dùng `required` cho named parameter bắt buộc.
- Đặt tên hàm bằng động từ, rõ nghĩa: `tinhTongDon`, `layDanhSachSanPham`.
- Hàm chỉ nên làm **1 việc** (Single Responsibility) — nếu hàm quá dài, tách nhỏ ra.
- Dùng arrow function (`=>`) cho hàm ngắn gọn 1 dòng, giúp code súc tích.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
