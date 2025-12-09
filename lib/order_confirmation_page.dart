
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : const Color(0xFF1C1C1E);
    final Color secondaryTextColor = isDarkMode ? Colors.grey[400]! : Colors.grey[600]!;
    final Color cardBackgroundColor = isDarkMode ? const Color(0xFF1C2A38) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
        title: Text('Confirmation', style: GoogleFonts.workSans(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: const [SizedBox(width: 48)],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 48),
                  _buildSuccessIcon(context),
                  const SizedBox(height: 32),
                  _buildInfoTexts(textColor, secondaryTextColor),
                  const SizedBox(height: 32),
                  _buildOrderDetailsCard(context, cardBackgroundColor, secondaryTextColor, textColor),
                ],
              ),
            ),
          ),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildSuccessIcon(BuildContext context) {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check_circle,
        color: Theme.of(context).primaryColor,
        size: 60,
      ),
    );
  }

  Widget _buildInfoTexts(Color textColor, Color secondaryTextColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Text(
            'Your Order is Confirmed!',
            textAlign: TextAlign.center,
            style: GoogleFonts.workSans(fontSize: 32, fontWeight: FontWeight.bold, color: textColor, height: 1.2),
          ),
          const SizedBox(height: 12),
          Text(
            'Thank you for your purchase! We\'ve received your order and are getting it ready.',
            textAlign: TextAlign.center,
            style: GoogleFonts.workSans(fontSize: 16, color: secondaryTextColor, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetailsCard(BuildContext context, Color cardBackgroundColor, Color secondaryTextColor, Color textColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          _buildDetailRow('Order Number', '#123-4567890', secondaryTextColor, textColor),
          const Divider(height: 32),
          _buildDetailRow('Estimated Delivery', 'Mon, Oct 28, 2024', secondaryTextColor, textColor),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value, Color titleColor, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: GoogleFonts.workSans(color: titleColor, fontSize: 14)),
        Text(value, style: GoogleFonts.workSans(color: valueColor, fontSize: 14, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0).copyWith(bottom: MediaQuery.of(context).padding.bottom + 16),
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
              textStyle: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            child: const Text('Track Order'),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
               Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: TextButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                foregroundColor: Theme.of(context).primaryColor,
            ),
            child: const Text('Back to Home', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
