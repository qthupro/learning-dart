# 05. Vòng lặp

## for
```dart
for (int i = 0; i < 5; i++) {
  print(i);
}
```

## for-in (duyệt collection)
```dart
for (var item in [1, 2, 3]) {
  print(item);
}
```

## while / do-while
```dart
int i = 0;
while (i < 5) {
  print(i);
  i++;
}

int j = 0;
do {
  print(j);
  j++;
} while (j < 5);
```

## break / continue
```dart
for (int i = 0; i < 10; i++) {
  if (i == 3) continue; // bỏ qua lần lặp này
  if (i == 6) break;    // thoát vòng lặp
  print(i);
}
```

## ✅ Best Practice
- Dùng `for-in` khi chỉ cần duyệt qua phần tử, không cần chỉ số (index) — code sạch hơn.
- Dùng `for` truyền thống khi cần chỉ số hoặc duyệt nhiều collection song song.
- Với các thao tác biến đổi/lọc dữ liệu, cân nhắc dùng các hàm collection (`map`, `where` — xem phần 07) thay vì viết vòng lặp thủ công.
- Tránh vòng lặp `while (true)` nếu không có điều kiện `break` rõ ràng — dễ gây treo chương trình.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
