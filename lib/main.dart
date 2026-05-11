import 'package:flutter/material.dart';

void main() {
  runApp(const SmartHealthApp());
}

class SmartHealthApp extends StatelessWidget {
  const SmartHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Health Monitoring',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardPage(),
        '/heart': (context) => const HeartRatePage(),
      },
    );
  }
}

// DASHBOARD PAGE

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String feedbackResult = "No Feedback Yet";

  Future<void> goToHeartPage() async {
    final result = await Navigator.pushNamed(
      context,
      '/heart',
    );

    if (result != null) {
      setState(() {
        feedbackResult = result.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Health Dashboard"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.favorite,
              color: Colors.red,
              size: 90,
            ),
            const SizedBox(height: 20),

            const Text(
              "Welcome to Smart Health Monitoring",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: goToHeartPage,
              child: const Text("Check Heart Rate"),
            ),

            const SizedBox(height: 30),

            Text(
              "Feedback: $feedbackResult",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// HEART RATE PAGE

class HeartRatePage extends StatelessWidget {
  const HeartRatePage({super.key});

  final int heartRate = 78;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Heart Rate"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.monitor_heart,
              color: Colors.red,
              size: 100,
            ),
            const SizedBox(height: 20),

            Text(
              "Heart Rate: $heartRate BPM",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailsPage(
                      heartRate: heartRate,
                    ),
                  ),
                );

                Navigator.pop(context, result);
              },
              child: const Text("View Details"),
            ),
          ],
        ),
      ),
    );
  }
}

// DETAILS PAGE

class DetailsPage extends StatelessWidget {
  final int heartRate;

  const DetailsPage({
    super.key,
    required this.heartRate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Heart Details"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Received Heart Rate:",
              style: TextStyle(
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "$heartRate BPM",
              style: const TextStyle(
                fontSize: 30,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () async {
                final feedback = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FeedbackPage(),
                  ),
                );

                Navigator.pop(context, feedback);
              },
              child: const Text("Give Feedback"),
            ),
          ],
        ),
      ),
    );
  }
}

// FEEDBACK PAGE

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Feedback"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "How is your health?",
              style: TextStyle(
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, "Good");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text("Good"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, "Bad");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text("Bad"),
            ),
          ],
        ),
      ),
    );
  }
}