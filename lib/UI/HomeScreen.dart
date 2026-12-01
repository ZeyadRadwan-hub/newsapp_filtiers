import 'package:flutter/material.dart';
import 'package:newsapp_filtiers/Providers/NewsAppProvider.dart';
import 'package:newsapp_filtiers/UI/NewsScreen.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    Newsappprovider newsappprovider = Provider.of<Newsappprovider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('News Cloud')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
              await newsappprovider.fetchdata(category: 'Business');

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Newsscreen()),
                );
              },
              child: Text('Business'),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await newsappprovider
                    .fetchdata(category: 'Tech');

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Newsscreen()),
                );
              },
              child: Text('Tech'),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await newsappprovider
                    .fetchdata(category: 'Sports');

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  Newsscreen()),
                );
              },
              child: Text('Sports'),
            ),
          ],
        ),
      ),
    );
  }
}
