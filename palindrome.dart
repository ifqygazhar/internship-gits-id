String palindrome(String value, int k) {
  List<String> chars = value.split('');
  int n = chars.length;

  List<bool> changed = List.filled(n, false);

  int changes = makePalindrome(chars, 0, n - 1, changed, 0, k);

  if (changes > k) return "-1";

  maximizePalindrome(chars, 0, n - 1, changed, k - changes);

  return chars.join('');
}

int makePalindrome(
  List<String> chars,
  int left,
  int right,
  List<bool> changed,
  int changesUsed,
  int k,
) {
  if (left >= right) return changesUsed;

  if (chars[left] != chars[right]) {
    if (chars[left].compareTo(chars[right]) > 0) {
      chars[right] = chars[left];
      changed[right] = true;
    } else {
      chars[left] = chars[right];
      changed[left] = true;
    }
    return makePalindrome(
      chars,
      left + 1,
      right - 1,
      changed,
      changesUsed + 1,
      k,
    );
  }

  return makePalindrome(chars, left + 1, right - 1, changed, changesUsed, k);
}

void maximizePalindrome(
  List<String> chars,
  int left,
  int right,
  List<bool> changed,
  int remainingChanges,
) {
  if (left >= right || remainingChanges <= 0) return;

  if (chars[left] != '9') {
    if ((changed[left] || changed[right]) && remainingChanges >= 1) {
      chars[left] = chars[right] = '9';
      maximizePalindrome(
        chars,
        left + 1,
        right - 1,
        changed,
        remainingChanges - 1,
      );
    } else if (!changed[left] && !changed[right] && remainingChanges >= 2) {
      chars[left] = chars[right] = '9';
      maximizePalindrome(
        chars,
        left + 1,
        right - 1,
        changed,
        remainingChanges - 2,
      );
    } else {
      maximizePalindrome(chars, left + 1, right - 1, changed, remainingChanges);
    }
  } else {
    maximizePalindrome(chars, left + 1, right - 1, changed, remainingChanges);
  }

  if (left == right && remainingChanges > 0) {
    chars[left] = '9';
  }
}

void main() {
  print(palindrome("3943", 1));
  print(palindrome("932239", 2));
}
