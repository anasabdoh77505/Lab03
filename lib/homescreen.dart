import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('class_widget'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: const [

                TopSection(),

                SizedBox(height: 20),

                MiddleSection(),

                SizedBox(height: 20),

                BottomStackSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TopSection extends StatelessWidget {
  const TopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Container(
          height: 50,
          width: 50,
          color: Colors.blue,
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                "Search",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        const Icon(Icons.notifications),
      ],
    );
  }
}

class MiddleSection extends StatelessWidget {
  const MiddleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Column(
          children: [

            Container(
              height: 70,
              width: 70,
              color: Colors.red,
            ),

            const SizedBox(height: 10),

            Container(
              height: 70,
              width: 70,
              color: Colors.green,
            ),

            const SizedBox(height: 10),

            Container(
              height: 70,
              width: 70,
              color: Colors.orange,
            ),
          ],
        ),

        const SizedBox(width: 20),

        Expanded(
          child: Column(
            children: [

              Container(
                height: 60,
                color: Colors.blueGrey,
              ),

              const SizedBox(height: 10),

              Container(
                height: 60,
                color: Colors.purple,
              ),

              const SizedBox(height: 10),

              const Text(
                "واجبي",
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class BottomStackSection extends StatelessWidget {
  const BottomStackSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [

        Container(
          height: 150,
          width: double.infinity,
          color: Colors.teal,
        ),

        Container(
          height: 100,
          width: 200,
          color: Colors.white,
        ),

        const Text(
          "",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}