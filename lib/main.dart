import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF Pro Display',
        scaffoldBackgroundColor: const Color(0xFFFAF8F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8756A),
        ),
      ),
      home: kIsWeb ? const MobileFrame() : const MainNavigation(),
    );
  }
}

// ─────────────────────────────────────────────
// MOBILE FRAME WRAPPER (Web only)
// ─────────────────────────────────────────────
class MobileFrame extends StatelessWidget {
  const MobileFrame({super.key});

  @override
  Widget build(BuildContext context) {
    const double phoneW = 390;
    const double phoneH = 844;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: Center(
        child: Container(
          width: phoneW + 24,
          height: phoneH + 50,
          decoration: BoxDecoration(
            color: const Color(0xFF0D0D1A),
            borderRadius: BorderRadius.circular(52),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.6),
                blurRadius: 60,
                spreadRadius: 10,
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.05),
                blurRadius: 1,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Phone border highlight
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(52),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                    width: 1.5,
                  ),
                ),
              ),
              // Screen content
              Positioned(
                left: 12,
                right: 12,
                top: 25,
                bottom: 25,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(42),
                  child: const _AppContent(),
                ),
              ),
              // Dynamic island
              Positioned(
                top: 34,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 120,
                    height: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D0D1A),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              // Home indicator
              Positioned(
                bottom: 12,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 120,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
              // Left buttons
              Positioned(left: -2, top: 120, child: _SideButton(height: 36)),
              Positioned(left: -2, top: 170, child: _SideButton(height: 60)),
              Positioned(left: -2, top: 244, child: _SideButton(height: 60)),
              // Power button
              Positioned(right: -2, top: 170, child: _SideButton(height: 80)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SideButton extends StatelessWidget {
  final double height;
  const _SideButton({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A3E),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _AppContent extends StatefulWidget {
  const _AppContent();

  @override
  State<_AppContent> createState() => _AppContentState();
}

class _AppContentState extends State<_AppContent> {
  int _currentIndex = 0;

  void goToCart() => setState(() => _currentIndex = 2);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onGoToCart: goToCart),
      const SizedBox(),
      const CartScreen(),
      const SizedBox(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MAIN NAVIGATION
// ─────────────────────────────────────────────
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  void goToCart() => setState(() => _currentIndex = 2);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onGoToCart: goToCart),
      const SizedBox(), // Location placeholder
      const CartScreen(),
      const SizedBox(), // Me placeholder
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavItem(
                  icon: Icons.location_on_outlined,
                  label: 'Location',
                  index: 0,
                  currentIndex: currentIndex,
                  onTap: onTap),
              _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  index: 1,
                  currentIndex: currentIndex,
                  onTap: onTap,
                  isHome: true),
              _NavItem(
                  icon: Icons.shopping_bag_outlined,
                  label: 'My Cart',
                  index: 2,
                  currentIndex: currentIndex,
                  onTap: onTap,
                  badge: 4),
              _NavItem(
                  icon: Icons.person_outline_rounded,
                  label: 'Me',
                  index: 3,
                  currentIndex: currentIndex,
                  onTap: onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isHome;
  final int? badge;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
    this.isHome = false,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected =
        (isHome && currentIndex == 1) || (!isHome && currentIndex == index);
    final color =
        isSelected ? const Color(0xFFE8756A) : const Color(0xFFBBB8B2);

    return GestureDetector(
      onTap: () => onTap(isHome ? 1 : index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(icon, color: color, size: 26),
              if (badge != null)
                Positioned(
                  top: -4,
                  right: -6,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8756A),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$badge',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 1 – HOME
// ─────────────────────────────────────────────
class HomeScreen extends StatelessWidget {
  final VoidCallback onGoToCart;
  const HomeScreen({super.key, required this.onGoToCart});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Header
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFE8756A).withValues(alpha: 0.15),
                    image: const DecorationImage(
                      image: NetworkImage('https://i.pravatar.cc/150?img=3'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome back, Pin!',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2D2A26))),
                    Text('How Hungry are you?',
                        style:
                            TextStyle(fontSize: 13, color: Color(0xFF9A9692))),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 18),
            // Search bar
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10)
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  const Icon(Icons.search, color: Color(0xFFBBB8B2), size: 20),
                  const SizedBox(width: 8),
                  const Expanded(
                      child: Text('Search...',
                          style: TextStyle(
                              color: Color(0xFFBBB8B2), fontSize: 14))),
                  Container(
                    margin: const EdgeInsets.all(6),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8756A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.tune_rounded,
                        color: Colors.white, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Today's Menu
            const Text("Today's Menu",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2D2A26))),
            const SizedBox(height: 14),
            // Banner
            Container(
              height: 110,
              decoration: BoxDecoration(
                color: const Color(0xFF6BAF8D),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 20,
                    top: 22,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Free Donut!',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white)),
                        SizedBox(height: 4),
                        Text('For orders over \$20',
                            style:
                                TextStyle(fontSize: 12, color: Colors.white70)),
                      ],
                    ),
                  ),
                  Positioned(
                    right: -10,
                    top: -10,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5A5BE),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    top: 5,
                    child: const Text('🍩', style: TextStyle(fontSize: 70)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // Categories
            Row(
              children: [
                _CategoryCard(
                    emoji: '🍔',
                    label: 'Burgers',
                    color: const Color(0xFFFFF0D6)),
                const SizedBox(width: 10),
                _CategoryCard(
                    emoji: '🍟',
                    label: 'Fries',
                    color: const Color(0xFFFFE0E0)),
                const SizedBox(width: 10),
                _CategoryCard(
                    emoji: '🥤',
                    label: 'Drinks',
                    color: const Color(0xFFD6F0F0)),
              ],
            ),
            const SizedBox(height: 24),
            // Best Offers
            Row(
              children: const [
                Text('Best Offers',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D2A26))),
                SizedBox(width: 6),
                Text('💕', style: TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 12),
            _OfferCard(
              emoji: '🌭',
              name: 'Frenchdog',
              desc: 'Tasty&Spicy 🌶️🌶️🌶️',
              price: '\$5.49',
              color: const Color(0xFFFFF0D6),
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ProductScreen(onAddToCart: onGoToCart))),
            ),
            const SizedBox(height: 10),
            _OfferCard(
              emoji: '🍔',
              name: 'Mr. Cheezy',
              desc: 'Classic Taste 🧀',
              price: '\$5.89',
              color: const Color(0xFFFFE4E1),
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ProductScreen(onAddToCart: onGoToCart))),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String emoji, label;
  final Color color;
  const _CategoryCard(
      {required this.emoji, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 85,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 4),
            Text(label,
                style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D2A26))),
          ],
        ),
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  final String emoji, name, desc, price;
  final Color color;
  final VoidCallback onTap;
  const _OfferCard(
      {required this.emoji,
      required this.name,
      required this.desc,
      required this.price,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.04), blurRadius: 10)
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(14)),
              child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 32))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2D2A26))),
                  const SizedBox(height: 3),
                  Text(desc,
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF9A9692))),
                ],
              ),
            ),
            Text(price,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFE8756A))),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 2 – PRODUCT DETAIL
