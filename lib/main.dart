
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/cart_page.dart';
import 'package:myapp/orders_page.dart';
import 'package:myapp/product_detail_page.dart';
import 'package:myapp/profile_page.dart';
import 'package:myapp/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primarySeedColor = Color(0xFF137FEC);

    final TextTheme appTextTheme = TextTheme(
      displayLarge: GoogleFonts.workSans(fontSize: 57, fontWeight: FontWeight.bold),
      titleLarge: GoogleFonts.workSans(fontSize: 22, fontWeight: FontWeight.w500),
      bodyMedium: GoogleFonts.workSans(fontSize: 14),
      labelLarge: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold),
    );

    final ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      primaryColor: primarySeedColor,
      scaffoldBackgroundColor: const Color(0xFFF6F7F8),
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.light,
        background: const Color(0xFFF6F7F8),
      ),
      textTheme: appTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFFF6F7F8),
        foregroundColor: Colors.black,
        elevation: 0,
        titleTextStyle: GoogleFonts.workSans(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: primarySeedColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );

    final ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      primaryColor: primarySeedColor,
      scaffoldBackgroundColor: const Color(0xFF101922),
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.dark,
        background: const Color(0xFF101922),
      ),
      textTheme: appTextTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF101922),
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.workSans(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
      ),
       elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: primarySeedColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );

    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeProvider.themeMode,
          home: const MyHomePage(),
          routes: {
            '/cart': (context) => const CartPage(),
            '/profile': (context) => const ProfilePage(),
            '/orders': (context) => const OrdersPage(),
          },
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    if (index == 2) {
      Navigator.pushNamed(context, '/cart');
    } else if (index == 3) {
       Navigator.pushNamed(context, '/orders');
    } else if (index == 4) {
      Navigator.pushNamed(context, '/profile');
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.person_outline, size: 28),
          onPressed: () => Navigator.pushNamed(context, '/profile'),
        ),
        title: const Text('Shop'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, size: 28),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => themeProvider.toggleTheme(),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildSearch(),
              const SizedBox(height: 20),
              _buildCategories(),
              const SizedBox(height: 20),
              _buildProductGrid(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  Widget _buildSearch() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search for products & services',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.brightness == Brightness.light ? Colors.white : Colors.grey[800],
      ),
    );
  }

  Widget _buildCategories() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildCategoryChip('All', isSelected: true),
          _buildCategoryChip('Electronics'),
          _buildCategoryChip('Clothing'),
          _buildCategoryChip('Home Goods'),
          _buildCategoryChip('Gadgets'),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, {bool isSelected = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {},
        backgroundColor: Theme.of(context).colorScheme.brightness == Brightness.light ? Colors.white : Colors.grey[800],
        selectedColor: Theme.of(context).primaryColor,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide.none,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
    );
  }

  Widget _buildProductGrid() {
    final List<Map<String, String>> products = [
      {'name': 'Modern Armchair', 'price': '\$299.99', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuC6Ld8-qjy7g9bqJDLDIG9IiPvZ6K9bmARVAzIwz40nh8obVCiXPNfMlG2NmxU6hpkZQqhvfApC-_lyf6yc-zjMbMnndUkFNztxZiue3-CSigC2DGAthCt-SBviP-p-4ACLCTOIUYfaHUX8tJ2jaZ5irdTHgbAz0tmDIXh331E1WnRMmZfpy6Z6pazjvD4Sx1dfKZkyAu1C9HXI5ZKQtSusH40a3uRvP_E10SL9qsK4JOJ1MxesI_rg19hmqNzEyzLJNj_dG8RdR5w'},
      {'name': 'Vintage Camera', 'price': '\$150.00', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAEt-EzOJ9LiTEWCYCF_faXSzv9XsFe3j7Z910EAtJ0gGAx6DOGtlbubypauj9D3-uISirfKM6uqP8IL4664ZuDyx7YdMri0D39_HIsn1TBERsKbniWaO0eSkgs-lp5jgNzBlJHUTUXiWzQAOBFgdRYTSr9WOjbpxhdxf57d5_a5I_r_-CvfhvctAp1g4Qwxa0anTD3eP5Csfxsa7yNO4cNerByAlAlclBViPwZWmVslUpds9Zu2QHq5w_qDo1kveYiIBOGK_ufyUU'},
      {'name': 'Smart Watch', 'price': '\$249.00', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAMGLQ9bpa7by4pWkljfvZOfECTdupzx7jAFsLR5XfOvJZKhrfl9w_m_a91nBLQ-676J4lpybzo-N1WWQ7DcHuHg4m1MW8NcIHmb5u4_PK3phPZvHOOy94Q2_VLIzWNrWBqnvJNWpBrsj-rj40BaBAMrAXubPPlEnO9AHNNYRqS4ZtKFVYN1np3WrYyQX18cotWnZOdRnzTWkAAxN6NCjKVIz6s8CWP1bNxl5MgJul4025btIgeVh9I3i_ojdNZa8_CYHVEgqw8Jv8'},
      {'name': 'Leather Backpack', 'price': '\$89.99', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBpKX5f3kY_lx3RSIeM2mohFgmcajSwdOYrFtzD6691fk3U692YdLvvD1I7MJSPlNn1PZLDmixQVcCK9chG2oUIvwTfoww-_QSQHg9YcT3-5QdKl2yoZx9hzQbU7gbvf8551u4HTbsDyjK2kXfx-3zkQP1u_3Whb3eck7Cnjv4AUDx4Itv-oiCcNANB-z6lRVRQJCf0dBJ11PAf7pi4etgyPQRgWRVgz_QXhOVlUveOIN9xJXQx01rNbzldCUasm_mT8cnpRZ88yWI'},
      {'name': 'Wireless Headphones', 'price': '\$199.99', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuARS5v7vV81AnHF5g3ekH1UlaoKHSA3T1ImJbrVXDLTgLf1H910NY1UCm6wVz2pzHfkFdE2eDNDcM3j3fShe_ksktNNCVWdAzwr30RUzILr1V3BkgU3A9sYX72Rq8J9rNOt3Aq5T6-94vfi13daZRwyA20GYej5uh_uUKZSgOcnYNgcpngsw8AX-CL0AkGvqLlMbCYK1TF0GmkYMeskikVfLWY2v10eN2Q8q6MN51T9UuFOum0KeOPL_HBM9qA7th9Kbuj8_P3S8Y0'},
      {'name': 'Ceramic Vase', 'price': '\$45.00', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuD7z23ruo6A_UvNcJuog_7qY9ePrLjowlAMZYMwdvXt2LC4nxe1lfxqM6eQ4V0zff_5IfuoNTm16qPmHq7EQHD9YnINUL4Ey1wVROE9-xsvK84xW_O0XlZn8A9fCT0bfhTMb8pDsknABF_CEQVlBgLdDjXl7FMfOq3F9yXOrCwgVg7nzMyd7uQgngpksERsMi2RL6thQi5zNqIuJQB_i90GENXH5yKf7kltYo8n0tYkwdTfePj06kggkdDq12SgTiINoBqjCcK8y-o'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailPage(
                  name: products[index]['name']!,
                  price: products[index]['price']!,
                  imageUrl: products[index]['image']!,
                ),
              ),
            );
          },
          child: _buildProductCard(
            products[index]['name']!,
            products[index]['price']!,
            products[index]['image']!,
          ),
        );
      },
    );
  }

  Widget _buildProductCard(String name, String price, String imageUrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                ),
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              Text(price, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),
            ],
          ),
        ),
      ],
    );
  }
}
