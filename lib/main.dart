import 'package:flutter/material.dart';
import 'pages/ipinfo.dart';
import 'pages/subnetcalc.dart';

void main() {
  runApp(const IPApp());
}

class IPApp extends StatelessWidget {
  const IPApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 50,
            backgroundColor: const Color.fromARGB(255, 30, 37, 77),
            foregroundColor: Colors.white,
            bottom: const TabBar(
              labelColor: Colors.white,           // Active tab text & icon color
              unselectedLabelColor: Colors.white70, // Inactive tab text & icon color
              indicatorColor: Colors.white,   
              tabs: [
                Tab(text: 'Subnet Calc'),
                Tab(text: 'IP Info'),
              ],
            ),
            title: const Text('Networking Wizard'),
          ),
          body: TabBarView(
            children: [
              SubnetCalc(),
              IPInfo(),
            ],
          ),
        ),
      ),
    );
  }
}