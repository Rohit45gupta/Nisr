import 'package:flutter/material.dart';
import 'package:untitled1/views/screens/home/participant_tile.dart';
import 'package:videosdk/videosdk.dart';

class ILSSpeakerView extends StatefulWidget {
  final Room room;
  const ILSSpeakerView({super.key, required this.room});
  @override
  State<ILSSpeakerView> createState() => _ILSSpeakerViewState();
}
class _ILSSpeakerViewState extends State<ILSSpeakerView> {
  String hlsState = "HLS_STOPPED";
  Map<String, Participant> participants = {};
  @override
  void initState() {
    super.initState();
    //Setup room listener to listen to the room events
    setRoomEventListener();
    //initialize the confernce participants list
    participants.putIfAbsent(
        widget.room.localParticipant.id, () => widget.room.localParticipant);
    widget.room.participants.values.forEach((participant) {
      if (participant.mode == Mode.CONFERENCE) {
        participants.putIfAbsent(participant.id, () => participant);
      }
    });
    //initialize the current hlsState of the room
    hlsState = widget.room.hlsState;
  }
  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          //Show the roomId and button to leave
          Row(
            children: [
              Expanded(
                  child: Text(
                    widget.room.id,
                    style: const TextStyle(color: Colors.white),
                  )),
              ElevatedButton(
                onPressed: () => {widget.room.leave()},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                child: const Text("Leave"),
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          //Displaying the current state of the livestream
          Text(
            "Current HLS State: ${
                hlsState == "HLS_STARTED" || hlsState == "HLS_PLAYABLE"
                    ? "Livestream is Started"
                    : hlsState == "HLS_STARTING"
                    ? "Livestream is starting"
                    : hlsState == "HLS_STOPPING"
                    ? "Livestream is stopping"
                    : "Livestream is stopped"
            }",
            style: const TextStyle(color: Colors.white),
          ),
          //render all conference participant in the room
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
              ),
              itemBuilder: (context, index) {
                return ParticipantTile(
                    participant: participants.values.elementAt(index));
              },
              itemCount: participants.length,
            ),
          ),
          //Button to start or stop the livestreaming
          ElevatedButton(
            onPressed: () {
              if (hlsState == "HLS_STOPPED") {
                widget.room.startHls(config: {
                  "layout": {
                    "type": "SPOTLIGHT",
                    "priority": "PIN",
                    "GRID": 20,
                  },
                  "mode": "video-and-audio",
                  "theme": "DARK",
                  "quality": "high",
                  "orientation": "portrait",
                });
              } else if (hlsState == "HLS_STARTED" ||
                  hlsState == "HLS_PLAYABLE") {
                widget.room.stopHls();
              }
            },
            child: Text(hlsState == "HLS_STOPPED"
                ? 'Start HLS'
                : hlsState == "HLS_STARTING"
                ? "Starting HLS"
                : hlsState == "HLS_STARTED" || hlsState == "HLS_PLAYABLE"
                ? "Stop HLS"
                : hlsState == "HLS_STOPPING"
                ? "Stopping HLS"
                : "Start HLS"),
          ),
        ],
      ),
    );
  }
// listening to meeting events
  void setRoomEventListener() {
    //Event called when the new participant joins the room
    widget.room.on(
      Events.participantJoined,
          (Participant participant) {
        if (participant.mode == Mode.CONFERENCE) {
          setState(
                () => participants.putIfAbsent(participant.id, () => participant),
          );
        }
      },
    );
    //Event called when the participant leaves the room
    widget.room.on(Events.participantLeft, (String participantId) {
      if (participants.containsKey(participantId)) {
        setState(
              () => participants.remove(participantId),
        );
      }
    });
    //Event called when the HLS state changes for the room
    widget.room.on(
      Events.hlsStateChanged,
          (Map<String, dynamic> data) {
        setState(
              () => hlsState = data['status'],
        );
      },
    );
  }
}