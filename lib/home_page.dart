import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:product_api_exp_434/product_model.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: FutureBuilder<List<ProductModel>>(future: getAllProducts(), builder: (_, snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(child: CircularProgressIndicator());
        }

        if(snapshot.hasError){
          return Center(
            child: Text('Error: ${snapshot.error.toString()}'),
          );
        }

        if(snapshot.hasData){
          return snapshot.data!=null && snapshot.data!.isNotEmpty ? ListView.builder(
            itemCount: snapshot.data!.length,
              itemBuilder: (_, index){
            return Column(
              children: [
                ListTile(
                  title: Text(snapshot.data![index].title ?? "No Title"),
                  subtitle: Text(snapshot.data![index].description ?? "No Description"),
                ),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: snapshot.data![index].images!.length,
                      itemBuilder: (_, childIndex){
                    return Image.network(snapshot.data![index].images![childIndex]);
                  }),
                ),
                Divider(),
              ],
            );
          }) : Center(
            child: Text('No Products found!!'),
          );
        }

        return Container();
      }),
    );
  }

  Future<List<ProductModel>> getAllProducts() async {
    String url = "https://dummyjson.com/products";

    var response = await http.get(Uri.parse(url));

    if(response.statusCode==200){
      var mData = jsonDecode(response.body);
      List<ProductModel> mProducts = ProductDataModel.fromJson(mData).products;
      return mProducts;
    } else {
      return [];
    }

  }
}
