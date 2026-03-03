import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FeedbackScreen extends StatefulWidget {
  final int eventId;

  const FeedbackScreen({super.key, required this.eventId});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final commentController = TextEditingController();
  final usernameController = TextEditingController();
  bool isLoading = false;

  void submitFeedback() async {
    setState(() => isLoading = true);

    await ApiService.submitFeedback(
      widget.eventId,
      usernameController.text,
      commentController.text,
    );

    setState(() => isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Feedback Submitted")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWeb = constraints.maxWidth > 800;
        final double contentWidth = isWeb ? 500 : double.infinity;

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            iconTheme: const IconThemeData(color: Colors.white),
            centerTitle: true,
            title: const Text(
              "EVENT FEEDBACK",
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
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Container(
                      width: contentWidth,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 25),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(
                            controller: usernameController,
                            maxLines: 5,
                            decoration: const InputDecoration(
                              labelText: "Your Name",
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 25),
                          TextField(
                            controller: commentController,
                            maxLines: 5,
                            decoration: const InputDecoration(
                              labelText: "Your Feedback",
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 25),

                          
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: isLoading ? null : submitFeedback,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: isLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : const Text(
                                      "Submit",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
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
      },
    );
  }
}