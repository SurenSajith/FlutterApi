import 'package:flutter/material.dart';
import 'package:flutter_application_1/api/api_services.dart';
import 'package:flutter_application_1/models/product_model.dart';

class SingleProduct extends StatelessWidget {
  final int productId;
  SingleProduct({super.key, required this.productId});

  final ApiServices apiService = ApiServices();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Details")),
      body: SingleChildScrollView(
        child: FutureBuilder<Product>(
          future: ApiServices.fetchSingleProduct(productId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("error : ${snapshot.error}"));
            } else if (!snapshot.hasData) {
              return Center(child: Text("Product not dound"));
            } else {
              Product product = snapshot.data!;
              return Padding(padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    product.image,
                    width: 400,
                    height: 400,
                    fit: BoxFit.cover,),
                    SizedBox(height: 16,),
                    Text(product.title, style: TextStyle(fontSize: 24),),
                    SizedBox(height: 8,),
                    Text("\$${product.price}",
                    style: TextStyle(fontSize: 20),),
                    SizedBox(height: 8,),
                    Text(product.description),
                    SizedBox(height: 16,)

              ],) ,);
            }
          },
        ),
      ),
    );
  }
}
