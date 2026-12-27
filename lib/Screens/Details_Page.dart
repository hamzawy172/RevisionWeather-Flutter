import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  DetailsPage({super.key, required this.country});
  Map<String, dynamic> country;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          country["name"],
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          child: Card(
            elevation: 20,
            child: Column(
              children: [
                SizedBox(height: 30),
                CircleAvatar(
                  backgroundImage: NetworkImage(country["weatherImageUrl"]),
                  radius: 100,
                ),
                SizedBox(height: 20),
                Text(
                  country["name"],
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                Text("Weather :${country["weatherCondition"]}"),
                SizedBox(height: 10),
                Text("Temprature : ${country["tempreature"]}°C"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
