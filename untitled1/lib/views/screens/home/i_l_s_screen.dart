import 'package:flutter/material.dart';
import 'package:videosdk/videosdk.dart';

import 'i_l_s_speaker_view.dart';
import 'i_l_s_viewer_view.dart';

class ILSScreen extends StatefulWidget {
  const ILSScreen({super.key});

  @override
  State<ILSScreen> createState() => _ILSScreenState();
}

class _ILSScreenState extends State<ILSScreen> {
  late Room _room;
  String? joined;
  Mode? localParticipantMode;

  //Create the room based on the mode selected by user
  void intializeRoom(Mode mode) {
    // create room
    Room room = VideoSDK.createRoom(
      roomId: "2imi-mzpd-5xt6",
      token: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhcGlrZXkiOiIzNTVlNjUzNy1iODUzLTRmZmItOGE0MS01YTk3MmJmNWE4N2UiLCJwZXJtaXNzaW9ucyI6WyJhbGxvd19qb2luIl0sImlhdCI6MTcyOTUwOTI1MSwiZXhwIjoxNzI5NTk1NjUxfQ.aFfJGk9DvDzXxymqTOIu6SONjTCvJRsfDxdxIPo0WOc",
      displayName: "Himanshu's Org",
      micEnabled: true,
      camEnabled: true,
      defaultCameraIndex: 1, // Index of MediaDevices will be used to set default camera
      mode: mode,
    );

    setState(() {
      _room = room;
      localParticipantMode = mode;
      joined = "JOINING";
      setRoomEventListener();
    });

    // Join room
    room.join();
  }

  // listening to meeting events
  void setRoomEventListener() {
    //Event call when room is joined successfully
    _room.on(Events.roomJoined, () {
      if (_room.localParticipant == Mode.CONFERENCE) {  // Fixed here
        _room.localParticipant.pin();
      }
      setState(() {
        joined = "JOINED";
      });
    });
    //Event called when you leave the room
    _room.on(Events.roomLeft, () {
      Navigator.popUntil(context, ModalRoute.withName('/'));
    });
  }

  // on backButton pressed leave the room
  Future<bool> _onWillPop() async {
    _room.leave();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => _onWillPop(),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: joined != null
              ? joined == "JOINED"
          // Show Speaker view if mode is CONFERENCE else show the Viewer View if Mode is VIEWER
              ? localParticipantMode == Mode.CONFERENCE
              ? ILSSpeakerView(room: _room)
              : localParticipantMode == Mode.VIEWER
              ? ILSViewerView(room: _room)
              : null
              : const Center(
            child: Text("Joining...", style: TextStyle(color: Colors.white)),
          )
              : Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  // Create and join room as CONFERENCE
                  intializeRoom(Mode.CONFERENCE);
                },
                child: const Text("Join as host"),
              ),
              ElevatedButton(
                onPressed: () {
                  // Create and join room as VIEWER
                  intializeRoom(Mode.VIEWER);
                },
                child: const Text("Join as Viewer"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
