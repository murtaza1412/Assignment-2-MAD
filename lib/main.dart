import 'package:flutter/material.dart';

void main() {
  runApp(TravelGuideApp());
}

class TravelGuideApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Guide',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  // Country data: image + welcome text
  final Map<String, Map<String, String>> countryData = {
    'paris': {
      'image': 'assets/images/eiffel.jpg',
      'message': 'Bienvenue à Paris! City of lights and love ❤️',
    },
    'tokyo': {
      'image': 'assets/images/tokyo.jpg',
      'message': 'Welcome to Tokyo! The land of technology and tradition 🌸',
    },
    'dubai': {
      'image': 'assets/images/burj.jpg',
      'message': 'Welcome to Dubai! The city of luxury and dreams 🏙️',
    },
    'london': {
      'image': 'assets/images/london.jpg',
      'message': 'Welcome to London! Explore history and modern vibes 🇬🇧',
    },
    'bali': {
      'image': 'assets/images/bali.jpg',
      'message': 'Welcome to Bali! Relax and enjoy the beaches 🏖️',
    },
  };

  void _searchDestination() {
    String input = _controller.text.trim().toLowerCase();

    if (countryData.containsKey(input)) {
      final country = countryData[input]!;

      // ✅ show popup dialog with flexible and scrollable content
      showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Image.asset(
                          country['image']!,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high, // sharp image
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      country['message']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Destination not found! Try another.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Guide')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'assets/images/travel.jpg',
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.lightBlue.shade50,
                child: const Text(
                  'Welcome to Travel Guide App!\nFind amazing destinations around the world.',
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 10),
              RichText(
                text: const TextSpan(
                  text: 'Explore ',
                  style: TextStyle(color: Colors.black, fontSize: 22),
                  children: [
                    TextSpan(
                      text: 'the World ',
                      style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: 'with Us!'),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Enter your destination (e.g. Paris, Tokyo)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: _searchDestination,
                child: const Text('Search'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
