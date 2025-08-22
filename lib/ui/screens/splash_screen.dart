import 'package:flutter/material.dart';
import 'package:simpletodoapp/ui/screens/on_boarding_flow.dart';
import 'package:simpletodoapp/ui/widgets/background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    _goToNextScreen();
  }

  Future<void> _goToNextScreen() async{
    await Future.delayed(Duration(seconds: 4),);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const OnBoardingFlow(),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundScreen(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 80, color: Colors.white),
              SizedBox(height: 16),
              Text(
                'DO TO',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
