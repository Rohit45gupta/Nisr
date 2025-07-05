import 'package:flutter/material.dart';
import 'api_call.dart';
import 'metting_screen.dart';
// import 'meeting_screen.dart';  // Ensure the file name is correct and consistent

class JoinScreen extends StatelessWidget {
  final _meetingIdController = TextEditingController();

  JoinScreen({super.key});

  // This method creates the meeting and navigates to the meeting screen.
  void onCreateButtonPressed(BuildContext context) async {
    try {
      String meetingId = await createMeeting();
      if (!context.mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => MeetingScreen(
            meetingId: meetingId,
            token: token, // Ensure `token` is properly defined and accessible here
          ),
        ),
      );
    } catch (e) {
      // Handle any error that might occur during the meeting creation process
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Error creating meeting: $e'),
      ));
    }
  }

  // This method joins the meeting and navigates to the meeting screen if the ID is valid.
  void onJoinButtonPressed(BuildContext context) {
    String meetingId = _meetingIdController.text.trim();
    var re = RegExp(r"\w{4}-\w{4}-\w{4}");  // Fixed the regular expression pattern

    // Check if the meeting ID is valid
    if (meetingId.isNotEmpty && re.hasMatch(meetingId)) {
      _meetingIdController.clear();
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => MeetingScreen(
            meetingId: meetingId,
            token: token, // Ensure `token` is properly defined and accessible here
          ),
        ),
      );
    } else {
      // If meeting ID is invalid, show a snackbar with a helpful message
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Please enter a valid meeting ID in the format XXXX-XXXX-XXXX"),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VideoSDK QuickStart'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => onCreateButtonPressed(context),
              child: const Text('Create Meeting'),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 8.0, 0, 8.0),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Meeting ID',
                  border: OutlineInputBorder(),
                ),
                controller: _meetingIdController,
              ),
            ),
            ElevatedButton(
              onPressed: () => onJoinButtonPressed(context),
              child: const Text('Join Meeting'),
            ),
          ],
        ),
      ),
    );
  }
}
