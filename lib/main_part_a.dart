import 'package:flutter/material.dart';
import 'package:ride_app/features/trips/data/dummy_trips.dart';
import 'package:ride_app/features/trips/presentation/trips_screen.dart';

void main() {
  runApp(const MainApp());
}

class StfulWidTest extends StatefulWidget {
  const StfulWidTest({super.key});

  @override
  State<StfulWidTest> createState() => _StfulWidTestState();
}

class _StfulWidTestState extends State<StfulWidTest> {
  String? _message;

  Future<String?> _fetchMessage() async {
    await Future.delayed(const Duration(seconds: 5));
    setState(() {
      _message = 'The proper value';
    });
    return null;
  }

  @override
  void initState() {
    // _message = 'The proper value';
    _fetchMessage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: 
      
      Column(
        children: [
          Text('DUMMY DATA'),
          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: dummyTrips.length,
              itemBuilder: (context, index) {
                final trip = dummyTrips[index];
                return Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 8
                  ),
                  child: Text(trip.name));
              }),
          )
        ],
      ),
      );
  }
}

class AnotherWid extends StatelessWidget {
  final String passedValue;
  const AnotherWid({required this.passedValue, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(passedValue)));
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TripsScreen());
  }
}
