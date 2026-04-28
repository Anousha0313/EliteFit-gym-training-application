// import 'package:flutter/material.dart';
// import 'AIWorkoutPage.dart';
// import 'MealPlanningPage.dart';
// import 'TrainerPage.dart';
// // import 'AIWorkoutPage.dart';
// // import 'MealPlanningPage.dart';
//
// class ModeSelectionPage extends StatelessWidget {
//
//   // 🎨 Same design system as your LoginPage
//   static const Color bgDeep        = Color(0xFF08060F);
//   static const Color bgMid         = Color(0xFF100D1E);
//   static const Color surfaceCard   = Color(0xFF1A1630);
//   static const Color surfaceBorder = Color(0xFF2E2850);
//   static const Color primaryPurple = Color(0xFF7C3AED);
//   static const Color brightPurple  = Color(0xFF9F6FF5);
//   static const Color accentViolet  = Color(0xFFB794F4);
//   static const Color accentWhite   = Color(0xFFF8F5FF);
//   static const Color mutedLavender = Color(0xFF8B7FC7);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [bgDeep, bgMid, Color(0xFF130F28), bgDeep],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//
//               SizedBox(height: 30),
//
//               // 🔥 Title
//               Text(
//                 "Choose Your Mode",
//                 style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.w900,
//                   color: accentWhite,
//                   letterSpacing: 1.2,
//                 ),
//               ),
//
//               SizedBox(height: 8),
//
//               Text(
//                 "Select how you want to continue",
//                 style: TextStyle(
//                   color: mutedLavender,
//                   fontSize: 14,
//                 ),
//               ),
//
//               SizedBox(height: 40),
//
//               // 🧠 AI Workout
//               buildModeCard(
//                 context,
//                 title: "AI Workout Mode",
//                 subtitle: "Smart workouts powered by AI",
//                 icon: Icons.fitness_center,
//                 onTap: () {
//                    Navigator.push(context,
//                     MaterialPageRoute(builder: (_) => AIWorkoutPage()));
//                 },
//               ),
//
//               SizedBox(height: 20),
//
//               // 🧑‍🏫 Trainer Mode
//               buildModeCard(
//                 context,
//                 title: "Trainer Mode",
//                 subtitle: "Work with your personal trainer",
//                 icon: Icons.person,
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => TrainerPage()),
//                   );
//                 },
//               ),
//
//               SizedBox(height: 20),
//
//               // 🍽️ Meal Planning
//               buildModeCard(
//                 context,
//                 title: "AI Meal Planning",
//                 subtitle: "Personalized diet & nutrition",
//                 icon: Icons.restaurant_menu,
//                 onTap: () {
//                    Navigator.push(context,
//                     MaterialPageRoute(builder: (_) => MealPlanningPage()));
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildModeCard(
//       BuildContext context, {
//         required String title,
//         required String subtitle,
//         required IconData icon,
//         required VoidCallback onTap,
//       }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           padding: EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: surfaceCard,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: surfaceBorder),
//             boxShadow: [
//               BoxShadow(
//                 color: primaryPurple.withOpacity(0.25),
//                 blurRadius: 20,
//                 spreadRadius: 1,
//                 offset: Offset(0, 8),
//               )
//             ],
//           ),
//           child: Row(
//             children: [
//
//               // Icon container
//               Container(
//                 padding: EdgeInsets.all(14),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [primaryPurple, brightPurple],
//                   ),
//                 ),
//                 child: Icon(icon, color: Colors.white, size: 24),
//               ),
//
//               SizedBox(width: 18),
//
//               // Texts
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         color: accentWhite,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         color: mutedLavender,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Arrow
//               Icon(Icons.arrow_forward_ios,
//                   color: accentViolet, size: 18),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'AIWorkoutPage.dart';
import 'MealPlanningPage.dart';
import 'TrainerPage.dart';
import 'UserProgressPage.dart';

class ModeSelectionPage extends StatelessWidget {

  // 🎨 Light Theme - same accents, white/light backgrounds
  static const Color bgLight        = Color(0xFFF5F3FF);
  static const Color bgMid          = Color(0xFFEDE9FE);
  static const Color surfaceCard    = Colors.white;
  static const Color surfaceBorder  = Color(0xFFDDD6FE);
  static const Color primaryPurple  = Color(0xFF7C3AED);
  static const Color brightPurple   = Color(0xFF9F6FF5);
  static const Color accentViolet   = Color(0xFFB794F4);
  static const Color textDark       = Color(0xFF1E1B2E);
  static const Color mutedLavender  = Color(0xFF6D5FA6);
  static const Color progressGreen  = Color(0xFF00C853);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [bgLight, bgMid, Color(0xFFF0EBFF), bgLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [

                const SizedBox(height: 30),

                // Header icon
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [primaryPurple, brightPurple],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: primaryPurple.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 32),
                ),

                const SizedBox(height: 16),

                // 🔥 Title
                const Text(
                  "Choose Your Mode",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                    letterSpacing: 1.0,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Select how you want to continue",
                  style: TextStyle(
                    color: mutedLavender,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 40),

                // 🧠 AI Workout
                buildModeCard(
                  context,
                  title: "AI Workout Mode",
                  subtitle: "Smart workouts according to your need",
                  icon: Icons.fitness_center,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => AIWorkoutPage())),
                ),

                const SizedBox(height: 16),

                // 🧑‍🏫 Trainer Mode
                buildModeCard(
                  context,
                  title: "Trainer Mode",
                  subtitle: "Work with your personal trainer",
                  icon: Icons.person,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => TrainerPage())),
                ),

                const SizedBox(height: 16),

                // 🍽️ Meal Planning
                buildModeCard(
                  context,
                  title: "Meal Planning",
                  subtitle: "Personalized diet & nutrition",
                  icon: Icons.restaurant_menu,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => MealPlanningPage())),
                ),

                const SizedBox(height: 16),

                // 📊 My Progress
                buildModeCard(
                  context,
                  title: "My Progress",
                  subtitle: "Streaks, stats & goals at a glance",
                  icon: Icons.bar_chart_rounded,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => UserProgressPage())),
                  isProgress: true,
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildModeCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required VoidCallback onTap,
        bool isProgress = false,
      }) {
    final List<Color> iconGradient = isProgress
        ? [progressGreen, const Color(0xFF00897B)]
        : [primaryPurple, brightPurple];

    final Color glowColor = isProgress
        ? progressGreen.withOpacity(0.15)
        : primaryPurple.withOpacity(0.12);

    final Color borderColor = isProgress
        ? progressGreen.withOpacity(0.25)
        : surfaceBorder;

    final Color arrowColor = isProgress ? progressGreen : primaryPurple;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: surfaceCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderColor, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: glowColor,
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.8),
                blurRadius: 6,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [

              // Icon container
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: iconGradient),
                  boxShadow: [
                    BoxShadow(
                      color: iconGradient.first.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),

              const SizedBox(width: 18),

              // Texts
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: mutedLavender,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              // Arrow in colored circle
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: arrowColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: arrowColor,
                  size: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}