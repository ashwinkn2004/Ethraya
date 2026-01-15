import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../providers/cart_provider.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool _isBreakdownExpanded = false;

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartProvider);

    // Custom Colors from the design
    const primaryColor = Color(0xFFEC4913);
    const backgroundDark = Color(0xFF181311);
    const surfaceDark = Color(0xFF221510);
    const textSecondary = Color(0xFFB9A49D);

    // Calculate 'Your Share' (assuming 'me' is the current user)
    final myShare = cartState.BillBreakdown['me'] ?? 0.0;

    return Scaffold(
      backgroundColor: backgroundDark,
      body: SafeArea(
        child: Stack(
          children: [
            // Main Content ScrollView
            CustomScrollView(
              slivers: [
                // 1. Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 20,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => context.pop(),
                              child: const Icon(
                                Icons.arrow_back_ios,
                                color: primaryColor,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Cart',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => _showAddPersonDialog(context, ref),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: primaryColor.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.person_add,
                                  color: primaryColor,
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            GestureDetector(
                              onTap: () =>
                                  ref.read(cartProvider.notifier).clearCart(),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Clear',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: Colors.red,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // 2. Group Members
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'GROUP MEMBERS (${cartState.people.length})',
                                style: GoogleFonts.plusJakartaSans(
                                  color: textSecondary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              if (cartState.people.length > 1)
                                GestureDetector(
                                  onTap: () => ref
                                      .read(cartProvider.notifier)
                                      .resetPeople(),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: surfaceDark,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.1),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.person_remove_outlined,
                                          color: textSecondary,
                                          size: 14,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Reset',
                                          style: GoogleFonts.plusJakartaSans(
                                            color: textSecondary,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: cartState.people.map((person) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Container(
                                  height: 40,
                                  padding: const EdgeInsets.only(
                                    left: 8,
                                    right: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: surfaceDark,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.05),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 12,
                                        backgroundColor: person.color,
                                        child: Text(
                                          person.name[0].toUpperCase(),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        person.name,
                                        style: GoogleFonts.plusJakartaSans(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      if (person.id != 'me') ...[
                                        const SizedBox(width: 8),
                                        GestureDetector(
                                          onTap: () {
                                            ref
                                                .read(cartProvider.notifier)
                                                .removePerson(person.id);
                                          },
                                          child: Icon(
                                            Icons.close,
                                            size: 14,
                                            color: textSecondary,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 3. Items List
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final item = cartState.items[index];
                    final sharedBy = item.sharedBy.isEmpty
                        ? cartState
                              .people // Default: Everyone
                        : cartState.people
                              .where((p) => item.sharedBy.contains(p.id))
                              .toList();
                    final isSharedByEveryone =
                        sharedBy.length == cartState.people.length;

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: surfaceDark,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.05),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  // Top Row: Image + Details
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Image
                                      GestureDetector(
                                        onTap: () {
                                          context.push(
                                            '/product-details',
                                            extra: {
                                              'name': item.name,
                                              'imageUrl': item.imageUrl,
                                              'price': item.price,
                                              'volume': item.volume,
                                              'description':
                                                  'Product Description',
                                            },
                                          );
                                        },
                                        child: Container(
                                          width: 80,
                                          height: 80,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                item.imageUrl,
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                            color: Colors.grey[800],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),

                                      // Details
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            right: 48.0,
                                          ), // Prevent overlap with actions
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  context.push(
                                                    '/product-details',
                                                    extra: {
                                                      'name': item.name,
                                                      'imageUrl': item.imageUrl,
                                                      'price': item.price,
                                                      'volume': item.volume,
                                                      'description':
                                                          'Product Description',
                                                    },
                                                  );
                                                },
                                                child: Text(
                                                  item.name,
                                                  style:
                                                      GoogleFonts.plusJakartaSans(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white,
                                                        height: 1.2,
                                                      ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '\$${item.price.toStringAsFixed(2)} • ${item.volume}',
                                                style:
                                                    GoogleFonts.plusJakartaSans(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: primaryColor,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 16),

                                  // Separator
                                  Divider(
                                    height: 1,
                                    color: Colors.white.withOpacity(0.05),
                                  ),

                                  const SizedBox(height: 16),

                                  // Shared By Section
                                  GestureDetector(
                                    onTap: () => _showSplitSelector(
                                      context,
                                      ref,
                                      item,
                                      cartState.people,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Shared By',
                                          style: GoogleFonts.plusJakartaSans(
                                            color: textSecondary,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            SizedBox(
                                              height: 32,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  ...sharedBy
                                                      .take(3)
                                                      .map(
                                                        (p) => Align(
                                                          widthFactor: 0.7,
                                                          child: CircleAvatar(
                                                            radius: 14,
                                                            backgroundColor:
                                                                surfaceDark,
                                                            child: CircleAvatar(
                                                              radius: 12,
                                                              backgroundColor:
                                                                  p.color,
                                                              child: Text(
                                                                p.name[0],
                                                                style: const TextStyle(
                                                                  fontSize: 9,
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                  if (sharedBy.length > 3)
                                                    Align(
                                                      widthFactor: 0.7,
                                                      child: CircleAvatar(
                                                        radius: 14,
                                                        backgroundColor:
                                                            surfaceDark,
                                                        child: CircleAvatar(
                                                          radius: 12,
                                                          backgroundColor:
                                                              primaryColor
                                                                  .withOpacity(
                                                                    0.2,
                                                                  ),
                                                          child: Text(
                                                            '+${sharedBy.length - 3}',
                                                            style: const TextStyle(
                                                              fontSize: 9,
                                                              color:
                                                                  primaryColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              isSharedByEveryone
                                                  ? 'All Friends'
                                                  : '${sharedBy.length} People',
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                    color: isSharedByEveryone
                                                        ? primaryColor
                                                        : Colors.white,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Delete Button
                            Positioned(
                              top: 16,
                              right: 16,
                              child: GestureDetector(
                                onTap: () => ref
                                    .read(cartProvider.notifier)
                                    .removeItem(item.id),
                                child: const Icon(
                                  Icons.delete_outline,
                                  color: textSecondary,
                                  size: 20,
                                ),
                              ),
                            ),

                            // Quantity Controls
                            Positioned(
                              top: 50,
                              right: 20,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: backgroundDark,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.1),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: item.quantity > 1
                                          ? () => ref
                                                .read(cartProvider.notifier)
                                                .updateItemQuantity(
                                                  item.id,
                                                  item.quantity - 1,
                                                )
                                          : null,
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration: const BoxDecoration(
                                          color: primaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.remove,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 24,
                                      child: Center(
                                        child: Text(
                                          '${item.quantity}',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () => ref
                                          .read(cartProvider.notifier)
                                          .updateItemQuantity(
                                            item.id,
                                            item.quantity + 1,
                                          ),
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration: const BoxDecoration(
                                          color: primaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.add,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }, childCount: cartState.items.length),
                ),

                // Bottom Padding for FAB/Sticky Footer
                const SliverToBoxAdapter(child: SizedBox(height: 300)),
              ],
            ),

            // Blur Overlay (Visible when expanded)
            if (_isBreakdownExpanded)
              Positioned.fill(
                child: GestureDetector(
                  onTap: () => setState(() => _isBreakdownExpanded = false),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(color: Colors.black.withOpacity(0.5)),
                  ),
                ),
              ),

            // Sticky Bottom Section
            if (cartState.items.isNotEmpty)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                bottom: 0,
                left: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    if (!_isBreakdownExpanded) {
                      setState(() => _isBreakdownExpanded = true);
                    }
                  },
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xE6221510,
                          ), // Surface dark with opacity
                          border: Border(
                            top: BorderSide(
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (!_isBreakdownExpanded)
                              Center(
                                child: Text(
                                  'View Breakdown',
                                  style: GoogleFonts.plusJakartaSans(
                                    color: primaryColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              )
                            else ...[
                              // Header Row (Expanded)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'GROUP TOTAL',
                                        style: GoogleFonts.plusJakartaSans(
                                          color: textSecondary,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.5,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '\$${cartState.totalCartValue.toStringAsFixed(2)}',
                                        style: GoogleFonts.plusJakartaSans(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Close Button
                                  GestureDetector(
                                    onTap: () => setState(
                                      () => _isBreakdownExpanded = false,
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: primaryColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            'Close',
                                            style: GoogleFonts.plusJakartaSans(
                                              color: primaryColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          const Icon(
                                            Icons.keyboard_arrow_down,
                                            color: primaryColor,
                                            size: 18,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),

                              // Extended Breakdown List
                              Container(
                                constraints: const BoxConstraints(
                                  maxHeight: 300,
                                ),
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: cartState.people.map((person) {
                                      final share =
                                          cartState.BillBreakdown[person.id] ??
                                          0.0;
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 16,
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 32,
                                              height: 32,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: person.color.withOpacity(
                                                  0.2,
                                                ),
                                                border: Border.all(
                                                  color: person.color,
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  person.name[0].toUpperCase(),
                                                  style:
                                                      GoogleFonts.plusJakartaSans(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 14,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Text(
                                                person.name,
                                                style:
                                                    GoogleFonts.plusJakartaSans(
                                                      color: Colors.white,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              '\$${share.toStringAsFixed(2)}',
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                    color: Colors.white,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // Finalize action
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryColor,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 8,
                                    shadowColor: primaryColor.withOpacity(0.4),
                                  ),
                                  child: Text(
                                    'Finalize Split Selection',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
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

  // --- Helper Methods (Dialogs) ---

  void _showAddPersonDialog(BuildContext context, WidgetRef ref) {
    // Keeping same logic, just darker theme
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF221510),
        title: Text(
          'Add Person',
          style: GoogleFonts.plusJakartaSans(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Name (e.g. Bob)',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white24),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFEC4913)),
            ),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white70),
            ),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                ref.read(cartProvider.notifier).addPerson(controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text(
              'Add',
              style: TextStyle(color: Color(0xFFEC4913)),
            ),
          ),
        ],
      ),
    );
  }

  void _showSplitSelector(
    BuildContext context,
    WidgetRef ref,
    CartItem item,
    List<Person> people,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF221510),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final currentCart = ref.read(cartProvider);
            final currentItem = currentCart.items.firstWhere(
              (i) => i.id == item.id,
              orElse: () => item,
            );
            final sharedBy = currentItem.sharedBy;

            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Who is sharing ${currentItem.name}?',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // "Everyone" Option
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFEC4913),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.groups,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      'Everyone',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: sharedBy.length == people.length
                        ? const Icon(
                            Icons.check_circle,
                            color: Color(0xFFEC4913),
                          )
                        : const Icon(Icons.circle_outlined, color: Colors.grey),
                    onTap: () {
                      if (sharedBy.length == people.length) {
                        ref
                            .read(cartProvider.notifier)
                            .updateItemSplit(item.id, []);
                      } else {
                        ref
                            .read(cartProvider.notifier)
                            .updateItemSplit(
                              item.id,
                              people.map((e) => e.id).toList(),
                            );
                      }
                      setSheetState(() {});
                    },
                  ),
                  const Divider(color: Colors.white10),

                  // Individual Toggles
                  Container(
                    constraints: const BoxConstraints(maxHeight: 300),
                    child: ListView(
                      shrinkWrap: true,
                      children: people.map((person) {
                        final isSelected = sharedBy.contains(person.id);
                        return CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            person.name,
                            style: GoogleFonts.plusJakartaSans(
                              color: Colors.white,
                            ),
                          ),
                          secondary: CircleAvatar(
                            backgroundColor: person.color,
                            radius: 16,
                            child: Text(
                              person.name[0],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          value: isSelected,
                          activeColor: const Color(0xFFEC4913),
                          checkColor: Colors.white,
                          side: const BorderSide(color: Colors.grey),
                          onChanged: (val) {
                            List<String> newSharedBy = List.from(sharedBy);
                            if (val == true) {
                              if (!newSharedBy.contains(person.id))
                                newSharedBy.add(person.id);
                            } else {
                              newSharedBy.remove(person.id);
                            }
                            ref
                                .read(cartProvider.notifier)
                                .updateItemSplit(item.id, newSharedBy);
                            setSheetState(() {});
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// Needed imports for dart:ui
// import 'dart:ui' as ui; // Already covered by backdrop filter usage? 
// Actually CustomScrollView and android.graphics usage in logic? 
// 'android.graphics.ImageFilter' is wrong. It should be 'dart:ui'. 
// I will fix this in the code block below.
