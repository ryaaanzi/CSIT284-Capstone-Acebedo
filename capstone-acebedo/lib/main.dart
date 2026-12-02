
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'models/clinic_visit.dart';
import 'services/firestore_service.dart';
import 'screens/student_visit_screen.dart';
import 'screens/nurse_queue_screen.dart';

const Color primaryTeal = Color(0xFF00897B);
const Color appBackground = Color(0xFFF5F8F7);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirestoreService().seedDummyVisits(dummyVisits);

  runApp(const ClinicVisitApp());
}

class ClinicVisitApp extends StatefulWidget {
  const ClinicVisitApp({super.key});

  @override
  State<ClinicVisitApp> createState() => _ClinicVisitAppState();
}

class _ClinicVisitAppState extends State<ClinicVisitApp> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      const StudentVisitScreen(),
      const NurseQueueScreen(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clinic Visit Log',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryTeal,
          primary: primaryTeal,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: appBackground,

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Color(0xFF263238),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(
              color: Color(0xFFE4ECE9),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8FAF9),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Color(0xFFE0E7E5),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Color(0xFFE0E7E5),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: primaryTeal,
              width: 1.5,
            ),
          ),
        ),

        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Color(0xFF263238),
          contentTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          height: 70,
          indicatorColor: const Color(0xFFE0F2F1),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) {
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  color: primaryTeal,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                );
              }

              return TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              );
            },
          ),
          iconTheme: WidgetStateProperty.resolveWith(
            (states) {
              if (states.contains(WidgetState.selected)) {
                return const IconThemeData(
                  color: primaryTeal,
                  size: 24,
                );
              }

              return IconThemeData(
                color: Colors.grey.shade600,
                size: 22,
              );
            },
          ),
        ),
      ),

      home: Scaffold(
        body: IndexedStack(
          index: selectedIndex,
          children: screens,
        ),

        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Student',
            ),
            NavigationDestination(
              icon: Icon(Icons.local_hospital_outlined),
              selectedIcon: Icon(Icons.local_hospital_rounded),
              label: 'Nurse Queue',
            ),
          ],
        ),
      ),
    );
  }
}