// ─────────────────────────────────────────────
class ProductScreen extends StatefulWidget {
  final VoidCallback onAddToCart;
  const ProductScreen({super.key, required this.onAddToCart});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int qty = 5;
  String selectedFlavor = 'Cheddar';

  final flavors = [
    {'name': 'Cheddar', 'price': '+\$0.79', 'emoji': '🧀'},
    {'name': 'Bacon', 'price': '+\$0.59', 'emoji': '🥓'},
    {'name': 'Onion', 'price': '+\$0.29', 'emoji': '🧅'},
  ];

  double get total =>
      (5.89 +
          (selectedFlavor == 'Cheddar'
              ? 0.79
              : selectedFlavor == 'Bacon'
                  ? 0.59
                  : 0.29)) *
      qty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F5),
      body: Column(
        children: [
          // Top image area
          Container(
            height: 320,
            decoration: const BoxDecoration(
              color: Color(0xFFEE8B82),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Stack(
              children: [
                // Back button
                Positioned(
                  top: 52,
                  left: 20,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.3),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back_ios_new,
                          color: Colors.white, size: 18),
                    ),
                  ),
                ),
                // Close
                Positioned(
                  top: 52,
                  right: 20,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child:
                        const Icon(Icons.close, color: Colors.white, size: 18),
                  ),
                ),
                // Title + tags
                Positioned(
                  top: 100,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Mr. Cheezy',
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Colors.white)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.5)),
                        ),
                        child: const Text('Classic Taste',
                            style:
                                TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6BAF8D),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('Bestseller',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
                // Burger emoji
                const Positioned(
                  right: 20,
                  bottom: 10,
                  child: Text('🍔', style: TextStyle(fontSize: 130)),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Add More Flavor
                  Row(
                    children: const [
                      Text('Add More Flavor ',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2D2A26))),
                      Text('😍', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: flavors.map((f) {
                      final selected = selectedFlavor == f['name'];
                      return Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => selectedFlavor = f['name']!),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFFFE4E1)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: selected
                                    ? const Color(0xFFE8756A)
                                    : Colors.transparent,
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 8)
                              ],
                            ),
                            child: Column(
                              children: [
                                Text(f['emoji']!,
                                    style: const TextStyle(fontSize: 30)),
                                const SizedBox(height: 4),
                                Text(f['name']!,
                                    style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                                Text(f['price']!,
                                    style: const TextStyle(
                                        fontSize: 10,
                                        color: Color(0xFF9A9692))),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),
                  // Nutrition
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Nutrition facts',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2D2A26))),
                      Text('650 Cal',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFE8756A))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _NutritionItem(
                          value: '35 g', label: 'Total Fat (45% DV)'),
                      _NutritionItem(
                          value: '43 g', label: 'Total Carbs (16% DV)'),
                      _NutritionItem(value: '36 g', label: 'Protein'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom bar
          Container(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, -4))
              ],
            ),
            child: Row(
              children: [
                // Qty
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F3F0),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      _QtyBtn(
                          icon: Icons.remove,
                          onTap: () {
                            if (qty > 1) setState(() => qty--);
                          }),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text('$qty',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                      _QtyBtn(
                          icon: Icons.add, onTap: () => setState(() => qty++)),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                // Add to cart
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      widget.onAddToCart();
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 54,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8756A),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Add to Cart',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700)),
                          const SizedBox(width: 8),
                          Text('\$${total.toStringAsFixed(2)}',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)
          ],
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF2D2A26)),
      ),
    );
  }
}

