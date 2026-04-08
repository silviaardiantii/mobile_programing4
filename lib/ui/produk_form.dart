import 'package:flutter/material.dart';
import 'produk_detail.dart';

class ProdukForm extends StatefulWidget {
  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukController = TextEditingController();
  final _namaProdukController = TextEditingController();
  final _hargaProdukController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _textBoxKodeProduk(),
            _textBoxNamaProduk(),
            _textBoxHargaProduk(),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  Widget _textBoxKodeProduk() {
    return TextField(
      decoration: InputDecoration(labelText: 'Kode Produk'),
      controller: _kodeProdukController,
    );
  }

  Widget _textBoxNamaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: 'Nama Produk'),
      controller: _namaProdukController,
    );
  }

  Widget _textBoxHargaProduk() {
    return TextField(
      decoration: InputDecoration(labelText: 'Harga Produk'),
      controller: _hargaProdukController,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      child: Text('Simpan'),
      onPressed: () {
        String kodeProduk = _kodeProdukController.text;
        String namaProduk = _namaProdukController.text;
        int hargaProduk = int.parse(_hargaProdukController.text);

        Navigator.of(context).push(
          new MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              hargaProduk: hargaProduk,
            ),
          ),
        );
      },
    );
  }
}