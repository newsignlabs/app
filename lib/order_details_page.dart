
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderDetailsPage extends StatelessWidget {
  final String orderId;
  final String date;
  final String price;
  final String status;

  const OrderDetailsPage({
    super.key,
    required this.orderId,
    required this.date,
    required this.price,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDarkMode ? const Color(0xFF1C2A38) : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.grey[900];
    final secondaryTextColor = isDarkMode ? Colors.grey[400] : Colors.grey[500];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Order Details', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: textColor)),
        centerTitle: true,
        actions: [const SizedBox(width: 48)],
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Container(
                color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.grey[200],
                height: 1.0, 
            ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(context, cardColor, textColor, secondaryTextColor),
            const SizedBox(height: 24),
            _buildDeliveryTracker(context, cardColor, textColor, secondaryTextColor),
            const SizedBox(height: 24),
            _buildInfoCard(context, cardColor, textColor, secondaryTextColor, Icons.home_outlined, 'Shipping Address', 'Jane Doe\n123 Tech Lane\nSan Francisco, CA 94107'),
            const SizedBox(height: 16),
            _buildInfoCard(context, cardColor, textColor, secondaryTextColor, Icons.credit_card, 'Payment Method', 'Visa ending in •••• 1234'),
            const SizedBox(height: 24),
            Text('Items Ordered', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 12),
            _buildItemsList(context, cardColor, textColor, secondaryTextColor),
          ],
        ),
      ),
       bottomNavigationBar: _buildActionButtons(context, isDarkMode),
    );
  }

  Widget _buildHeaderCard(BuildContext context, Color cardColor, Color? textColor, Color? secondaryTextColor) {
    final statusInfo = _getStatusInfo(status);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order #', style: GoogleFonts.inter(color: secondaryTextColor, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(orderId, style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w500)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusInfo['color']!.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(statusInfo['icon'], color: statusInfo['color'], size: 16),
                    const SizedBox(width: 6),
                    Text(
                      status,
                      style: GoogleFonts.inter(color: statusInfo['color'], fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
               Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Date Placed', style: GoogleFonts.inter(color: secondaryTextColor, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(date, style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w500)),
                ],
              ),
              Column(
                 crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Total Paid', style: GoogleFonts.inter(color: secondaryTextColor, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(price, style: GoogleFonts.inter(color: textColor, fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryTracker(BuildContext context, Color cardColor, Color? textColor, Color? secondaryTextColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text('Delivery', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
           const SizedBox(height: 16),
          _buildTimelineStep(context, 'Order Placed', 'Oct 24, 11:30 AM', textColor, secondaryTextColor, isFirst: true),
          _buildTimelineStep(context, 'Shipped', 'Oct 25, 09:00 AM', textColor, secondaryTextColor),
          _buildTimelineStep(context, 'Out for Delivery', 'Oct 26, 08:15 AM', textColor, secondaryTextColor),
          _buildTimelineStep(context, 'Delivered', 'Oct 26, 01:45 PM', textColor, secondaryTextColor, isLast: true),
          const SizedBox(height: 16),
           SizedBox(
            width: double.infinity,
             child: ElevatedButton.icon(
               onPressed: (){},
               icon: const Icon(Icons.local_shipping_outlined, size: 20),
               label: const Text('Track Delivery'),
               style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor.withOpacity(0.2),
                foregroundColor: Theme.of(context).primaryColor,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 16)
               ),
                     ),
           ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep(BuildContext context, String title, String subtitle, Color? textColor, Color? secondaryTextColor, {bool isFirst = false, bool isLast = false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              if (!isFirst) Container(width: 1, height: 4, color: Theme.of(context).primaryColor),
              Icon(Icons.check_circle, color: Theme.of(context).primaryColor, size: 24),
              if (!isLast) Expanded(child: Container(width: 1, color: Theme.of(context).primaryColor)),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: textColor)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: GoogleFonts.inter(color: secondaryTextColor, fontSize: 14)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoCard(BuildContext context, Color cardColor, Color? textColor, Color? secondaryTextColor, IconData icon, String title, String subtitle) {
    return Container(
       padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: secondaryTextColor, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
                const SizedBox(height: 4),
                Text(subtitle, style: GoogleFonts.inter(color: secondaryTextColor, fontSize: 14, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsList(BuildContext context, Color cardColor, Color? textColor, Color? secondaryTextColor) {
    return Container(
       decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Column(
        children: [
          _buildOrderedItem(
            'AeroGlide X1 Runners',
            'Qty: 1',
            '\$129.50',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDEWE2KFriAWHDb5jVZUKxYGptULmBoiMiCIEPyWjZHjmrBvu7BPDy1varoxfk64SVWjkSxGaZmQoUe6moARzVOcPrUfNoHYGspXWhUFspJD7eTmRF0lciX8OedUKBc4591XWpO4WY4_F100cS9aAgMXlV1UAfg5Dev_87jObVnuwrr7OO6xG-dsx7g5a1Cna632Ja_70fnPy_nYpe4xqtzvlSJKk_oBi6gDKN6emsfiVV2G_1UVU4sfQuB3hlpDK6RYU47yLJDP5Q',
            textColor,
            secondaryTextColor,
          ),
           Divider(height: 1, color: Theme.of(context).dividerColor.withOpacity(0.5)),
          _buildOrderedItem(
            'NoiseFree Wireless Buds',
            'Qty: 2 x \$12.50',
            '\$25.00',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDluvyy4vlw_LzU0zGH5Xl4ICS3xp23FFO03ROcPX-IKTm6MoxHZ7j28hlLqfY1QPm9ZplTopjvD-qj0-3X5dwot0tC32-D69NM1SsGLUAbjyzufMzTcLe1taFkYR1c6std3bloWCr1fx9dTgbS0DJYLPuNK_7Ojr7gvz4wGy081wDFuiCIzI1QHcO1RvabxwPkXInygTwjqAUzlTYrMnWYn0kO4W46zE3yrwe1xFqiofjabtNQWiA1lWtjP6HscrKo7pl0ScP1wz0',
            textColor,
            secondaryTextColor,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderedItem(String name, String qty, String price, String imageUrl, Color? textColor, Color? secondaryTextColor) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(imageUrl, width: 80, height: 80, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: textColor)),
                const SizedBox(height: 4),
                Text(qty, style: GoogleFonts.inter(color: secondaryTextColor, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(price, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: textColor, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, bool isDarkMode) {
     final buttonColor = isDarkMode ? const Color(0xFF1C2A38) : Colors.grey[200];
     final buttonTextColor = isDarkMode ? Colors.white : Colors.grey[800];

    return Container(
      padding: const EdgeInsets.all(16).copyWith(bottom: MediaQuery.of(context).padding.bottom + 16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.grey[200]!)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                 textStyle: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              child: const Text('Request Return/Refund'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: buttonTextColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                 textStyle: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
                 elevation: 0,
              ),
              child: const Text('Contact Support'),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getStatusInfo(String status) {
    switch (status) {
      case 'Delivered':
        return {'color': Colors.green[500]!, 'icon': Icons.check_circle};
      case 'Pending':
        return {'color': Colors.orange[500]!, 'icon': Icons.pending};
      case 'Cancelled':
        return {'color': Colors.red[500]!, 'icon': Icons.cancel};
      default:
        return {'color': Colors.grey[500]!, 'icon': Icons.help_outline};
    }
  }
}
