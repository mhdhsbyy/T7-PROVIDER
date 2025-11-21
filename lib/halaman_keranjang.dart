import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:pertemuan7/model/product.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang Shopee", style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          if (value.item.isEmpty) {
            return Text("data kosong");
          }
          return ListView.builder(
            itemCount: value.item.length,
            itemBuilder: (context, index) {
              var data = value.item[index];
              return Card(
                child: ListTile(
                  title: Text(data.nama),
                  trailing: IconButton(
                    onPressed: () {
                      Provider.of<Keranjang>(
                        context,
                        listen: false,
                      ).delete(data);
                    },
                    icon: Icon(Icons.delete),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
