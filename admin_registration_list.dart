import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AdminRegistrationList extends StatelessWidget {
  const AdminRegistrationList({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final horizontalPadding = width > 800 ? 100.0 : 8.0;

      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            "EVENT REGISTRATIONS",
            style: TextStyle(
              fontSize: 18,
              color: Color.fromARGB(255, 2, 2, 2),
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 8),
          child: FutureBuilder(
            future: ApiService.getRegistrations(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final data = snapshot.data as List;
              if (data.isEmpty) {
                return const Center(child: Text("No registrations found"));
              }

              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["name"] ?? "Unknown",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Event: ${item["title"] ?? 'N/A'}",
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Email: ${item["email"] ?? 'N/A'}",
                            style: const TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      );
    });
  }
}