# 12. Async/Await, Future, Stream cơ bản

## Future — đại diện cho giá trị sẽ có trong tương lai
```dart
Future<String> layDuLieu() async {
  await Future.delayed(Duration(seconds: 2)); // giả lập gọi API
  return 'Dữ liệu đã tải xong';
}
```

## async/await
```dart
void main() async {
  print('Bắt đầu tải...');
  String duLieu = await layDuLieu(); // chờ Future hoàn thành
  print(duLieu);
  print('Kết thúc');
}
```

## Xử lý lỗi trong async
```dart
Future<int> chiaAsync(int a, int b) async {
  if (b == 0) throw Exception('Không thể chia cho 0');
  return a ~/ b;
}

void main() async {
  try {
    var kq = await chiaAsync(10, 0);
    print(kq);
  } catch (e) {
    print('Lỗi: $e');
  }
}
```

## Future.wait — chạy nhiều Future song song
```dart
void main() async {
  var ketQua = await Future.wait([
    layDuLieu(),
    layDuLieuKhac(),
  ]);
  print(ketQua); // list kết quả của cả 2
}
```

## Stream — chuỗi nhiều giá trị theo thời gian
```dart
Stream<int> demSo() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i; // phát ra 1 giá trị
  }
}

void main() async {
  await for (var so in demSo()) {
    print(so);
  }
}
```

## ✅ Best Practice
- Luôn dùng `try/catch` quanh `await` để xử lý lỗi bất đồng bộ, thay vì để chương trình crash.
- Dùng `Future.wait()` khi có nhiều tác vụ **độc lập** có thể chạy song song — nhanh hơn nhiều so với await tuần tự.
- Không `await` tuần tự khi các tác vụ không phụ thuộc lẫn nhau (anti-pattern gây chậm chương trình không cần thiết).
- Đặt tên hàm async rõ ràng, có thể thêm hậu tố gợi ý (VD: `layDuLieuAsync`) tùy convention team.
- Với `Stream`, nhớ hủy (`cancel()`) subscription khi không cần nữa để tránh rò rỉ bộ nhớ (memory leak), đặc biệt trong Flutter.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
