import 'package:flutter/material.dart';

// Component imports
import './khata_customer_card.dart';

class KhataCustomersComponent extends StatelessWidget {
  const KhataCustomersComponent({
    super.key,
    required this.searchController,
    required this.customers,
    required this.onSearchChanged,
    required this.onCustomerTap,
    required this.onGenerateGst,
  });

  final TextEditingController searchController;
  final List<KhataCustomer> customers;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<KhataCustomer> onCustomerTap;
  final VoidCallback onGenerateGst;

  static const Color _surfaceElevated = Color(0xFF15141B);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);

  // Temporary Dummy Customer Data
  static const List<KhataCustomer> _dummyCustomers = [
    KhataCustomer(
      name: 'Rajeshwari Devi',
      dueAmount: 48500,
      lastPurchaseDate: '06 Dec 2026',
    ),
    KhataCustomer(
      name: 'Subhamoy Chatterjee',
      dueAmount: 16200,
      lastPurchaseDate: '12 Dec 2026',
    ),
    KhataCustomer(
      name: 'Ananya Sen',
      dueAmount: 0,
      lastPurchaseDate: '15 Dec 2026',
    ),
    KhataCustomer(
      name: 'Pradip Kumar Das',
      dueAmount: 74000,
      lastPurchaseDate: '17 Dec 2026',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<KhataCustomer> displayCustomers = customers.isNotEmpty
        ? customers
        : _dummyCustomers;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Search Field
        TextField(
          controller: searchController,
          onChanged: onSearchChanged,
          style: const TextStyle(color: _textPrimary, fontSize: 14.5),
          cursorColor: _goldPrimary,
          decoration: InputDecoration(
            hintText: 'Search customer...',
            hintStyle: const TextStyle(color: _textSecondary, fontSize: 14),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: _goldPrimary,
              size: 21,
            ),
            filled: true,
            fillColor: _surfaceElevated,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0x33D4AF37), width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _goldPrimary, width: 1.4),
            ),
          ),
        ),

        const SizedBox(height: 22),

        // Customers Heading
        Row(
          children: [
            Container(width: 18, height: 1.5, color: _goldPrimary),
            const SizedBox(width: 8),
            const Text(
              'CUSTOMERS',
              style: TextStyle(
                color: _textSecondary,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Customer Cards
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: displayCustomers.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (BuildContext context, int index) {
            final KhataCustomer customer = displayCustomers[index];

            return KhataCustomerCard(
              customer: customer,
              onTap: () => onCustomerTap(customer),
              onGenerateGst: onGenerateGst,
            );
          },
        ),
      ],
    );
  }
}
