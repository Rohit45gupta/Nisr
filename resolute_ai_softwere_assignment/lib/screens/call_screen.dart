import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CallPage extends StatefulWidget {
   const CallPage({super.key});

  @override
  _CallPageState createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  late RTCPeerConnection peerConnection;
  late MediaStream localStream;
  bool isCalling = false;
  String remoteUserId = '';
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _initializeWebRTC();
  }

  Future<void> _initializeWebRTC() async {
    localStream = await navigator.mediaDevices.getUserMedia({
      'audio': true,
      'video': true,
    });

    peerConnection = await createPeerConnectionCustom();

    firestore.collection('calls').snapshots().listen((snapshot) {
      for (var docChange in snapshot.docChanges) {
        if (docChange.type == DocumentChangeType.added) {
          _handleIncomingCall(docChange.doc.data());
        }
      }
    });
  }

  Future<RTCPeerConnection> createPeerConnectionCustom() async {
    Map<String, dynamic> configuration = {
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ],
    };

    RTCPeerConnection pc = await createPeerConnection(configuration);

    localStream.getTracks().forEach((track) {
      pc.addTrack(track, localStream);
    });

    // Handle ICE candidates
    pc.onIceCandidate = (RTCIceCandidate candidate) {
      if (candidate != null) {
        firestore.collection('candidates').add({
          'candidate': candidate.toMap(),
          'userId': remoteUserId,
        });
      }
    };

    pc.onTrack = (RTCTrackEvent event) {
    };

    return pc;
  }

  void _handleIncomingCall(Map<String, dynamic>? data) {
    if (data != null) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Incoming Call"),
            content: Text("You have an incoming call from ${data['callerId']}"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _acceptCall(data['callerId']);
                },
                child: const Text("Answer"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _declineCall(data['callerId']);
                },
                child: const Text("Decline"),
              ),
            ],
          );
        },
      );
    }
  }

  void _acceptCall(String callerId) async {
    remoteUserId = callerId;
    peerConnection = await createPeerConnectionCustom();

    RTCSessionDescription answer = await peerConnection.createAnswer();
    await peerConnection.setLocalDescription(answer);

    await firestore.collection('calls').doc(callerId).set({
      'answer': {'sdp': answer.sdp, 'type': answer.type},
      'userId': remoteUserId,
    });

    setState(() {
      isCalling = true; // Update call state
    });
  }

  void _declineCall(String callerId) {
    firestore.collection('calls').doc(callerId).delete();
  }

  @override
  void dispose() {
    localStream.dispose();
    peerConnection.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WebRTC Call')),
      body: Column(
        children: [
          Expanded(
            child: RTCVideoView(
              RTCVideoRenderer()..srcObject = localStream,
            ),
          ),
          if (isCalling) const Text("Call in Progress..."),
        ],
      ),
    );
  }
}
