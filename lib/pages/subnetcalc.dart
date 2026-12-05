import 'dart:math';
import 'package:flutter/material.dart';

class SubnetCalc extends StatefulWidget {
  const SubnetCalc({super.key});

  @override
  State<SubnetCalc> createState() => _SubnetCalcState();
}

class _SubnetCalcState extends State<SubnetCalc> {
  final TextEditingController ipController = TextEditingController();
  final TextEditingController cidrController = TextEditingController(text: '24');

  // vars for output
  String errorMsg = '';
  String networkId = '';
  String subnetMask = '';
  String broadcastAddr = '';
  String usableHosts = '';

  void calculateSubnet() {
    String ip = ipController.text.trim();
    int? cidr = int.tryParse(cidrController.text.trim());

    // check CIDR range
    if (cidr == null || cidr < 1 || cidr > 32) {
      setState(() {
        errorMsg = 'CIDR must be a number between 1 and 32.';
      });
      return;
    }

    // check IPv4 format and 0-255 bounds
    List<String> parts = ip.split('.');
    if (parts.length != 4) {
      setState(() {
        errorMsg = 'Enter a valid IPv4 address (4 octets).';
      });
      return;
    }

    List<int> octets = [];
    for (String part in parts) {
      int? num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) {
        setState(() {
          errorMsg = 'Each octet must be between 0 and 255.';
        });
        return;
      }
      octets.add(num);
    }

    // build subnet mask octets
    List<int> maskOctets = [];
    int remainingBits = cidr;
    for (int i = 0; i < 4; i++) {
      if (remainingBits >= 8) {
        maskOctets.add(255);
        remainingBits -= 8;
      } else if (remainingBits > 0) {
        int val = 256 - pow(2, 8 - remainingBits).toInt();
        maskOctets.add(val);
        remainingBits = 0;
      } else {
        maskOctets.add(0);
      }
    }

    // calculate network and broadcast octets
    List<int> netOctets = [];
    List<int> bcastOctets = [];
    for (int i = 0; i < 4; i++) {
      int net = octets[i] & maskOctets[i];
      int wildcard = 255 - maskOctets[i];
      netOctets.add(net);
      bcastOctets.add(net + wildcard);
    }

    int hosts = cidr >= 31 ? 0 : pow(2, 32 - cidr).toInt() - 2;

    setState(() {
      errorMsg = '';
      networkId = '${netOctets.join('.')}/$cidr';
      subnetMask = maskOctets.join('.');
      broadcastAddr = bcastOctets.join('.');
      usableHosts = hosts.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
          'Enter an IPv4 address and CIDR prefix (1–32) to calculate its network ID, subnet mask, broadcast address, and usable host count.',
          style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
      const SizedBox(height: 14),
          TextField(
            controller: ipController,
            decoration: const InputDecoration(
              labelText: 'IPv4 Address (e.g. 192.168.1.10)',
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
              color: Color.fromARGB(255, 30, 60, 114), // Your custom ARGB color
              width: 2.0,
              ),
            ),
              floatingLabelStyle: TextStyle(
              color: Color.fromARGB(255, 30, 60, 114), // Prevents the label text from turning purple
            ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: cidrController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'CIDR Prefix (1 - 32)',
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
               color: Color.fromARGB(255, 30, 60, 114), // Your custom ARGB color
              width: 2.0,
              ),
            ),
              floatingLabelStyle: TextStyle(
              color: Color.fromARGB(255, 30, 60, 114), // Prevents the label text from turning purple
            ),
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: calculateSubnet,
            child: const Text('Calculate'),
          ),
          const SizedBox(height: 16),
          if (errorMsg.isNotEmpty)
            Text(errorMsg, style: const TextStyle(color: Colors.red)),
          if (networkId.isNotEmpty && errorMsg.isEmpty) ...[
            Text('Network ID: $networkId', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Subnet Mask: $subnetMask', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Broadcast: $broadcastAddr', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Usable Hosts: $usableHosts', style: const TextStyle(fontSize: 16)),
          ],
        ],
      ),
    );
  }
}


