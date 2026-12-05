import 'package:flutter/material.dart';


class IPInfo extends StatefulWidget {
  const IPInfo({super.key});

  @override
  State<IPInfo> createState() => _IPInfoState();
}

class _IPInfoState extends State<IPInfo> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('IP Info Grabber'),
    );
  }
}