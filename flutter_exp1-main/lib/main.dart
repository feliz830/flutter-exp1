import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zoo Animal Info',
      home: Scaffold(
        backgroundColor: Colors.black, // Full black background
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text(
            'Zoo Animal Informations',
            style: TextStyle(color: Colors.lightBlueAccent),
          ),
          actions: const [
            Icon(Icons.call, color: Colors.white), // right corner
          ],
          leading: const Icon(Icons.person, color: Colors.white), // left corner
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "WELCOME TO THE VIRTUAL ZOO!!",
                  style: TextStyle(color: Colors.lightBlue, fontSize: 20),
                ),
                const SizedBox(height: 20),

                // Extra Row of two icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.pets, color: Colors.white, size: 30),
                    Icon(Icons.star, color: Colors.blueAccent, size: 30),
                  ],
                ),

                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlueAccent,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Login"),
                ),
                const SizedBox(height: 20),
                TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search here...",
                    hintStyle: const TextStyle(color: Colors.lightBlueAccent),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blueAccent),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.lightBlue, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/7/73/Lion_waiting_in_Namibia.jpg",
                  height: 200,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Lion: The king of the jungle, lions are one of the most iconic "
                  "and majestic animals in the world. They live in groups called prides "
                  "and are found mainly in Africa and a small population in India. "
                  "Lions are carnivorous animals, known for their power, courage, and "
                  "unique social structure. A male lion can be recognized by its majestic mane. "
                  "They play an important role in maintaining the balance of the ecosystem "
                  "by controlling herbivore populations. Unfortunately, lions face threats "
                  "from habitat loss and poaching, making their conservation essential.",
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 16, 
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 20),
                Container(
                  height: 100,
                  width: double.infinity,
                  color: Colors.lightBlueAccent,
                  child: const Center(
                    child: Text(
                      "Zoo Special Exhibit Area",
                      style: TextStyle(color: Colors.black, fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
