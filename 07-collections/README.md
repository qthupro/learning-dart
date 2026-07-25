# 07. Collections: List, Set, Map

## List (danh sách có thứ tự, cho phép trùng)
```dart
List<int> so = [1, 2, 3];
so.add(4);
so.remove(2);
print(so[0]);        // truy cập theo index
print(so.length);
List<int> rong = []; // hoặc <int>[]
```

## Set (tập hợp, không trùng, không thứ tự)
```dart
Set<String> ten = {'An', 'Bình', 'An'}; // chỉ giữ 1 'An'
ten.add('Chi');
print(ten.contains('An'));
```

## Map (key-value)
```dart
Map<String, int> tuoi = {'An': 20, 'Bình': 25};
tuoi['Chi'] = 22;       // thêm/sửa
print(tuoi['An']);      // đọc theo key
tuoi.remove('Bình');
tuoi.forEach((k, v) => print('$k: $v'));
```

## Các hàm cao cấp (functional) — RẤT hay dùng
```dart
var so = [1, 2, 3, 4, 5];

var gapDoi = so.map((n) => n * 2).toList();       // [2,4,6,8,10]
var soChan = so.where((n) => n % 2 == 0).toList(); // [2,4]
var tong = so.reduce((a, b) => a + b);              // 15
var tongCo0 = so.fold(0, (tong, n) => tong + n);    // 15
bool coSo3 = so.any((n) => n == 3);                 // true
bool tatCaDuong = so.every((n) => n > 0);           // true
```

## ✅ Best Practice
- Luôn khai báo kiểu generic rõ ràng: `List<String>` thay vì `List` — giúp Dart kiểm tra kiểu và IDE gợi ý tốt hơn.
- Ưu tiên `map/where/fold` thay vì vòng lặp thủ công khi biến đổi/lọc dữ liệu — code ngắn gọn, dễ đọc (functional style).
- Dùng `Set` khi cần đảm bảo phần tử không trùng lặp, không quan tâm thứ tự.
- Dùng `const []`/`const {}` cho collection không đổi để tối ưu hiệu năng.
- Cẩn thận: `list[index]` với index không tồn tại sẽ ném `RangeError` — kiểm tra `length` trước khi truy cập.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