class _NutritionItem extends StatelessWidget {
  final String value, label;
  const _NutritionItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2D2A26))),
          Text(label,
              style: const TextStyle(fontSize: 10, color: Color(0xFF9A9692))),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 3 – CART
// ─────────────────────────────────────────────
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> items = [
    {'name': 'Mr.Cheezy', 'price': 5.89, 'qty': 5, 'emoji': '🍔'},
    {'name': 'Fries M', 'price': 3.29, 'qty': 3, 'emoji': '🍟'},
    {'name': 'Vanilla Ice', 'price': 6.99, 'qty': 4, 'emoji': '🍦'},
    {'name': 'Americano L', 'price': 1.99, 'qty': 10, 'emoji': '☕'},
  ];

  double get total => items.fold(0, (sum, i) => sum + i['price'] * i['qty']);

  void updateQty(int index, int delta) {
    setState(() {
      items[index]['qty'] = (items[index]['qty'] + delta).clamp(0, 99);
      if (items[index]['qty'] == 0) items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('My Cart',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2D2A26))),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE4E1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close,
                      size: 18, color: Color(0xFFE8756A)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Progress steps
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                _StepDot(label: 'My Order', number: '1', active: true),
                _StepLine(active: false),
                _StepDot(label: 'Details', number: '2', active: false),
                _StepLine(active: false),
                _StepDot(label: 'Payment', number: '3', active: false),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Order',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2D2A26))),
                      TextButton(
                        onPressed: () => setState(() => items.clear()),
                        child: const Text('Clear all',
                            style: TextStyle(
                                color: Color(0xFFE8756A),
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...List.generate(
                      items.length,
                      (i) => _CartItem(
                            item: items[i],
                            onIncrement: () => updateQty(i, 1),
                            onDecrement: () => updateQty(i, -1),
                          )),
                  const SizedBox(height: 20),

                  // Don't Forget
                  Row(
                    children: const [
                      Text("Don't Forget ",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2D2A26))),
                      Text('🤤', style: TextStyle(fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _SuggestCard(
                      emoji: '🧃', name: 'Orange Juice', price: '\$2.49'),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),

          // Next Step button
          Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFFE8756A).withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 24),
                  child: Text('Next Step',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700)),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  final String label, number;
  final bool active;
  const _StepDot(
      {required this.label, required this.number, required this.active});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? const Color(0xFFE8756A) : const Color(0xFFE8E5E0),
          ),
          child: Center(
            child: Text(number,
                style: TextStyle(
                    color: active ? Colors.white : const Color(0xFFBBB8B2),
                    fontSize: 12,
                    fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                fontSize: 10,
                color: active
                    ? const Color(0xFFE8756A)
                    : const Color(0xFFBBB8B2))),
      ],
    );
  }
}

class _StepLine extends StatelessWidget {
  final bool active;
  const _StepLine({required this.active});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 18),
        color: active ? const Color(0xFFE8756A) : const Color(0xFFE8E5E0),
      ),
    );
  }
}

class _CartItem extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onIncrement, onDecrement;
  const _CartItem(
      {required this.item,
      required this.onIncrement,
      required this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0D6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
                child:
                    Text(item['emoji'], style: const TextStyle(fontSize: 26))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'],
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D2A26))),
                Text('\$${item['price'].toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFE8756A),
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: onDecrement,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F3F0),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.remove,
                      size: 14, color: Color(0xFF2D2A26)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text('${item['qty']}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14)),
              ),
              GestureDetector(
                onTap: onIncrement,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8756A),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, size: 14, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SuggestCard extends StatelessWidget {
  final String emoji, name, price;
  const _SuggestCard(
      {required this.emoji, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
                color: const Color(0xFFFFF9E0),
                borderRadius: BorderRadius.circular(12)),
            child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 26))),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: Text(name,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w700))),
          Text(price,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFE8756A))),
          const SizedBox(width: 10),
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
                color: Color(0xFFE8756A), shape: BoxShape.circle),
            child: const Icon(Icons.add, size: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
