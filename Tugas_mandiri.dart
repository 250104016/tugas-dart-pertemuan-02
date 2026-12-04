// 1. Bilangan prima
bool isPrima(int n) {
  if (n < 2) return false;
  for (var i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

// 2. Faktorial
int faktorial(int n) {
  var hasil = 1;
  for (var i = 2; i <= n; i++) {
    hasil *= i;
  }
  return hasil;
}

// 3. Palindrom (abaikan huruf besar dan spasi/simbol)
bool isPalindrom(String s) {
  final bersih = s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  return bersih == bersih.split('').reversed.join();
}

// 4. FizzBuzz (memakai switch expression + pattern)
String fizzBuzz(int i) => switch ((i % 3, i % 5)) {
  (0, 0) => 'FizzBuzz',
  (0, _) => 'Fizz',
  (_, 0) => 'Buzz',
  _ => '$i',
};

// 5. Fibonacci
List<int> fibonacci(int n) {
  final hasil = <int>[];
  var a = 0, b = 1;
  for (var i = 0; i < n; i++) {
    hasil.add(a);
    (a, b) = (b, a + b);
  }
  return hasil;
}

// 6. Angka terbesar
int terbesar(List<int> data) => data.reduce((a, b) => a > b ? a : b);

// 7. Jumlah digit
int jumlahDigit(int n) {
  var sisa = n.abs();
  var total = 0;
  while (sisa > 0) {
    total += sisa % 10;
    sisa ~/= 10;
  }
  return total;
}

// 8. Membalik string
String balik(String s) => s.split('').reversed.join();

// 9. Genap atau ganjil
String genapGanjil(int n) => n.isEven ? 'Genap' : 'Ganjil';

// 10. Hitung huruf vokal
int hitungVokal(String s) =>
    s.toLowerCase().split('').where((c) => 'aiueo'.contains(c)).length;

void main() {
  print('1. Prima 17? ${isPrima(17)}');
  print('2. 5! = ${faktorial(5)}');
  print('3. "Katak" palindrom? ${isPalindrom('Katak')}');
  print('4. FizzBuzz 1-15:');
  print('5. Fibonacci 10: ${fibonacci(10)}');
  print('6. Terbesar: ${terbesar([4, 9, 2, 7])}');
  print('7. Jumlah digit 1234: ${jumlahDigit(1234)}');
  print('8. Balik "flutter": ${balik('flutter')}');
  print('9. 7 adalah ${genapGanjil(7)}');
  print('10. Vokal pada "pemrograman": ${hitungVokal('pemrograman')}');
}
