import 'package:flutter/material.dart';


class SubnetCalc extends StatefulWidget {
  const SubnetCalc({super.key});

  @override
  State<SubnetCalc> createState() => _SubnetCalcState();
}

class _SubnetCalcState extends State<SubnetCalc> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Subnet Calculator'),
    );
  }
}

