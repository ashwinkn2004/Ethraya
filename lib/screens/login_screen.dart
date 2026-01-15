import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../auth_state.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<String> _images = [
    'assets/1.png',
    'assets/2.png',
    'assets/3.png',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 800) {
          return _DesktopLayout(
            ref: ref,
            pageController: _pageController,
            images: _images,
            currentPage: _currentPage,
            onPageChanged: _onPageChanged,
          );
        } else {
          return _MobileLayout(
            ref: ref,
            pageController: _pageController,
            images: _images,
            currentPage: _currentPage,
            onPageChanged: _onPageChanged,
          );
        }
      },
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final WidgetRef ref;
  final PageController pageController;
  final List<String> images;
  final int currentPage;
  final ValueChanged<int> onPageChanged;

  const _MobileLayout({
    required this.ref,
    required this.pageController,
    required this.images,
    required this.currentPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF221510),
      body: Stack(
        children: [
          // Background Image Layer (Carousel)
          Positioned.fill(
            bottom: MediaQuery.of(context).size.height * 0.35,
            child: PageView.builder(
              controller: pageController,
              onPageChanged: onPageChanged,
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(images[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(color: Colors.black.withValues(alpha: 0.3)),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 128,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                const Color(0xFF221510).withValues(alpha: 0.0),
                                const Color(0xFF221510),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Logo Badge
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: const Center(child: _LogoBadge()),
          ),

          // Content Layer
          Column(
            children: [
              const Spacer(flex: 5),
              
              // Pagination Dots
              Padding(
                padding: const EdgeInsets.only(bottom: 32.0),
                child: _PaginationDots(
                  count: images.length,
                  currentIndex: currentPage,
                ),
              ),

              // Bottom Sheet
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFF221510),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 12, bottom: 16),
                          width: 48,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _HeadlineText(),
                      const SizedBox(height: 8),
                      const _BodyText(),
                      const SizedBox(height: 24),
                      _PrimaryButton(onPressed: () => ref.read(authStateProvider.notifier).login()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  final WidgetRef ref;
  final PageController pageController;
  final List<String> images;
  final int currentPage;
  final ValueChanged<int> onPageChanged;

  const _DesktopLayout({
    required this.ref,
    required this.pageController,
    required this.images,
    required this.currentPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF221510),
      body: Row(
        children: [
          // Left side: Image Carousel
          Expanded(
            flex: 1,
            child: PageView.builder(
              controller: pageController,
              onPageChanged: onPageChanged,
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(images[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.3),
                    child: const Center(
                      child: _LogoBadge(scale: 1.5),
                    ),
                  ),
                );
              },
            ),
          ),
          // Right side: Content
          Expanded(
            flex: 1,
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 480),
                padding: const EdgeInsets.all(48),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: _PaginationDots(
                        count: images.length,
                        currentIndex: currentPage,
                      ),
                    ),
                    const SizedBox(height: 48),
                    const _HeadlineText(textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    const _BodyText(textAlign: TextAlign.center),
                    const SizedBox(height: 48),
                    _PrimaryButton(onPressed: () => ref.read(authStateProvider.notifier).login()),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Reusable Components ---

class _LogoBadge extends StatelessWidget {
  final double scale;
  const _LogoBadge({this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(9999),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF221510).withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.local_bar, color: Color(0xFFec4913), size: 20),
                const SizedBox(width: 8),
                Text(
                  'ETHRAYA',
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PaginationDots extends StatelessWidget {
  final int count;
  final int currentIndex;

  const _PaginationDots({
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final bool isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: isActive ? 32 : 8,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFec4913) : Colors.white.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(9999),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: const Color(0xFFec4913).withValues(alpha: 0.5),
                      blurRadius: 10,
                    )
                  ]
                : [],
          ),
        );
      }),
    );
  }
}

class _HeadlineText extends StatelessWidget {
  final TextAlign textAlign;
  const _HeadlineText({this.textAlign = TextAlign.center});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      text: TextSpan(
        style: GoogleFonts.plusJakartaSans(
          fontSize: 36,
          fontWeight: FontWeight.w800,
          height: 1.1,
          color: Colors.white,
        ),
        children: const [
          TextSpan(text: 'Plan the Party.\n'),
          TextSpan(
            text: 'Split the Bill.',
            style: TextStyle(color: Color(0xFFec4913)),
          ),
        ],
      ),
    );
  }
}

class _BodyText extends StatelessWidget {
  final TextAlign textAlign;
  const _BodyText({this.textAlign = TextAlign.center});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Discover drinks based on your party size and calculate costs instantly with friends.',
      textAlign: textAlign,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white.withValues(alpha: 0.6),
        height: 1.5,
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _PrimaryButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFec4913),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: const Color(0xFFec4913).withValues(alpha: 0.25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9999),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Let's Drink",
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}