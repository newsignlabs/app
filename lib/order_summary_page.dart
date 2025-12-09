
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

import 'package:myapp/order_confirmation_page.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.grey[100]! : Colors.grey[900]!;
    final Color secondaryTextColor = isDarkMode ? Colors.grey[400]! : Colors.grey[500]!;
    final Color cardColor = isDarkMode ? const Color(0xFF1C2A38) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Order Summary', style: GoogleFonts.workSans(fontWeight: FontWeight.bold)),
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
        actions: const [SizedBox(width: 48)],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
            child: Column(
              children: [
                _buildSection(
                  context: context,
                  title: 'Items in Your Cart',
                  actionText: 'Edit',
                  child: _buildItemsList(textColor, secondaryTextColor),
                ),
                const SizedBox(height: 24),
                _buildSection(
                  context: context,
                  title: 'Shipping To',
                  actionText: 'Change',
                  child: _buildShippingInfo(context, textColor, secondaryTextColor),
                ),
                const SizedBox(height: 24),
                 _buildSection(
                  context: context,
                  title: 'Payment Method',
                  actionText: 'Change',
                  child: _buildPaymentInfo(context, textColor, secondaryTextColor),
                ),
                const SizedBox(height: 24),
                _buildSection(
                  context: context,
                  title: 'Cost Summary',
                  child: _buildCostSummary(textColor, secondaryTextColor),
                ),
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

  Widget _buildSection({required BuildContext context, required String title, Widget? child, String? actionText}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDarkMode ? const Color(0xFF1C2A38) : Colors.white;

    return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold)),
                if (actionText != null) 
                  InkWell(
                    onTap: (){},
                    child: Text(actionText, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Theme.of(context).primaryColor)),
                  )
              ],
            ),
            const SizedBox(height: 12),
            if (child != null) child,
          ],
        ),
    );
  }

  Widget _buildItemsList(Color textColor, Color secondaryTextColor) {
    return Column(
      children: [
        _buildCartItem(
            name: 'Classic Leather Loafers',
            qty: 1,
            details: 'Size: 9, Color: Brown',
            price: '\$120.00',
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuB9zV8qfXi9seAn01QkfdM0g5pqORKe4BwnvG1JohyiYnLsSRuxhMPVCw4Xql2FK9Aqp9YCHPrDtZNOTCoJmyq9dztc3stLekLHknEzgGlfJE_zfDWPz_fFJf_cubHyym8H4jG8xlnPhOm1VmD4s9JTBiWIFi73_tbAocsgT0Ht_wiXh1BoU2SdmrjWQVLIFRoQOBQBNlpgrZo37ZoLBUHQHraayW2xJlU7-fckUou5nvbIQ5-Q1QBZdfOmL9BKTD0DMj7aNSy3oi4',
            textColor: textColor,
            secondaryTextColor: secondaryTextColor,
        ),
        const SizedBox(height: 16),
        _buildCartItem(
            name: 'Slim-Fit Cotton Tee',
            qty: 2,
            details: 'Size: M, Color: White',
            price: '\$50.00',
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCEXzOYMc96U8t4wstr-t5qBMe8jZIIj6YJz-voEbGqy-Ixjclq3ZeHIGXjiqBT-COsjDqbGW5aZgjmkim-cXnB6iwzab9nyzvmboR94aCponhmJ9et3WylzLog7Yn9WUGX4tIDEiYrSiqaZhTNdRETKPPCbYO63GihQ_mg4Fd3sHymQGt-0odcO1KUbOKxfuFjtSt-GS6QRU2e0Ilvj0vhxEmypeSu7t_Ddk205AR8UFb-V2sXYM8VimobrPkCMkXlBmeTs7am9Sg',
            textColor: textColor,
            secondaryTextColor: secondaryTextColor,
        ),
      ],
    );
  }

  Widget _buildCartItem({required String name, required int qty, required String details, required String price, required String imageUrl, required Color textColor, required Color secondaryTextColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: GoogleFonts.workSans(fontWeight: FontWeight.w500, color: textColor)),
              const SizedBox(height: 2),
              Text('Qty: $qty', style: GoogleFonts.workSans(color: secondaryTextColor, fontSize: 14)),
              Text(details, style: GoogleFonts.workSans(color: secondaryTextColor, fontSize: 14)),
            ],
          ),
        ),
        Text(price, style: GoogleFonts.workSans(fontWeight: FontWeight.w500, color: textColor, fontSize: 16)),
      ],
    );
  }

  Widget _buildShippingInfo(BuildContext context, Color textColor, Color secondaryTextColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Icon(Icons.location_on, color: Theme.of(context).primaryColor),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Alex Johnson', style: GoogleFonts.workSans(fontWeight: FontWeight.w500, color: textColor)),
            const SizedBox(height: 4),
            Text('123 Market St, Suite 450\nSan Francisco, CA 94103', style: GoogleFonts.workSans(color: secondaryTextColor, fontSize: 14, height: 1.4)),
          ],
        )
      ],
    );
  }

   Widget _buildPaymentInfo(BuildContext context, Color textColor, Color secondaryTextColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Icon(Icons.credit_card, color: Theme.of(context).primaryColor),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Visa ending in 1234', style: GoogleFonts.workSans(fontWeight: FontWeight.w500, color: textColor)),
            const SizedBox(height: 4),
            Text('Expires 12/26', style: GoogleFonts.workSans(color: secondaryTextColor, fontSize: 14)),
          ],
        )
      ],
    );
  }

  Widget _buildCostSummary(Color textColor, Color secondaryTextColor) {
    return Column(
      children: [
        _buildCostRow('Subtotal', '\$170.00', secondaryTextColor, textColor),
        _buildCostRow('Shipping', '\$5.00', secondaryTextColor, textColor),
        _buildCostRow('Taxes', '\$15.73', secondaryTextColor, textColor),
        const Divider(height: 24, thickness: 1),
        _buildCostRow('Total', '\$190.73', textColor, textColor, isTotal: true),
      ],
    );
  }

  Widget _buildCostRow(String title, String amount, Color titleColor, Color amountColor, {bool isTotal = false}){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isTotal ? 4 : 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.workSans(color: titleColor, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 16 : 14)),
          Text(amount, style: GoogleFonts.workSans(color: amountColor, fontWeight: isTotal ? FontWeight.bold : FontWeight.w500, fontSize: isTotal ? 16 : 14)),
        ],
      ),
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
            border: Border(top: BorderSide(color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!))
          ),
          child: ElevatedButton(
            onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const OrderConfirmationPage()),
                );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
              textStyle: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold),
               shadowColor: Theme.of(context).primaryColor.withOpacity(0.3),
               elevation: 10,
            ),
            child: const Text('Place Order'),
          ),
        ),
      ),
    );
  }
}
