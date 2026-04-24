import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        body: const Center(
          child: DigitalNameCard(),
        ),
      ),
    );
  }
}

class DigitalNameCard extends StatelessWidget {
  const DigitalNameCard({super.key});

  @override
  Widget build(BuildContext context) {
    return FlipCard(
      direction: FlipDirection.HORIZONTAL,
      front: _buildFrontCard(),
      back: _buildBackCard(),
    );
  }

  // Bahagian depan kad
  Widget _buildFrontCard() {
    return Container(
      width: 320,
      height: 450,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF800020), // Burgundy
            Color(0xFFFF5C5C), // Merah muda
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 8,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Gambar Profile
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('images/pp.jpeg'),
          ),

          SizedBox(height: 20),

          // --- NAMA + IKON VERIFIED ---
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Siti Afeefah',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.verified, color: Colors.blue, size: 24),
            ],
          ),

          SizedBox(height: 10),

          // --- LOGO LINKEDIN + LINK TEKS ---
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(
                FontAwesomeIcons.linkedin,
                color: Colors.blue,
                size: 24,
              ),
              SizedBox(width: 8),
              GestureDetector(
                onTap: () async {
                  final url = Uri.parse("https://www.linkedin.com/in/afeefah-inarah-848577405/");
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  }
                },
                child: Text(
                  // Teks yang ditunjuk
                  "linkedin.com/in/afeefah-inarah-848577405",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 10),

          // --- JAWATAN ---
          Text(
            'Web-Designer',
            style: TextStyle(
              fontFamily: 'Serif',
              fontStyle: FontStyle.italic,
              fontSize: 18,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // Bahagian belakang kad
  Widget _buildBackCard() {
    String qrLink = "https://github.com/KimSaram-bae/effiee";

    return Container(
      width: 320,
      height: 450,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 8,
            offset: Offset(2, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal Information',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey,
            ),
          ),
          Divider(thickness: 2, color: Colors.blueGrey),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(Icons.email, color: Colors.blue.shade700),
            title: Text('afeefah.inarah@gmail.com'),
            contentPadding: EdgeInsets.zero,
          ),
          ListTile(
            leading: Icon(Icons.phone, color: Colors.blue.shade700),
            title: Text('+6011-13217006'),
            contentPadding: EdgeInsets.zero,
          ),
          ListTile(
            leading: Icon(Icons.location_on, color: Colors.blue.shade700),
            title: Text('Selangor, Malaysia'),
            contentPadding: EdgeInsets.zero,
          ),
          SizedBox(height: 30),
          Center(
            child: QrImageView(
              data: qrLink,
              version: QrVersions.auto,
              size: 120.0,
              gapless: false,
            ),
          ),
        ],
      ),
    );
  }
}

