# Intern GITS - Dart Programming Solutions

## 1. A000124 of Sloane's OEIS (`A000124_of_sloanesOEIS.dart`)

**Deskripsi:**
Menghitung dan menampilkan deret A000124 dari Sloane's OEIS dengan formula: `n * (n + 1) / 2 + 1`

**Cara Kerja:**

- Fungsi `calculateA000124(int n)` mengiterasi dari 0 hingga n-1
- Setiap iterasi menghitung nilai menggunakan formula `i * (i + 1) ~/ 2 + 1`
- Hasil digabung dengan separator `-`

**Contoh:**

```
Input: 7
Output: 1-2-4-7-11-16-22
```

---

## 2. Dense Ranking (`dense_rangking.dart`)

**Deskripsi:**
Menentukan peringkat Alice dalam sebuah game berdasarkan sistem dense ranking (tidak ada gap dalam peringkat).

**Cara Kerja:**

- Fungsi `denseRanking(List<int> scores, List<int> alice)` menerima daftar skor dan skor Alice
- Membuat list skor unik yang sudah terurut descending
- Untuk setiap skor Alice, hitung peringkatnya dengan membandingkan dengan skor unik
- Peringkat dimulai dari 1 dan bertambah jika skor Alice lebih kecil dari skor unik

**Contoh:**

```
Scores: [100, 100, 50, 40, 40, 20, 10]
Alice: [5, 25, 50, 120]
Output: [6, 4, 3, 1]
```

---

## 3. Highest Palindrome (`palindrome.dart`)

**Deskripsi:**
Mencari palindrome terbesar yang dapat dibentuk dengan mengubah maksimal k digit dari sebuah string angka.

**Cara Kerja:**
Fungsi utama `palindrome(String value, int k)` menggunakan 2 tahap rekursif:

### Tahap 1: `makePalindrome()`

- Membuat string menjadi palindrome dengan rekursif dari kedua ujung
- Memilih digit yang lebih besar untuk dipertahankan
- Melacak posisi yang diubah dan menghitung jumlah perubahan
- Jika perubahan > k, return "-1"

### Tahap 2: `maximizePalindrome()`

- Memaksimalkan nilai palindrome dengan mengubah digit menjadi '9'
- Jika posisi sudah pernah diubah, hanya butuh 1 perubahan untuk kedua sisi
- Jika posisi belum diubah, butuh 2 perubahan untuk kedua sisi
- Untuk karakter tengah (jika panjang ganjil), ubah menjadi '9' jika ada sisa k

**Contoh:**

```
Input: "3943", k=1
Output: "3993"

Input: "932239", k=2
Output: "992299"
```

**Aturan:**

- Menggunakan rekursif, tidak ada looping
- Return "-1" jika tidak bisa membuat palindrome dengan k perubahan
