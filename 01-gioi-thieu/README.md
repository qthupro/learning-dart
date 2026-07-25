# 01. Giới thiệu & Cài đặt Dart

## Dart là gì?
Dart là ngôn ngữ lập trình do Google phát triển, dùng để xây dựng ứng dụng
di động (Flutter), web, server, CLI. Dart biên dịch được sang máy ảo JIT
(phát triển nhanh, hot reload) và AOT (native code, hiệu năng cao khi build).

## Cài đặt
1. Tải Dart SDK: https://dart.dev/get-dart
2. Kiểm tra: `dart --version`
3. Khuyến nghị dùng VS Code + extension "Dart".

## Chương trình đầu tiên
```dart
void main() {
  print('Xin chào Dart!');
}
```
Chạy bằng: `dart run vi_du.dart`

## Cấu trúc 1 file Dart
- Mọi chương trình Dart chạy từ hàm `main()`.
- Câu lệnh kết thúc bằng dấu `;`.
- Dart phân biệt hoa/thường (case-sensitive).

## ✅ Best Practice
- Đặt tên file theo `snake_case.dart` (ví dụ `user_service.dart`).
- Luôn có 1 hàm `main()` là điểm khởi đầu của chương trình/file thực thi.
- Dùng `dart format .` để tự động format code theo chuẩn.
- Dùng `dart analyze` để phát hiện lỗi/tự đánh giá code trước khi chạy.

## 📝 Bài tập
Xem file `bai-tap/de-bai.dart`.
