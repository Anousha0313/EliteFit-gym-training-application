// import 'package:flutter/material.dart';
// import 'PostureCameraPage.dart';
//
// class AIWorkoutPage extends StatelessWidget {
//
//   static const Color primaryPurple = Color(0xFF7C3AED);
//   static const Color accentWhite   = Color(0xFFF8F5FF);
//   static const Color bgDeep        = Color(0xFF08060F);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgDeep,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: Text("AI Workout"),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             padding: EdgeInsets.symmetric(horizontal: 40, vertical: 18),
//             backgroundColor: primaryPurple,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//           ),
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) => PostureCameraPage(),
//               ),
//             );
//           },
//           child: Text(
//             "Start Workout",
//             style: TextStyle(
//               color: accentWhite,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'Plangate.dart';
import 'PostureCameraPage.dart';

class AIWorkoutPage extends StatelessWidget {
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color accentWhite   = Color(0xFFF8F5FF);
  static const Color bgDeep        = Color(0xFF08060F);

  const AIWorkoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDeep,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "AI Workout",
          style: TextStyle(color: accentWhite),
        ),
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
            backgroundColor: primaryPurple,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: () {
            PlanGateSheet.show(
              context,
              mode: AppMode.aiWorkout,
              onUnlocked: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PostureCameraPage()),
              ),
            );
          },
          child: const Text(
            "Start Workout",
            style: TextStyle(
              color: accentWhite,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}