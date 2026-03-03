import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final title = TextEditingController();
  final description = TextEditingController();
  final event_date = TextEditingController();
  final location = TextEditingController();
  final time = TextEditingController();
  final price = TextEditingController();
  final image_url = TextEditingController();

  bool loading = false;

  void addEvent() async {
    setState(() => loading = true);

    final success = await ApiService.addEvent(
      title.text,
      description.text,
      event_date.text,
      location.text,
      time.text,
      price.text,
      image_url.text,
    );

    setState(() => loading = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Event added successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to add event")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final isWeb = width > 800;
      final horizontalPadding = isWeb ? 100.0 : 15.0;

      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          iconTheme: const IconThemeData(color: Colors.white),
          centerTitle: true,
          title: const Text(
            "ADD EVENTS",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
        body: Stack(
          children: [
            Image.network(
              "https://static.vecteezy.com/system/resources/thumbnails/006/868/934/small/abstract-purple-fluid-wave-background-free-vector.jpg",
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.cover,
            ), 
            Container(color: Colors.black.withOpacity(0.4)),
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  constraints: BoxConstraints(
                    maxWidth: 700, 
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        TextField(
                          controller: title,
                          decoration: const InputDecoration(labelText: "Title"),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: description,
                          decoration: const InputDecoration(labelText: "Description"),
                          maxLines: 3,
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: event_date,
                          decoration: const InputDecoration(labelText: "Event Date (YYYY-MM-DD)"),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: location,
                          decoration: const InputDecoration(labelText: "Location"),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: time,
                          decoration: const InputDecoration(labelText: "Time"),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: price,
                          decoration: const InputDecoration(labelText: "Price"),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: image_url,
                          decoration: const InputDecoration(labelText: "Image URL"),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: loading ? null : addEvent,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                            child: loading
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text(
                                    "ADD EVENT",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}