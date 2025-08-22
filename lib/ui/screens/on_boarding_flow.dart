import 'package:flutter/material.dart';
import 'package:simpletodoapp/ui/screens/onborard_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingFlow extends StatefulWidget {
  const OnBoardingFlow({super.key});
  @override
  State<OnBoardingFlow> createState() => _OnBoardingFlowState();
}

class _OnBoardingFlowState extends State<OnBoardingFlow> {
  final PageController _pageController = PageController();
  bool isLastPage = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: Stack(
        children: [
          // This is the PageView for the main content
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                isLastPage = (index == 3);
              });
            },
            children: const [
              OnBoardScreen(
                imagePath: 'assets/images/notepad.svg',
                title: 'Plan your tasks to do',
                description:
                    'Plan your tasks to do that way you will stay organized and you wont Skip any',
              ),
              OnBoardScreen(
                imagePath: 'assets/images/notepad.svg',
                title: 'Plan your tasks to do',
                description:
                    'Plan your tasks to do that way you will stay organized and you wont Skip any',
              ),
              OnBoardScreen(
                imagePath: 'assets/images/notepad.svg',
                title: 'Plan your tasks to do',
                description:
                    'Plan your tasks to do that way you will stay organized and you wont Skip any',
              ),
              OnBoardScreen(
                imagePath: 'assets/images/notepad.svg',
                title: 'Plan your tasks to do',
                description:
                    'Plan your tasks to do that way you will stay organized and you wont Skip any',
              ),
            ],
          ),

          // The bottom navigation UI is a separate child of the Stack
          // It's placed on top of the PageView
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 50.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Page indicator
                  isLastPage
                      ? const SizedBox.shrink()
                      : TextButton(
                          onPressed: () => _pageController.jumpToPage(3),
                          child: const Text(
                            'Skip',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                  // page Indicator
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: 4,
                    effect: const ExpandingDotsEffect(
                      dotColor: Colors.white54,
                      activeDotColor: Colors.white,
                    ),
                  ),
                  // Last / Done Page
                  isLastPage
                      ? ElevatedButton(
                          onPressed: () {},
                          child: const Text('DONE'),
                        )
                      : IconButton(
                          onPressed: () => _pageController.nextPage(
                            duration: const Duration(microseconds: 500),
                            curve: Curves.ease,
                          ),
                          icon: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white,
                          ),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
