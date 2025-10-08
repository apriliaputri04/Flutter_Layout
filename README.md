**JOBSHEET 5 LAYOUT DAN NAVIGASI**

## 👩‍🎓 Identitas
- Nama: Aprilia Putri Anggraeni  
- NIM: 2341760043  
- Kelas: 3F – SIB/05  

--------------------------------------------------------------------------------------------------------------------------------------------------

**Praktikum 1: Membangun Layout di Flutter**
<br>Langkah 1: Buat Project Baru
<br>Buatlah sebuah project flutter baru dengan nama layout_flutter. Atau sesuaikan style laporan praktikum yang Anda buat.

![Screenshot layout_flutter](images/Pratikum1/01.jpg)

Langkah 2: Buka file lib/main.dart
<br>Buka file main.dart lalu ganti dengan kode berikut. Isi nama dan NIM Anda di text title.

![Screenshot layout_flutter](images/Pratikum1/02.png)
Output Program :
![Screenshot layout_flutter](images/Pratikum1/03.png)

Langkah 3: Identifikasi layout diagram
<br>Langkah pertama adalah memecah tata letak menjadi elemen dasarnya:
- Identifikasi baris dan kolom.
- Apakah tata letaknya menyertakan kisi-kisi (grid)?
- Apakah ada elemen yang tumpang tindih?
- Apakah UI memerlukan tab?
- Perhatikan area yang memerlukan alignment, padding, atau borders.
<br>Pertama, identifikasi elemen yang lebih besar. Dalam contoh ini, empat elemen disusun menjadi sebuah kolom: sebuah gambar, dua baris, dan satu blok teks.

![Screenshot layout_flutter](images/Pratikum1/04.png)

Selanjutnya, buat diagram setiap baris. Baris pertama, disebut bagian Judul, memiliki 3 anak: kolom teks, ikon bintang, dan angka. Anak pertamanya, kolom, berisi 2 baris teks. Kolom pertama itu memakan banyak ruang, sehingga harus dibungkus dengan widget yang Diperluas.

![Screenshot layout_flutter](images/Pratikum1/05.png)

Baris kedua, disebut bagian Tombol, juga memiliki 3 anak: setiap anak merupakan kolom yang berisi ikon dan teks.

![Screenshot layout_flutter](images/Pratikum1/06.png)

Setelah tata letak telah dibuat diagramnya, cara termudah adalah dengan menerapkan pendekatan bottom-up. Untuk meminimalkan kebingungan visual dari kode tata letak yang banyak bertumpuk, tempatkan beberapa implementasi dalam variabel dan fungsi.

Langkah 4: Implementasi title row
<br>Pertama, Anda akan membuat kolom bagian kiri pada judul. Tambahkan kode berikut di bagian atas metode build() di dalam kelas MyApp:

![Screenshot layout_flutter](images/Pratikum1/07.png)

<br>/* soal 1 */ Letakkan widget Column di dalam widget Expanded agar menyesuaikan ruang yang tersisa di dalam widget Row. Tambahkan properti crossAxisAlignment ke CrossAxisAlignment.start sehingga posisi kolom berada di awal baris.
<br>/* soal 2 */ Letakkan baris pertama teks di dalam Container sehingga memungkinkan Anda untuk menambahkan padding = 8. Teks ‘Batu, Malang, Indonesia' di dalam Column, set warna menjadi abu-abu.
<br>/* soal 3 */ Dua item terakhir di baris judul adalah ikon bintang, set dengan warna merah, dan teks "41". Seluruh baris ada di dalam Container dan beri padding di sepanjang setiap tepinya sebesar 32 piksel. Kemudian ganti isi body text ‘Hello World' dengan variabel titleSection seperti berikut:

![Screenshot layout_flutter](images/Pratikum1/08.png)

**Praktikum 2: Implementasi button row**
<br>Langkah 1: Buat method Column _buildButtonColumn
<br>Bagian tombol berisi 3 kolom yang menggunakan tata letak yang sama—sebuah ikon di atas baris teks. Kolom pada baris ini diberi jarak yang sama, dan teks serta ikon diberi warna primer.
<br>Karena kode untuk membangun setiap kolom hampir sama, buatlah metode pembantu pribadi bernama buildButtonColumn(), yang mempunyai parameter warna, Icon dan Text, sehingga dapat mengembalikan kolom dengan widgetnya sesuai dengan warna tertentu.

![Screenshot layout_flutter](images/Pratikum2/01.png)

Langkah 2: Buat widget buttonSection
<br>Buat Fungsi untuk menambahkan ikon langsung ke kolom. Teks berada di dalam Container dengan margin hanya di bagian atas, yang memisahkan teks dari ikon.
<br>Bangun baris yang berisi kolom-kolom ini dengan memanggil fungsi dan set warna, Icon, dan teks khusus melalui parameter ke kolom tersebut. Sejajarkan kolom di sepanjang sumbu utama menggunakan MainAxisAlignment.spaceEvenly untuk mengatur ruang kosong secara merata sebelum, di antara, dan setelah setiap kolom. Tambahkan kode berikut tepat di bawah deklarasi titleSection di dalam metode build():

![Screenshot layout_flutter](images/Pratikum2/02.png)

Langkah 3: Tambah button section ke body
<br>Tambahkan variabel buttonSection ke dalam body seperti berikut:

![Screenshot layout_flutter](images/Pratikum2/03.png)
<br>Output kode :

![Screenshot layout_flutter](images/Pratikum2/04.png)

**Praktikum 3: Implementasi text section**
<br>Langkah 1: Buat widget textSection
<br>Tentukan bagian teks sebagai variabel. Masukkan teks ke dalam Container dan tambahkan padding di sepanjang setiap tepinya. Tambahkan kode berikut tepat di bawah deklarasi buttonSection:

![Screenshot layout_flutter](images/Pratikum3/01.png)

Dengan memberi nilai softWrap = true, baris teks akan memenuhi lebar kolom sebelum membungkusnya pada batas kata.

Langkah 2: Tambahkan variabel text section ke body
<br>Tambahkan widget variabel textSection ke dalam body seperti berikut:

![Screenshot layout_flutter](images/Pratikum3/02.png)
<br>Output kode :

![Screenshot layout_flutter](images/Pratikum3/03.png)

**Praktikum 4: Implementasi image section**
<br>Langkah 1: Siapkan aset gambar
<br>Anda dapat mencari gambar di internet yang ingin ditampilkan. Buatlah folder images di root project layout_flutter. Masukkan file gambar tersebut ke folder images, lalu set nama file tersebut ke file pubspec.yaml seperti berikut:

![Screenshot layout_flutter](images/Pratikum4/01.png)

Contoh nama file gambar di atas adalah lake.jpg

Langkah 2: Tambahkan gambar ke body
<br>Tambahkan aset gambar ke dalam body seperti berikut:

![Screenshot layout_flutter](images/Pratikum4/02.png)

BoxFit.cover memberi tahu kerangka kerja bahwa gambar harus sekecil mungkin tetapi menutupi seluruh kotak rendernya.

Langkah 3: Terakhir, ubah menjadi ListView
<br>Pada langkah terakhir ini, atur semua elemen dalam ListView, bukan Column, karena ListView mendukung scroll yang dinamis saat aplikasi dijalankan pada perangkat yang resolusinya lebih kecil.

![Screenshot layout_flutter](images/Pratikum4/03.png)
<br>Output kode :

![Screenshot layout_flutter](images/Pratikum4/04.png)












