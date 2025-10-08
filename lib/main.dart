import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ADD THIS SECTION TO THE BUILD METHOD
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            /* soal 1*/
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /* soal 2*/
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Ranu Regulo',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  'Ranupane Satu, Ranupani, Kecamatan Senduro, Kabupaten Lumajang, Jawa Timur',
                  style: TextStyle(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          /* soal 3*/
          Icon(
            Icons.star,
            color: Colors.red[500],
          ),
          const Text('41'),
        ],
      ),
    );

    //Langkah 2: Buat widget buttonSection
    Color color = Theme.of(context).primaryColor;

    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    //Praktikum 3: Implementasi text section
    //Langkah 1: Buat widget textSection
    Widget textSection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Ranu Regulo adalah sebuah danau alami yang terletak di Desa Ranu Pani, '
        'Kecamatan Senduro, Kabupaten Lumajang, Jawa Timur. Danau ini berada di '
        'kawasan Taman Nasional Bromo Tengger Semeru (TNBTS) dan berjarak sekitar '
        '40 kilometer dari Kota Lumajang. Dengan airnya yang jernih, udara yang '
        'sejuk, serta pemandangan hutan hijau di sekelilingnya, Ranu Regulo menjadi '
        'tempat favorit untuk berkemah, bersantai, dan menikmati keindahan alam '
        'pegunungan. Suasananya yang tenang menjadikannya lokasi ideal untuk '
        'melepaskan penat dan menikmati kesejukan khas kaki Gunung Semeru.\n\n'
        'Aprilia Putri Anggraeni - 2341760043',
        softWrap: true,
      ),
    );

    return MaterialApp(
      title: 'Flutter layout: Aprilia Putri Anggraeni - 2341760043',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter layout demo'),
        ),
        body: ListView(  //Praktikum 4: Implementasi image section//Langkah 3: Terakhir, ubah menjadi ListView
        //Praktikum 4: Implementasi image section //Langkah 2: Tambahkan gambar ke body
          children: [
            Image.asset(
              'images/ranuregulo.jpg',
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),
            titleSection,
            buttonSection, //Langkah 3: Tambah button section ke body
             textSection, //Pratikum 3//Langkah 2: Tambahkan variabel text section ke body
          ],
        ),
      ),
    );
  }
  
  // Praktikum 2: Implementasi button row
  // Langkah 1: Buat method Column _buildButtonColumn
    Column _buildButtonColumn(Color color, IconData icon, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          Container(
            margin: const EdgeInsets.only(top: 8),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: color,
              ),
            ),
          ),
        ],
      );
    }
  }

