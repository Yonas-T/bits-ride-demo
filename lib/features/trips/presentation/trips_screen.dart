import 'package:flutter/material.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
             Container(
                height: 100,
                padding: EdgeInsets.all(8),
                width: MediaQuery.of(context).size.width*0.45,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.blueAccent,
                ),
                child: Text('Container'),
              ),
              Container(
                height: 100,
                padding: EdgeInsets.all(8),
                width: MediaQuery.of(context).size.width*0.45,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.blueAccent,
                ),
                child: Text('Container'),
              ),
              
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBarTheme(
        data: BottomNavigationBarThemeData(),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [Icon(Icons.abc, size: 24), Icon(Icons.abc, size: 24), Icon(Icons.abc, size: 24)],
          ),
        ),
      ),
    );
  }
}
