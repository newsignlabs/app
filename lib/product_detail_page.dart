
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

class ProductDetailPage extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;

  const ProductDetailPage({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : const Color(0xFF1C1C1E);

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF101922) : const Color(0xFFF2F2F7),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.5),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        title: Text("Product Details", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          CircleAvatar(
             backgroundColor: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.5),
            child: IconButton(
              icon: const Icon(Icons.favorite_border, size: 22),
              onPressed: () {},
            ),
          ),
          const SizedBox(width: 8),
           CircleAvatar(
             backgroundColor: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.5),
            child: IconButton(
              icon: const Icon(Icons.ios_share_outlined, size: 22),
              onPressed: () {},
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderImage(),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProductInfo(context),
                      const SizedBox(height: 24),
                      _buildDescription(context),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildRelatedProducts(context),
                const SizedBox(height: 100), // Space for footer
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildFooter(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderImage() {
    return Container(
      height: 350,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        )
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
           Padding(
             padding: const EdgeInsets.only(bottom: 16.0),
             child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) => _buildDot(index == 0)),
              ), 
           ),
        ],
      ),
    );
  }

   Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? Colors.white : Colors.white.withOpacity(0.5),
      ),
    );
  }

  Widget _buildProductInfo(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : const Color(0xFF1C1C1E);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nordic Furniture',
          style: GoogleFonts.workSans(color: Colors.grey[600], fontSize: 14, fontWeight: FontWeight.w500)
        ),
        const SizedBox(height: 8),
        Text(name, style: GoogleFonts.workSans(fontSize: 32, fontWeight: FontWeight.bold, color: textColor, letterSpacing: -1)),
        const SizedBox(height: 12),
        Row(
          children: [
            Row(
              children: List.generate(5, (index) => Icon(index < 4 ? Icons.star : Icons.star_half, color: const Color(0xFFFFCC00), size: 20)),
            ),
            const SizedBox(width: 8),
            Text('4.5', style: GoogleFonts.workSans(fontWeight: FontWeight.w500, color: textColor)),
            const SizedBox(width: 4),
            Text('(120 Reviews)', style: GoogleFonts.workSans(color: Colors.grey[600])),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(price, style: GoogleFonts.workSans(fontSize: 30, fontWeight: FontWeight.bold, color: textColor, letterSpacing: -1)),
            Row(
              children: [
                _buildQuantityButton(context, Icons.remove, () {}),
                const SizedBox(width: 16),
                Text('1', style: GoogleFonts.workSans(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
                const SizedBox(width: 16),
                _buildQuantityButton(context, Icons.add, () {}),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuantityButton(BuildContext context, IconData icon, VoidCallback onPressed) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
        ),
        child: Icon(icon, color: isDarkMode ? Colors.white : Colors.black),
      ),
    );
  }

  Widget _buildDescription(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : const Color(0xFF1C1C1E);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Description', style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            style: GoogleFonts.workSans(color: textColor.withOpacity(0.8), fontSize: 16, height: 1.5),
            children: [
              const TextSpan(
                text: 'A beautifully crafted modern armchair with a minimalist design. Features a solid oak frame and comfortable, durable fabric upholstery. Perfect for any living room or office space. This piece combines comfort with timeless style... ',
              ),
              TextSpan(
                text: 'Read More',
                style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRelatedProducts(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : const Color(0xFF1C1C1E);
    final products = [
      {'name': 'Oak Stool', 'price': '\$89.00', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBtOwHXoCzXI38cthVdfQYUMdBM5-qcAA965T7R8VI6Yw_x3UDft6Wi8riq8QpXZ7GrYDNxTOC1A5ZDQl9OVF_q6dvuYCzCu2Zw4Zs346R9pKN7rTv--h-YIt-OXjsm6Yv3HP7veaxaUCg8f2EraKjld9amjt8EKnikxehx1Keh_9PHxFXyNLjf1v1i-uqAXQJSpPO_E_YVZDv1ynR-rALffLPMQbtBaF2_kJHHu85w6zEgpDA88M0__AGfZenmlGlixfmj3a2JY2M'},
      {'name': 'Arc Floor Lamp', 'price': '\$129.99', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDk_PQ11dj6sVvD93eMwalQXExYjjQ1n_xTU92lsBUtMWlhrJqVhT7208HTTFXwELv9CT2DQZiv30U4C0DPIlaPstOTazEeqYecuy6HwZU5T34uBSnlUq6HpkmZHFwnKoMQwMqp56AVzJEh_6nyzhq-Tqhi-BJyjVsDASjeJJDIQ91eGUUgB3AlkAftNwUQ6CnSVEWDtLnVzHtnqkxLFKQqp6rJT6GFIyqdMAU6eM2BWxX8x6AboJFhuulItESpsjFE_fSm1HXqvMM'},
      {'name': 'Linen Sofa', 'price': '\$799.00', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCjKXRrYIPaDlCLQHD9d3axESAJTZjw-VhXetCDbYCSiVDfIjO768KTQse9J25p1DgSCbO-b7NFEmXaSR310pmEaexocXM4RxWfet9ehnMjVjG9oTeLkkxIcL97qh0w5Mw3k9isWH4_OqfB9l9KX8naUcCnBptIXhAiANrer9G_0Gz7I62lYXc511i9wal_7lCf50639MquXdGLu6Lw0zTXT1KDzRXNcTGO9ugxS7AiBqTVvMiSJ4f3-6w4ADtWpNQjIx2Ku6FeZVw'},
      {'name': 'Coffee Table', 'price': '\$199.50', 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCAbwOSj4nBqnwtpQvDgaAzkPwV-UgamhX30jPw1qNM4SHRm2eZMJqgC_08eeffIPZlL8mQQfkpEZLmypzV4G16W0792Y9yC7ztm22DKz7eTB56DJX5oj9pQfP4zuorCWO9UodFpXyT9rnK4w5dFFA6CgzlNozBjAFYv5sHcfdMwmHaR_mNyXHBtpPPWkPgmNA0G4QTy_qzVmZ58aivwgZ4FDL6BeD8vSqp6V6djXkavcQj4RjsiJHXMj-Gov27UBBwLg3Q2kf1Iq8'},
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('Related Products', style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(products[index]['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(products[index]['name']!, style: GoogleFonts.workSans(fontWeight: FontWeight.w600, color: textColor), overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text(products[index]['price']!, style: GoogleFonts.workSans(color: Colors.grey[600])),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(16).copyWith(bottom: MediaQuery.of(context).padding.bottom + 16),
          decoration: BoxDecoration(
            color: isDarkMode ? const Color(0xFF101922).withOpacity(0.8) : const Color(0xFFF2F2F7).withOpacity(0.8),
            border: Border(top: BorderSide(color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!))
          ),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              textStyle: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            child: const Text('Add to Cart'),
          ),
        ),
      ),
    );
  }
}
