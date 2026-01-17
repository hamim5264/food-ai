import 'package:flutter/material.dart';
import 'package:foodbrain/routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Smart AI for",
      "subtitle":
          "An AI assistant that detects issues and prepares actions for you.",
      "image": 'assets/images/boarding1.png',
      "title2": "Your Restaurant",
    },
    {
      "title": "The AI Finds",
      "subtitle":
          "The AI tracks everything and brings the right actions to you.",
      "image": 'assets/images/boarding2.png',
      "title2": "What Matters",
    },
    {
      "title": "Confirm. Adjust.",
      "subtitle":
          "Review AI suggestions and act in one tap. Fast decisions, full control.",
      "image": 'assets/images/boarding3.png',
      "title2": "Approve.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 100),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(_onboardingData[index]["image"]!),
                      const SizedBox(height: 30),
                      // Text(
                      //   _onboardingData[index]["title"]!,
                      //   style: TextStyle(
                      //     fontSize: 24,
                      //     fontWeight: FontWeight.bold,
                      //     color: Colors.black,
                      //   ),
                      //   textAlign: TextAlign.center,
                      // ),
                      Text(
                        _onboardingData[index]["title"]!,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 24,
                          fontWeight: FontWeight.w700, // Bold
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      // Text(
                      //   _onboardingData[index]["title2"]!,
                      //   style: TextStyle(
                      //     fontSize: 24,
                      //     fontWeight: FontWeight.bold,
                      //     color: index == 2
                      //         ? const Color(0xFFFF7A2F)
                      //         : (index == 1
                      //               ? const Color(0xFFFF7A2F)
                      //               : Colors.black),
                      //   ),
                      //   textAlign: TextAlign.center,
                      // ),
                      Text(
                        _onboardingData[index]["title2"]!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 24,
                          fontWeight: FontWeight.w700, // Bold
                          color: index == 2
                              ? const Color(0xFFFF7A2F)
                              : (index == 1
                              ? const Color(0xFFFF7A2F)
                              : Colors.black),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      // Text(
                      //   _onboardingData[index]["subtitle"]!,
                      //   textAlign: TextAlign.center,
                      //   style: const TextStyle(
                      //     fontSize: 16,
                      //     color: Colors.grey,
                      //   ),
                      // ),
                      Text(
                        _onboardingData[index]["subtitle"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w400, // Regular
                          color: Colors.grey,
                        ),
                      ),

                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _onboardingData.length,
                (index) => Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: _currentPage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? const Color(0xFFFF7A2F)
                        : Colors.deepOrangeAccent.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            if (_currentPage == 0)
              ElevatedButton(
                onPressed: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7A2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(double.infinity, 52),
                ),
                // child: const Text(
                //   "Get Started",
                //   style: TextStyle(
                //     fontSize: 16,
                //     fontWeight: FontWeight.w600,
                //     color: Colors.white,
                //   ),
                // ),
                child: const Text(
                  "Get Started",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w600, // SemiBold
                    color: Colors.white,
                  ),
                ),
              )
            else if (_currentPage == 1 || _currentPage == 2)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                    // child: const Text(
                    //   "Skip",
                    //   style: TextStyle(
                    //     fontSize: 16,
                    //     fontWeight: FontWeight.w600,
                    //     color: Color(0xFFFF7A2F),
                    //   ),
                    // ),
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w600, // SemiBold
                        color: Color(0xFFFF7A2F),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_currentPage == 2) {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.login,
                        );
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF7A2F),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
