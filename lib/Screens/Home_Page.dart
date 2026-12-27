import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reviosion_1/Providers/Weather_Provider.dart';
import 'package:reviosion_1/Screens/Details_Page.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Weather App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, value, child) {
          final obj = value.weatherModel?.country;
          if (obj == null) {
            value.getcountryprovider();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: value.weatherModel!.country.length,
              itemBuilder: (context, index) {
                final country = value.weatherModel!.country[index];
                return Card(
                  elevation: 8,
                  child: ListTile(
                    leading: SizedBox(
                      height: 40,
                      width: 50,
                      child: Image.network(country["countryImageUrl"]),
                    ),
                    title: Text(country["name"]),
                    subtitle: Text("${country["tempreature"]}°C"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsPage(country: country),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
