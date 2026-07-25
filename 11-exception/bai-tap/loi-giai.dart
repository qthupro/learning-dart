void main() {
  try {
    print(chia(10, 0));
  } on ChiaChoZeroException catch (e) {
    print('Lỗi: $e');
  }

  print(chia(10, 2));
}

class ChiaChoZeroException implements Exception {
  final String message;
  ChiaChoZeroException(this.message);

  @override
  String toString() => 'ChiaChoZeroException: $message';
}

double chia(int a, int b) {
  if (b == 0) {
    throw ChiaChoZeroException('Không thể chia $a cho 0');
  }
  return a / b;
}
