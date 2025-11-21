import 'package:flutter/material.dart';
import 'package:pertemuan7/halaman_keranjang.dart';
import 'package:pertemuan7/model/product.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
    create: (context) => Keranjang(),
    child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Shopee Dark", home: HalamanBelanja(), debugShowCheckedModeBanner: false,);
  }
}

class HalamanBelanja extends StatelessWidget {
  const HalamanBelanja({super.key});

  @override
  Widget build(BuildContext context) {
    List<Product>product =[Product("Komputer"),Product("Keyboard"),Product ("Mouse"), Product("CPU"), Product("Motherboard"), Product("RTX")];
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopee Belanja", style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.black,
        actions: [
          Consumer<Keranjang>(builder: (context, value, child) {
            return Badge(
            label: Text(value.n.toString()),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder:(context) =>HalamanKeranjang()),
                 );
              },
              icon: Icon(Icons.shopping_cart_checkout),
            ),
          );
          },
         ),
          
        ],
      ),
      body:ListView.builder(
        itemCount: product.length,
        itemBuilder:(context,index){
          return Card(
            child: ListTile(
              title: Text(product[index].nama),
              trailing: IconButton(onPressed:(){
                Provider.of<Keranjang>(context,listen: false).add(product[index]);
              },
              icon:Icon(Icons.shopping_cart_checkout),
            ),
          ),
        );
        }
        ),
    );
  }
}
