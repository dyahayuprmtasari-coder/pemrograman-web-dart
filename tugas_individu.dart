
void main() {
  soal1();
  soal2();
  soal3();
  soal4();
  soal5();
  soal6();
  soal7();
  soal8();
  soal9();
  soal10();
}

// 1. Menentukan Bilangan Prima
void soal1() {
  print('\n=== SOAL 1: BILANGAN PRIMA ===');

  int angka = 7;
  bool prima = true;

  if (angka <= 1) {
    prima = false;
  } else {
    for (int i = 2; i < angka; i++) {
      if (angka % i == 0) {
        prima = false;
        break;
      }
    }
  }

  print('Angka: $angka');
  print(prima ? 'Bilangan Prima' : 'Bukan Bilangan Prima');
}

// 2. Menghitung Faktorial
void soal2() {
  print('\n=== SOAL 2: FAKTORIAL ===');

  int angka = 5;
  int faktorial = 1;

  for (int i = 1; i <= angka; i++) {
    faktorial *= i;
  }

  print('Angka: $angka');
  print('Faktorial: $faktorial');
}

// 3. Menentukan Palindrome
void soal3() {
  print('\n=== SOAL 3: PALINDROME ===');

  String kata = 'katak';
  String balik = kata.split('').reversed.join('');

  print('Kata: $kata');
  print(kata == balik ? 'Palindrome' : 'Bukan Palindrome');
}

// 4. FizzBuzz
void soal4() {
  print('\n=== SOAL 4: FIZZBUZZ ===');

  for (int i = 1; i <= 30; i++) {
    if (i % 3 == 0 && i % 5 == 0) {
      print('FizzBuzz');
    } else if (i % 3 == 0) {
      print('Fizz');
    } else if (i % 5 == 0) {
      print('Buzz');
    } else {
      print(i);
    }
  }
}

// 5. Deret Fibonacci
void soal5() {
  print('\n=== SOAL 5: FIBONACCI ===');

  int jumlah = 10;
  int angkaPertama = 0;
  int angkaKedua = 1;

  for (int i = 0; i < jumlah; i++) {
    print(angkaPertama);

    int berikutnya = angkaPertama + angkaKedua;
    angkaPertama = angkaKedua;
    angkaKedua = berikutnya;
  }
}

// 6. Membalik String
void soal6() {
  print('\n=== SOAL 6: REVERSE STRING ===');

  String kata = 'Pemrograman';
  String hasil = '';

  for (int i = kata.length - 1; i >= 0; i--) {
    hasil += kata[i];
  }

  print('Kata: $kata');
  print('Hasil dibalik: $hasil');
}

// 7. Menghitung Huruf Vokal
void soal7() {
  print('\n=== SOAL 7: MENGHITUNG HURUF VOKAL ===');

  String kata = 'Pemrograman';
  String vokal = 'aiueo';
  int jumlah = 0;

  for (int i = 0; i < kata.length; i++) {
    if (vokal.contains(kata[i].toLowerCase())) {
      jumlah++;
    }
  }

  print('Kata: $kata');
  print('Jumlah huruf vokal: $jumlah');
}

// 8. Menentukan Ganjil atau Genap
void soal8() {
  print('\n=== SOAL 8: GANJIL ATAU GENAP ===');

  int angka = 15;

  if (angka % 2 == 0) {
    print('$angka adalah bilangan Genap');
  } else {
    print('$angka adalah bilangan Ganjil');
  }
}

// 9. Menghitung Banyak Digit
void soal9() {
  print('\n=== SOAL 9: MENGHITUNG JUMLAH DIGIT ===');

  int angka = 2026;
  int jumlahDigit = angka.abs().toString().length;

  print('Angka: $angka');
  print('Jumlah digit: $jumlahDigit');
}

// 10. Menjumlahkan Seluruh Digit
void soal10() {
  print('\n=== SOAL 10: MENJUMLAHKAN SELURUH DIGIT ===');

  int angka = 2026;
  int sementara = angka.abs();
  int jumlah = 0;

  while (sementara > 0) {
    int digit = sementara % 10;
    jumlah += digit;
    sementara ~/= 10;
  }

  print('Angka: $angka');
  print('Jumlah seluruh digit: $jumlah');
}
