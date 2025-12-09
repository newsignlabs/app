
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:myapp/order_summary_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Shopping Cart'),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.8),
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: Colors.transparent,
            ),
          ),
        ),
        actions: const [
          SizedBox(width: 48) // To balance the title
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 24, bottom: 320),
            children: [
              _buildCartItem(
                'Classic T-Shirt',
                'Size: M, Color: Black',
                '\$45.00',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuC3QzP4W8ZXkzFn_30vVJcerLtE6DJY0g2SbboYekgj0K-CVAgML5-B4E6Kxaf2__9xSIyNV1dgcbqr_ZQZ_CBYfKzxRTyyRrsT_7boTAUIgIPhV3ZlGf5tFQ_6cQJ4H1_gSrUuFMWqBl3_qawZtxw1ynHOrv6Gkzr3gE-OaYaZR6I1v-roDy7WVadmhpaSs852pv2TRvm03KcXzAYdG05wWrRBIEQW7-33xvjfffgLFwgR7AQzgRA_aStIrL3yxNsaVU0vptUQuAQ',
                context,
              ),
              const SizedBox(height: 16),
              _buildCartItem(
                'Leather Wallet',
                'Color: Brown',
                '\$30.00',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDO_1UywSrPh_XAoTauphRB1vnpfeXwRFjcLvZ2XK_ZZQzEY4Rd69zW9pjL_4dvCV5-JOaA1hyCpJJT9MzcM-D7s2bAZ9luNZGzE82eRUUUclmCICIP49K2tbUSAI6goAvvgeRladc16kKNSFtamN81zZkpfr7pH67dECfbaDTQPAvhx1jVogvLff2ZwZy9oTiwxXBaalKvZNVEXWLyHGIM4DZeVhX37kCLXO4nbv8vAMeobOaGSsHxHakPQIxBcRx9pqqBZYNW5SY',
                context,
              ),
              const SizedBox(height: 16),
              _buildCartItem(
                'Running Shoes',
                'Size: 10, Color: White',
                '\$85.00',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuA192hh6cALZcSEqVMvUeEqZJRCa8loP3aELuTmr7n3DBVqBy6GOoT2kJrbMkbngartE_hkQhV6pWvq2SPm3LHnVqmZRLnbqS4NnogmSzvu9tat7helz1J4mb5M1IPKNXAnIGeLP3DZ6-_DsvHm5_s8YkpBXpOFj_KVIIgXO4GftELo8i3ch4ZzfI9rTpzawm9JtY4TWPu1o-zdr4srzqoZSyKGowTzMaQhA6cnl9PrrVN0Wabijiyo4I0QmY1K2hnl7n9FNdLj5Dg',
                context,
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildFooter(context, isDarkMode),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(String name, String details, String price, String imageUrl, BuildContext context) {
    final Color destructiveColor = const Color(0xFFDC3545);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800]?.withOpacity(0.5) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80, 
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover
              )
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 80,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: Icon(Icons.close, color: destructiveColor, size: 20),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  Text(details, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(price, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          _buildQuantityButton(context, '-', () {}, isAdd: false),
                          const SizedBox(width: 14),
                          const Text('1', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                          const SizedBox(width: 14),
                          _buildQuantityButton(context, '+', () {}, isAdd: true),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton(BuildContext context, String text, VoidCallback onPressed, {required bool isAdd}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    Color backgroundColor;
    Color textColor = Theme.of(context).primaryColor;

    if (isAdd) {
      backgroundColor = Theme.of(context).primaryColor.withOpacity(0.2);
    } else {
      backgroundColor = isDarkMode ? Colors.grey[700]! : Colors.grey[200]!;
    }

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: textColor, height: 1.1),
        ),
      ),
    );
  }
  
  Widget _buildFooter(BuildContext context, bool isDarkMode) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          padding: const EdgeInsets.all(16).copyWith(top:16, bottom: MediaQuery.of(context).padding.bottom + 16),
          color: isDarkMode ? const Color(0xFF101922).withOpacity(0.9) : const Color(0xFFF6F7F8).withOpacity(0.9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPromoCode(context, isDarkMode),
              const SizedBox(height: 16),
              _buildSummary(context, isDarkMode),
              const SizedBox(height: 16),
              _buildCheckoutButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoCode(BuildContext context, bool isDarkMode) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 48,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Promo Code',
                filled: true,
                fillColor: isDarkMode ? Colors.grey[700] : Colors.white,
                hintStyle: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[500]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: isDarkMode ? Colors.grey[600]! : Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: isDarkMode ? Colors.grey[600]! : Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: isDarkMode ? Colors.grey[200] : Colors.grey[800],
              foregroundColor: isDarkMode ? Colors.grey[800] : Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(horizontal: 24)
            ),
            child: const Text('Apply', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }

  Widget _buildSummary(BuildContext context, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800]?.withOpacity(0.5) : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Subtotal', style: TextStyle(color: Colors.grey[500])),
              Text('\$160.00', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Shipping', style: TextStyle(color: Colors.grey[500])),
              Text('\$5.00', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
          const _DashedDivider(height: 32, thickness: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              Text('\$165.00', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderSummaryPage()));
      },
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        elevation: 8,
        shadowColor: Theme.of(context).primaryColor.withOpacity(0.3),
      ),
      child: const Text('Proceed to Checkout'),
    );
  }
}

class _DashedDivider extends StatelessWidget {
  final double height;
  final double thickness;
  final Color? color;

  const _DashedDivider({this.height = 1, this.thickness = 1, this.color});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: height,
      alignment: Alignment.center,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final boxWidth = constraints.constrainWidth();
          const dashWidth = 4.0;
          final dashHeight = thickness;
          final dashCount = (boxWidth / (2 * dashWidth)).floor();
          return Flex(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            direction: Axis.horizontal,
            children: List.generate(dashCount, (_) {
              return SizedBox(
                width: dashWidth,
                height: dashHeight,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: color ?? (isDarkMode ? Colors.grey[600] : Colors.grey[300])),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
