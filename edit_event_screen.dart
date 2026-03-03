import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EditEventScreen extends StatefulWidget {
  final Map event;
  const EditEventScreen({super.key, required this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController title;
  late TextEditingController description;
  late TextEditingController date;
  late TextEditingController location;
  late TextEditingController time;
  late TextEditingController price;
  late TextEditingController image;

  bool loading = false;

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.event["title"]);
    description = TextEditingController(text: widget.event["description"]);
    date = TextEditingController(text: widget.event["event_date"]);
    location = TextEditingController(text: widget.event["location"]);
    time = TextEditingController(text: widget.event["time"]);
    price = TextEditingController(text: widget.event["price"]);
    image = TextEditingController(text: widget.event["image_url"]);
  }

  void update() async {
    setState(() => loading = true);

    final success = await ApiService.updateEvent({
      "id": widget.event["id"],
      "title": title.text,
      "description": description.text,
      "event_date": date.text,
      "location": location.text,
      "time": time.text,
      "price": price.text,
      "image_url": image.text,
    });

    setState(() => loading = false);

    if (success) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final horizontalPadding = width > 800 ? 150.0 : 15.0;
    final containerWidth = width > 600 ? 600.0 : double.infinity;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          "EDIT EVENT",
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
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 40),
              child: Container(
                width: containerWidth,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: title,
                      decoration: const InputDecoration(labelText: "Title"),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: description,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: "Description"),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: date,
                      decoration: const InputDecoration(labelText: "Date (YYYY-MM-DD)"),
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
                      controller: image,
                      decoration: const InputDecoration(labelText: "Image URL"),
                    ),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: loading ? null : update,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: loading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                                "UPDATE EVENT",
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
        ],
      ),
    );
  }
}