import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class tugasRestAPI extends StatefulWidget {
  const tugasRestAPI({super.key});

  @override
  State<tugasRestAPI> createState() => _tugasRestAPIState();
}

class _tugasRestAPIState extends State<tugasRestAPI> {

  Future<List <dynamic>> ambilData() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load products');
    } 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //AppBar
      appBar: AppBar(
        title: Text("Product Grid",
        style: TextStyle(color: Colors.white,
        fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),

      body: FutureBuilder<List<dynamic>>(
        future: ambilData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasData) {
            final data = snapshot.data!;
            return GridView.builder(
              padding: EdgeInsets.all(10),
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.8
                ), 
              itemBuilder: (context, index) {
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      //Gambar Product
                      Expanded( 
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Image.network(data[index]['image'],
                          fit: BoxFit.contain,
                          ),
                        ),
                      ),


                      //Nama Product
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        child: Text(
                          data[index]['title'],
                          maxLines: 1,
                          style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),    
                    ),

                      //Harga Product
                      Padding(
                        padding: EdgeInsets.only(bottom: 8.0),
                        child: Text("\$${data[index]['price']}",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),    
                    ),
                  ],
                ),
              );
            },
          );
        } else if (snapshot.hasError) {
          return Center(child: Text('${snapshot.error}'));
        }

        return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}