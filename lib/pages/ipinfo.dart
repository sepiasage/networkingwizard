import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class IPInfo extends StatefulWidget {
  const IPInfo({super.key});

  @override
  State<IPInfo> createState() => _IPInfoState();
}

class _IPInfoState extends State<IPInfo> {
  final TextEditingController ipController = TextEditingController();

  bool isLoading = false;
  String errorMsg = '';
  String isp = '';
  String asn = '';
  String location = '';
  String timezone = '';

  bool isValidIp(String ip) {
    List<String> parts = ip.split('.');
    if (parts.length != 4) return false;
    for (String part in parts) {
      int? num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) return false;
    }
    return true;
  }

  Future<void> fetchIpInfo() async {
    String ip = ipController.text.trim();

    if (!isValidIp(ip)) {
      setState(() {
        errorMsg = 'Enter a valid IPv4 address (4 octets, 0-255).';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMsg = '';
      isp = '';
    });

    try {
      final url = Uri.parse('https://ipwho.is');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['success'] == false) {
          setState(() {
            errorMsg = data['message'] ?? 'Could not look up this IP address.';
          });
        } else {
          setState(() {
            isp = data['connection']['isp'] ?? 'N/A';
            asn = 'AS${data['connection']['asn'] ?? 'N/A'}';
            location = '${data['city']}, ${data['region']}, ${data['country']}';
            timezone = data['timezone']['id'] ?? 'N/A';
          });
        }
      } else {
        setState(() {
          errorMsg = 'Server error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        errorMsg = 'Failed to fetch data. Check your internet connection.';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
          'Enter a public IPv4 address (such as 8.8.8.8) to look up its ISP, ASN, location, and timezone using the ipwho.is API.',
          style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: ipController,
            decoration: const InputDecoration(
              labelText: 'Public IPv4 Address (e.g. 8.8.8.8)',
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
            onPressed: isLoading ? null : fetchIpInfo,
            style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 30, 60, 114),
            foregroundColor: Colors.white,
          ),
            child: const Text('Get IP Info'),
          ),
          const SizedBox(height: 16),
          if (isLoading) const Center(child: CircularProgressIndicator()),
          if (errorMsg.isNotEmpty)
            Text(errorMsg, style: const TextStyle(color: Colors.red)),
          if (isp.isNotEmpty && errorMsg.isEmpty) ...[
            Text('ISP: $isp', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('ASN: $asn', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Location: $location', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Timezone: $timezone', style: const TextStyle(fontSize: 16)),
          ],
        ],
      ),
    );
  }
}
