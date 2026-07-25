# 🎯 Học Dart Từ Cơ Bản

Repo tự học Dart theo từng phần, đi từ cú pháp cơ bản đến OOP, async, generics.
Mỗi thư mục = 1 chủ đề, gồm:

- `README.md` — Giải thích lý thuyết + **Best Practice**
- `vi_du.dart` — Code ví dụ chạy được ngay
- `bai-tap/` — Bài tập tự luyện (có file đề `de-bai.dart` và `loi-giai.dart`)

## 📚 Lộ trình học (đi theo thứ tự)

| # | Chủ đề | Nội dung chính |
|---|--------|----------------|
| 01 | [Giới thiệu & Cài đặt](./01-gioi-thieu) | Cài Dart SDK, chạy chương trình đầu tiên |
| 02 | [Biến & Kiểu dữ liệu](./02-bien-va-kieu-du-lieu) | `var`, `final`, `const`, `int`, `double`, `String`, `bool` |
| 03 | [Toán tử](./03-toan-tu) | Số học, so sánh, logic, `??`, `?.`, cascade `..` |
| 04 | [Điều kiện](./04-dieu-kien) | `if/else`, `switch`, toán tử ba ngôi |
| 05 | [Vòng lặp](./05-vong-lap) | `for`, `while`, `do-while`, `for-in` |
| 06 | [Hàm](./06-ham) | Khai báo hàm, tham số optional/named, arrow function |
| 07 | [Collections](./07-collections) | `List`, `Set`, `Map`, các hàm cao cấp (`map`, `where`, `reduce`) |
| 08 | [Null Safety](./08-null-safety) | `?`, `!`, `late`, `??=` |
| 09 | [OOP - Class](./09-oop-class) | Class, constructor, getter/setter |
| 10 | [Kế thừa & Mixin](./10-ke-thua-mixin-interface) | `extends`, `implements`, `with`, abstract class |
| 11 | [Exception](./11-exception) | `try/catch/finally`, custom exception |
| 12 | [Async/Await](./12-async-await) | `Future`, `async/await`, `Stream` cơ bản |
| 13 | [Generics](./13-generics) | Class/hàm generic, bounded types |
| 14 | [Extension & Tiện ích](./14-extension-va-tien-ich) | Extension methods, tips code sạch |

## 🚀 Cách sử dụng

```bash
# Cài Dart SDK: https://dart.dev/get-dart
dart --version

# Chạy 1 file ví dụ
dart run 02-bien-va-kieu-du-lieu/vi_du.dart

# Làm bài tập: mở file de-bai.dart, code phần TODO, rồi so với loi-giai.dart
dart run 02-bien-va-kieu-du-lieu/bai-tap/de-bai.dart
```

## ✅ Nguyên tắc học hiệu quả

1. Đọc README của phần đó → hiểu lý thuyết + best practice.
2. Chạy thử `vi_du.dart`, sửa linh tinh để xem điều gì xảy ra.
3. Làm bài tập trong `bai-tap/de-bai.dart` **trước khi** xem lời giải.
4. Chỉ xem `loi-giai.dart` sau khi đã thử hết sức.

Chúc bạn học Dart vui vẻ! 🎯
