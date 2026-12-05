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
            toolbarHeight: 30,
            bottom: const TabBar(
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