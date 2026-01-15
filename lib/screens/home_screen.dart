import 'dart:ui'; // Required for ImageFilter
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

// Provider for the bottom navigation index
final homeNavIndexProvider = StateProvider<int>((ref) => 0);

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // Navigation index is now managed by Riverpod

  @override
  Widget build(BuildContext context) {
    // Colors from design
    final primaryColor = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Watch the navigation index to rebuild when it changes
    final selectedIndex = ref.watch(homeNavIndexProvider);

    return Scaffold(
      extendBody: true, // Allow body to go behind the bottom nav
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Main Scrollable Content
            CustomScrollView(
              slivers: [
                // Header (Sticky)
                SliverAppBar(
                  floating: true,
                  pinned: true,
                  backgroundColor: Theme.of(
                    context,
                  ).scaffoldBackgroundColor.withOpacity(0.95),
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  toolbarHeight: 80,
                  titleSpacing: 0,
                  title: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        // Logo
                        Container(
                          width: 36,
                          height: 36, // size-9 -> 36px
                          decoration: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(
                              12,
                            ), // rounded-xl
                            boxShadow: [
                              BoxShadow(
                                color: primaryColor.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.liquor, // closest to 'liquor' material symbol
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Welcome Text
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'WELCOME TO',
                              style: TextStyle(
                                fontSize: 10, // text-xs
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? Colors.grey[400]
                                    : Colors.grey[500],
                                letterSpacing: 0.5,
                              ),
                            ),
                            const Text(
                              'Ethraya',
                              style: TextStyle(
                                fontSize: 20, // text-xl
                                fontWeight: FontWeight.w800,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        // Notification Button
                        _buildIconButton(
                          context,
                          icon: Icons.notifications_outlined,
                          onPressed: () {},
                        ),
                        // Removed Profile Icon as per request
                        // const SizedBox(width: 12),
                        // _buildProfileImage(),
                      ],
                    ),
                  ),
                ),

                // Category Filter (Sticky or Normal) - Placing it in SliverToBoxAdapter for now
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
                    child: SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        children: [
                          _buildCategoryChip(context, "All", isSelected: true),
                          _buildCategoryChip(
                            context,
                            "Vodka",
                            icon: Icons.local_bar,
                          ),
                          _buildCategoryChip(
                            context,
                            "Whiskey",
                            icon: Icons.water_drop,
                          ),
                          _buildCategoryChip(
                            context,
                            "Tequila",
                            icon: Icons.eco,
                          ),
                          _buildCategoryChip(
                            context,
                            "Rum",
                            icon: Icons.sailing,
                          ),
                          _buildCategoryChip(
                            context,
                            "Gin",
                            icon: Icons.local_drink,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Main Content Body
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Search Bar
                      _buildSearchBar(context),
                      const SizedBox(height: 32),

                      // Featured Selection
                      _buildSectionHeader(
                        context,
                        "Featured Selection",
                        onSeeAll: () {},
                      ),
                      const SizedBox(height: 16),
                      _buildFeaturedCard(context),

                      const SizedBox(height: 32),

                      // Popular Choices
                      _buildSectionHeader(context, "Popular Choices"),
                      const SizedBox(height: 16),
                      _buildPopularChoicesList(context),

                      const SizedBox(height: 32),

                      // Recommended for You
                      _buildSectionHeader(context, "Recommended for You"),
                      const SizedBox(height: 16),
                      // List Items
                      _buildRecommendedItem(
                        context,
                        name: "Patrón Silver Tequila",
                        price: "\$52.00",
                        imageUrl:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuBsB_C29NEqjKYij7dN38E47_eD03wiL6awmP8Vby3LQTVp2lt9uROjg9HzShSj0epE_adgN0snG6jRnD7-mLIdoG_8Up_1vsXi5ZSyoXOMb8C1XKsXB907_VDCzde76Pwbr5U04zxMxiwuvMXcwte9HEDbMGP4WsNGsSDJj3GQeG-wQUN39H_k9DYlnQs9m59rKc9gDJaMtYGtfttLVER6sHCbpMZNWP6jfmmBN_3y7NX1P2pcgREG7aI1g4EcApvSCr64Xv98QgVm',
                        match: "98% Match",
                        volume: "750ml",
                      ),
                      const SizedBox(height: 12),
                      _buildRecommendedItem(
                        context,
                        name: "Jack Daniel's Whiskey",
                        price: "\$32.99",
                        imageUrl:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuAb_anUQy0v2sC-jeBpvbhIJ3CZPlfjpsTmLegh0EiSDHCUwZszrERZnsTyrjCJWCyvzx7QitudVJkxXrCwHBBdAmx5o3bRLzGGL8wSk2P4wJlJKVTZkviRFtW3aGOMWJ1hHzCU8ZvgDnyDZieKafcYo_VIsKqcjMDTAt4MDzZm9ykaFpfQVdUrSdIuYCLioMS3lFluvvo2fvg457zOrFyhc99O0xhlexOfwkuBt_-ivF3PO17HNvWiWNC7Jy1t-bJTC3JqcL2ABccO',
                        match: "92% Match",
                        volume: "750ml",
                      ),

                      const SizedBox(height: 120), // Bottom padding for nav bar
                    ]),
                  ),
                ),
              ],
            ),

            // Bottom Navigation Bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildBottomNavBar(context, selectedIndex),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2E1E1A) : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100]!,
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
        ],
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(
          icon,
          size: 24,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildCategoryChip(
    BuildContext context,
    String label, {
    IconData? icon,
    bool isSelected = false,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: isSelected
                  ? primaryColor
                  : (isDark ? const Color(0xFF2E1E1A) : Colors.white),
              borderRadius: BorderRadius.circular(20),
              border: isSelected
                  ? null
                  : Border.all(
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.grey[200]!,
                    ),
              boxShadow: [
                if (isSelected)
                  BoxShadow(
                    color: primaryColor.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 18,
                    color: isSelected
                        ? Colors.white
                        : (isDark ? Colors.grey[400] : Colors.grey[500]),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : (isDark ? Colors.white : Colors.grey[900]),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return SizedBox(
      height: 56,
      child: Stack(
        children: [
          TextField(
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              filled: true,
              fillColor: isDark ? const Color(0xFF2E1E1A) : Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              hintText: 'Search drinks, brands, or recipes...',
              hintStyle: TextStyle(
                color: Colors.grey[500],
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
              contentPadding: const EdgeInsets.only(right: 48),
            ),
          ),
          Positioned(
            right: 8,
            top: 8,
            bottom: 8,
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(12),
                  child: Icon(
                    Icons.tune,
                    color: isDark ? Colors.grey[400] : Colors.grey[500],
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title, {
    VoidCallback? onSeeAll,
  }) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'See all',
              style: TextStyle(
                color: primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFeaturedCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return RepaintBoundary(
      child: Container(
        width: double.infinity,
        height: 250,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2E1E1A) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image
            Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuAY1X9tk4DeWRpgClNaxpvXw4JOGhGs-TmnCh9ux6YkSZs6nHD6oqX0LFljX2vRGFaBVrbxPPEVhI2pRU2iEjeecylHWXtaHcH9N7hogA7kbczWMEQsWTWLccWe3SaQnbfi5OXw0h9zPAgbcQxIiCac07Cj8lPBRiWCIPeZkAuZglHcJCrAOIEwT1H0jBgIpWsLr7fmJRZvaOL4DQGpUdQIU_pR33FuS5fB2nlqF5FY-Q9yK0ESZeFEGx5Sqx97rShXkp4ezOqQbV-1',
              fit: BoxFit.cover,
              cacheWidth: 800, // Optimize memory
              errorBuilder: (c, e, s) => Container(color: Colors.grey[800]),
            ),
            // Gradient
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    isDark
                        ? const Color(0xFF221510).withOpacity(0.2)
                        : Colors.black.withOpacity(0.1),
                    const Color(0xFF221510).withOpacity(0.9),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: const Text(
                      'EDITOR\'S PICK',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Grey Goose Premium',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'The smoothest choice for your party.',
                    style: TextStyle(
                      color: Color(0xFFE5E7EB),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                        child: const Text(
                          '\$45.00',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.push(
                            '/product-details',
                            extra: {
                              'name': 'Grey Goose Premium',
                              'price': '\$45.00',
                              'imageUrl':
                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAY1X9tk4DeWRpgClNaxpvXw4JOGhGs-TmnCh9ux6YkSZs6nHD6oqX0LFljX2vRGFaBVrbxPPEVhI2pRU2iEjeecylHWXtaHcH9N7hogA7kbczWMEQsWTWLccWe3SaQnbfi5OXw0h9zPAgbcQxIiCac07Cj8lPBRiWCIPeZkAuZglHcJCrAOIEwT1H0jBgIpWsLr7fmJRZvaOL4DQGpUdQIU_pR33FuS5fB2nlqF5FY-Q9yK0ESZeFEGx5Sqx97rShXkp4ezOqQbV-1',
                            },
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          elevation: 4,
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        child: const Row(
                          children: [
                            Text(
                              'View Details',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.arrow_forward, size: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Favorite Button Top Right
            Positioned(
              top: 16,
              right: 16,
              child: ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.favorite,
                        size: 20,
                        color: Colors.white,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularChoicesList(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        children: [
          _buildPopularCard(
            context,
            name: "Jack Daniel's No. 7",
            category: "Whiskey",
            price: "\$32.99",
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAb_anUQy0v2sC-jeBpvbhIJ3CZPlfjpsTmLegh0EiSDHCUwZszrERZnsTyrjCJWCyvzx7QitudVJkxXrCwHBBdAmx5o3bRLzGGL8wSk2P4wJlJKVTZkviRFtW3aGOMWJ1hHzCU8ZvgDnyDZieKafcYo_VIsKqcjMDTAt4MDzZm9ykaFpfQVdUrSdIuYCLioMS3lFluvvo2fvg457zOrFyhc99O0xhlexOfwkuBt_-ivF3PO17HNvWiWNC7Jy1t-bJTC3JqcL2ABccO',
          ),
          _buildPopularCard(
            context,
            name: "Patrón Silver",
            category: "Tequila",
            price: "\$52.00",
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBsB_C29NEqjKYij7dN38E47_eD03wiL6awmP8Vby3LQTVp2lt9uROjg9HzShSj0epE_adgN0snG6jRnD7-mLIdoG_8Up_1vsXi5ZSyoXOMb8C1XKsXB907_VDCzde76Pwbr5U04zxMxiwuvMXcwte9HEDbMGP4WsNGsSDJj3GQeG-wQUN39H_k9DYlnQs9m59rKc9gDJaMtYGtfttLVER6sHCbpMZNWP6jfmmBN_3y7NX1P2pcgREG7aI1g4EcApvSCr64Xv98QgVm',
          ),
          _buildPopularCard(
            context,
            name: "Tanqueray Dry",
            category: "Gin",
            price: "\$28.50",
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuCJ-hKlvMpUiXiRPX-egnMSeGHmxWJ-paBCU5KIgHKPePhcfOnKxJfOtGVK1TokwcVK2hBhzcNvAZLyEeS5XVXK_1AoGTM_yCVMTkKHYfiVswfKqZulZXRCxdaUzu8z8JWjkNO-DE8ZdPBq0Jk0CaMp43WUtWpGDLL9ahdrMHTm4cVICPnlGbMotidf1oE6ggv8Bq3RLzxEwoFJvZylOqy_v5pdCU6-XALAPog6rYhIBK8Dcj4Hm7hjgFONwuuVpjEzOnG81K5Qxtng',
          ),
        ],
      ),
    );
  }

  Widget _buildPopularCard(
    BuildContext context, {
    required String name,
    required String category,
    required String price,
    required String imageUrl,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTap: () {
        context.push(
          '/product-details',
          extra: {
            'name': name,
            'price': price,
            'imageUrl': imageUrl,
            'category': category,
          },
        );
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2E1E1A) : Colors.white,
          borderRadius: BorderRadius.circular(16), // rounded-xl
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100]!,
          ),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Area
            SizedBox(
              height: 128, // h-32 -> 128px
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    cacheWidth: 350, // Optimize memory
                    errorBuilder: (c, e, s) =>
                        Container(color: Colors.grey[800]),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.grey[400] : Colors.grey[500],
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          price,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.1)
                                : Colors.grey[100],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.add,
                            size: 16,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendedItem(
    BuildContext context, {
    required String name,
    required String volume,
    required String price,
    required String imageUrl,
    required String match,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTap: () {
        context.push(
          '/product-details',
          extra: {
            'name': name,
            'price': price,
            'imageUrl': imageUrl,
            'volume': volume,
            'match': match,
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2E1E1A) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100]!,
          ),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
          ],
        ),
        child: Row(
          children: [
            // Image
            Container(
              width: 64, // size-16
              height: 64,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: ResizeImage(
                    NetworkImage(imageUrl),
                    width: 150,
                  ), // Optimize memory
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        volume,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.grey[400] : Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Icon(
                          Icons.circle,
                          size: 4,
                          color: Colors.grey[300],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.green.withOpacity(0.2)
                              : Colors.green[100],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          match,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? Colors.green[400]
                                : Colors.green[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Price and Add
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Add',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context, int selectedIndex) {
    // Custom Nav Bar Implementation
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF2E1E1A) : Colors.white).withOpacity(
          0.95,
        ),
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[200]!,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: RepaintBoundary(
        child: ClipRect(
          // BackdropBlur needs ClipRect
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                24,
                8,
                24,
                12,
              ), // Reduced padding
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildNavItem(
                    context,
                    icon: Icons.home,
                    label: "Home",
                    index: 0,
                    selectedIndex: selectedIndex,
                  ),
                  // Center FAB
                  Transform.translate(
                    offset: const Offset(0, -6), // Adjusted for new height
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                        border: Border.all(
                          color: isDark
                              ? const Color(0xFF221510)
                              : Colors.white,
                          width: 4,
                        ),
                      ),
                      child: const Icon(
                        Icons.calculate,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.shopping_cart,
                    label: "Cart",
                    index: 2,
                    selectedIndex: selectedIndex,
                    onTap: () => context.push('/cart'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
    required int selectedIndex,
    VoidCallback? onTap,
  }) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSelected = index == selectedIndex;

    return InkWell(
      onTap:
          onTap ??
          () {
            ref.read(homeNavIndexProvider.notifier).state = index;
          },
      child: SizedBox(
        width: 56,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? primaryColor
                  : (isDark ? Colors.grey[800] : Colors.grey[400]),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? primaryColor
                    : (isDark ? Colors.grey[800] : Colors.grey[400]),
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
