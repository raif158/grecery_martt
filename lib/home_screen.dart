import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';
import 'cart_bloc.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildShopTab(context),
      const Center(child: Text("Explore")),
      const CartScreen(),
      const Center(child: Text("Favourite")),
      const Center(child: Text("Account")),
    ];

    return Scaffold(
      body: SafeArea(child: screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Shop'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favourite'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }

  Widget _buildShopTab(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final screenHeight = MediaQuery.of(context).size.height;
        final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leadingWidth: 0,
            titleSpacing: 0,
            toolbarHeight: screenHeight * (isLandscape ? 0.1 : 0.07),
            title: Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Icon(Icons.card_travel, size: screenWidth * 0.06),
                  ),
                  IconButton(
                    icon: Icon(Icons.logout, color: Colors.grey[700], size: screenWidth * 0.06),
                    onPressed: () {
                      context.read<AuthBloc>().add(SignOutRequested());
                    },
                  ),
                ],
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location Widget
                  Padding(
                    padding: EdgeInsets.only(left: screenWidth * 0.3),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on, color: Colors.green, size: screenWidth * 0.06),
                        SizedBox(width: screenWidth * 0.01),
                        Flexible(
                          child: Text(
                            "Dhaka, Banassre",
                            style: TextStyle(
                              fontSize: screenWidth * 0.04,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // Search Bar
                  Container(
                    height: screenHeight * 0.06,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                        hintText: "Search Store",
                        hintStyle: TextStyle(fontSize: screenWidth * 0.04),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: screenHeight * 0.015),
                      ),
                      style: TextStyle(fontSize: screenWidth * 0.04),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  // Banner
                  Container(
                    width: double.infinity,
                    height: screenHeight * (isLandscape ? 0.25 : 0.18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF53B175),
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: NetworkImage('https://picsum.photos/600/200?random=2'),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.black.withOpacity(0.3),
                          BlendMode.darken,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(screenWidth * 0.04),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Fresh Vegetables",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: screenWidth * (isLandscape ? 0.05 : 0.06),
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "Get Up To 40% OFF",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: screenWidth * (isLandscape ? 0.03 : 0.035),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  _buildSection(context, screenHeight, screenWidth, "Exclusive Offer", [
                    ['Organic Bananas', '7pcs, Priceg', '\$4.89', 'https://picsum.photos/200/200?random=3'],
                    ['Red Apple', '1kg, Priceg', '\$4.89', 'https://picsum.photos/200/200?random=4'],
                    ['Bell Pepper Red', '1kg, Priceg', '\$3.50', 'https://picsum.photos/200/200?random=5'],
                  ]),
                  SizedBox(height: screenHeight * 0.03),

                  _buildSection(context, screenHeight, screenWidth, "Best Selling", [
                    ['Ginger', '250g, Priceg', '\$2.20', 'https://picsum.photos/200/200?random=6'],
                    ['Broccoli', '500g, Priceg', '\$3.00', 'https://picsum.photos/200/200?random=7'],
                    ['Carrots', '1kg, Priceg', '\$1.80', 'https://picsum.photos/200/200?random=8'],
                  ]),
                  SizedBox(height: screenHeight * 0.03),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSection(BuildContext context, double screenHeight, double screenWidth,
      String title, List<List<String>> items) {
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: screenWidth * (isLandscape ? 0.045 : 0.055),
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "See all",
                style: TextStyle(color: Colors.green, fontSize: screenWidth * 0.04),
              ),
            ),
          ],
        ),
        SizedBox(height: screenHeight * 0.02),
        SizedBox(
          height: screenHeight * (isLandscape ? 0.35 : 0.28),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => SizedBox(width: screenWidth * 0.04),
            itemBuilder: (context, index) {
              final item = items[index];
              return ConstrainedBox(
                constraints: BoxConstraints(maxWidth: screenWidth * 0.4),
                child: _buildProductCard(context, item[0], item[1], item[2], item[3]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(
      BuildContext context, String name, String quantity, String price, String imageUrl) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Container(
      width: screenWidth * 0.4,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Image.network(
                imageUrl,
                height: screenHeight * (isLandscape ? 0.12 : 0.1),
                width: screenWidth * 0.3,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error, size: screenWidth * 0.06),
              ),
            ),
            SizedBox(height: screenHeight * 0.01),
            Flexible(
              child: Text(
                name,
                style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            Flexible(
              child: Text(
                quantity,
                style: TextStyle(fontSize: screenWidth * 0.035, color: Colors.grey),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    price,
                    style: TextStyle(
                      fontSize: screenWidth * 0.045,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  width: screenWidth * 0.12,
                  height: screenWidth * 0.12,
                  decoration: BoxDecoration(
                    color: const Color(0xFF53B175),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.add, color: Colors.white, size: screenWidth * 0.06),
                    onPressed: () {
                      final cartItem = CartItem(
                        name: name,
                        imageUrl: imageUrl,
                        price: double.parse(price.replaceAll(RegExp(r'[^0-9.]'), '')),
                      );
                      context.read<CartBloc>().add(AddToCart(cartItem));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$name added to cart')),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}