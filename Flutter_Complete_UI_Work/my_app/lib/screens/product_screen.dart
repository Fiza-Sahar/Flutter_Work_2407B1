import 'package:flutter/material.dart';
import 'package:my_app/services/api_service.dart';

class ProductScreen extends StatefulWidget {
  final String category;
  ProductScreen(this.category);

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List products = [];

  void getProducts() async {
    products = await ApiService.getProducts(widget.category);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products"), backgroundColor: Colors.blue),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];

          return Card(
            margin: EdgeInsets.all(10),
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.network(product['image'], height: 120),
                  SizedBox(height: 10),

                  Text(
                    product['title'],
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.green),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "\$${product['price']}",
                    style: TextStyle(fontSize: 15, color: Colors.green),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
