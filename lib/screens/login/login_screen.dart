import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth_state.dart';
import 'widgets/logo_badge.dart';
import 'widgets/pagination_dots.dart';
import 'widgets/login_text.dart';
import 'widgets/login_buttons.dart';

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
          const Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Center(child: LogoBadge()),
          ),

          // Content Layer
          Column(
            children: [
              const Spacer(flex: 5),
              
              // Pagination Dots
              Padding(
                padding: const EdgeInsets.only(bottom: 32.0),
                child: PaginationDots(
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
                      const HeadlineText(),
                      const SizedBox(height: 8),
                      const BodyText(),
                      const SizedBox(height: 24),
                      PrimaryButton(onPressed: () => ref.read(authStateProvider.notifier).login()),
                      const SizedBox(height: 12),

                      const SizedBox(height: 16),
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
                      child: LogoBadge(scale: 1.5),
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
                      child: PaginationDots(
                        count: images.length,
                        currentIndex: currentPage,
                      ),
                    ),
                    const SizedBox(height: 48),
                    const HeadlineText(textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    const BodyText(textAlign: TextAlign.center),
                    const SizedBox(height: 48),
                    PrimaryButton(onPressed: () => ref.read(authStateProvider.notifier).login()),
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
