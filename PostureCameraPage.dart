import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

class PostureCameraPage extends StatefulWidget {
  @override
  _PostureCameraPageState createState() => _PostureCameraPageState();
}

class _PostureCameraPageState extends State<PostureCameraPage> {
  CameraController? _cameraController;
  late PoseDetector _poseDetector;

  bool _isBusy = false;
  String postureText = "Detecting posture...";

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await _initCamera();

    _poseDetector = PoseDetector(
      options: PoseDetectorOptions(
        mode: PoseDetectionMode.stream,
      ),
    );
  }

  // 📷 Initialize Camera
  Future<void> _initCamera() async {
    final cameras = await availableCameras();

    final camera = cameras.firstWhere(
          (cam) => cam.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _cameraController = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _cameraController!.initialize();

    await _cameraController!.startImageStream(_processImage);

    if (mounted) setState(() {});
  }

  // 🧠 Process Camera Frame
  Future<void> _processImage(CameraImage image) async {
    if (_isBusy) return;
    _isBusy = true;

    try {
      final WriteBuffer allBytes = WriteBuffer();

      for (Plane plane in image.planes) {
        allBytes.putUint8List(plane.bytes);
      }

      final bytes = allBytes.done().buffer.asUint8List();

      final rotation = InputImageRotationValue.fromRawValue(
        _cameraController!.description.sensorOrientation,
      ) ??
          InputImageRotation.rotation0deg;

      final inputImage = InputImage.fromBytes(
        bytes: bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: rotation,
          format: InputImageFormat.nv21,
          bytesPerRow: image.planes.first.bytesPerRow,
        ),
      );

      final poses = await _poseDetector.processImage(inputImage);

      if (poses.isNotEmpty) {
        final pose = poses.first;

        final leftShoulder =
        pose.landmarks[PoseLandmarkType.leftShoulder];
        final rightShoulder =
        pose.landmarks[PoseLandmarkType.rightShoulder];
        final leftHip = pose.landmarks[PoseLandmarkType.leftHip];

        if (leftShoulder != null &&
            rightShoulder != null &&
            leftHip != null) {

          // 🧠 Posture Logic
          double shoulderDiff =
          (leftShoulder.y - rightShoulder.y).abs();

          double backAlignment =
          (leftShoulder.y - leftHip.y).abs();

          if (shoulderDiff < 20 && backAlignment < 100) {
            postureText = "✅ Good posture";
          } else if (shoulderDiff >= 20) {
            postureText = "⚠️ Keep shoulders straight";
          } else {
            postureText = "⚠️ Straighten your back";
          }
        }
      } else {
        postureText = "❌ No person detected";
      }

      if (mounted) setState(() {});
    } catch (e) {
      postureText = "❌ Error detecting posture";
    }

    _isBusy = false;
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _poseDetector.close();
    super.dispose();
  }

  // 🎨 UI
  @override
  Widget build(BuildContext context) {
    if (_cameraController == null ||
        !_cameraController!.value.isInitialized) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("AI Posture Correction"),
        backgroundColor: Colors.black,
      ),
      body: Stack(
        children: [

          // 📷 Camera Preview
          CameraPreview(_cameraController!),

          // 🧠 Status Box
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                postureText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: postureText.contains("Good")
                      ? Colors.green
                      : Colors.red,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}