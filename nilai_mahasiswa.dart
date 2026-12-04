
void main() {
  List<Map<String, dynamic>> mahasiswa = [
    {
      'nim': '2501001',
      'nama': 'Dyah',
      'nilai': 85,
      'email': 'dyah@gmail.com',
    },
    {
      'nim': '2501002',
      'nama': 'Tiara',
      'nilai': 90,
      'email': 'tiara@gmail.com',
    },
    {
      'nim': '2301003',
      'nama': 'Citra',
      'nilai': 75,
      'email': null,
    },
    {
      'nim': '2301004',
      'nama': 'Dina',
      'nilai': 80,
      'email': null,
    },
    {
      'nim': '2301005',
      'nama': 'Sari',
      'nilai': 95,
      'email': 'sari@gmail.com',
    },
  ];

  print('\n=== DATA NILAI MAHASISWA ===');

  for (var mhs in mahasiswa) {
    print(
      '${mhs['nim']} - '
      '${mhs['nama']} - '
      '${mhs['nilai']} - '
      '${grade(mhs['nilai'])} - '
      '${mhs['email'] ?? '-'}'
    );
  }

  var hasil = statistik(mahasiswa);

  print('\n=== STATISTIK NILAI ===');
  print('Rata-rata nilai : ${hasil.$1}');
  print('Nilai tertinggi : ${hasil.$2}');
  print('Nilai terendah  : ${hasil.$3}');

}

String grade(num nilai) => switch (nilai) {
  >= 85 => 'A',
  >= 75 => 'B',
  >= 65 => 'C',
  >= 50 => 'D',
  _ => 'E',
};


(double, num, num) statistik(List<Map<String, dynamic>> mahasiswa) {
  num total = 0;
  num tertinggi = mahasiswa[0]['nilai'];
  num terendah = mahasiswa[0]['nilai'];

  for (var mhs in mahasiswa) {
    num nilai = mhs['nilai'];

    total += nilai;

    if (nilai > tertinggi) {
      tertinggi = nilai;
    }

    if (nilai < terendah) {
      terendah = nilai;
    }
  }

  double rataRata = total / mahasiswa.length;

  return (rataRata, tertinggi, terendah);
}


