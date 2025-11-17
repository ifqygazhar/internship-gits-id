// n * (n + 1) / 2 + 1 (A000124 of Sloane's OEIS)

String calculateA000124(int n) {
  String print = '';
  for (int i = 0; i < n; i++) {
    int result = i * (i + 1) ~/ 2 + 1;
    print += '$result';
    if (i < n - 1) print += '-';
  }
  return print;
}

void main() {
  print(calculateA000124(7));
}
