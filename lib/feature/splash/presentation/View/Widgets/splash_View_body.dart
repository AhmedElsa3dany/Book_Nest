import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:typewritertext/typewritertext.dart';
import 'package:bookapp/costants.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SplashViewBodyState createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  bool _showTypeWriter = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        _showTypeWriter = true;
      });

      navigatToHomeview();
    });
  }

  void navigatToHomeview() {
    Future.delayed(const Duration(seconds: 7), () {
      GoRouter.of(context).push("/HomeView");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 70),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Lottie.asset('assests/Animation - 1722544340493.json',
              // animate: true,
              repeat: false),
          if (_showTypeWriter)
            SizedBox(
              child: TypeWriter.text(
                'Reading Is Everything',
                style: const TextStyle(fontSize: 30, color: kForeignColor),
                textAlign: TextAlign.center,
                duration: const Duration(milliseconds: 200),
              ),
            ),
        ],
      ),
    );
  }
}
