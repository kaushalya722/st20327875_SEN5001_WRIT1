import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AdminFeedbackList extends StatelessWidget {
  const AdminFeedbackList({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final isWeb = width > 800;
      final horizontalPadding = isWeb ? 100.0 : 8.0;

      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            "EVENT FEEDBACK",
            style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 8, 8, 8)),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 8),
          child: FutureBuilder(
            future: ApiService.getFeedbackList(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final data = snapshot.data as List;
              if (data.isEmpty) {
                return const Center(child: Text("No feedback available"));
              }

              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["title"] ?? "N/A",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "By: ${item["username"] ?? "Unknown"}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Comment: ${item["comment"] ?? 'N/A'}",
                            style: const TextStyle(fontSize: 14),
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