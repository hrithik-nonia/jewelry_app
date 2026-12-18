import 'package:flutter/material.dart';

class KhataCustomer {
  const KhataCustomer({
    required this.name,
    required this.dueAmount,
    required this.lastPurchaseDate,
  });

  final String name;
  final int dueAmount;
  final String lastPurchaseDate;
}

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
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: displayCustomers.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (BuildContext context, int index) {
            return _CustomerCard(
              customer: displayCustomers[index],
              onTap: () => onCustomerTap(displayCustomers[index]),
              onGenerateGst: onGenerateGst,
            );
          },
        ),
      ],
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({
    required this.customer,
    required this.onTap,
    required this.onGenerateGst,
  });

  final KhataCustomer customer;
  final VoidCallback onTap;
  final VoidCallback onGenerateGst;

  static const Color _surfaceElevated = Color(0xFF15141B);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);
  static const Color _dueColor = Color(0xFFE57373);
  static const Color _paidColor = Color(0xFF66BB6A);

  @override
  Widget build(BuildContext context) {
    final bool hasDue = customer.dueAmount > 0;
    final Color statusColor = hasDue ? _dueColor : _paidColor;
    final String statusText = hasDue
        ? 'Due: ₹${customer.dueAmount}'
        : 'Fully Paid';

    return Container(
      decoration: BoxDecoration(
        color: _surfaceElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x33D4AF37), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          splashColor: const Color(0x1FD4AF37),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0x1AD4AF37),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0x40D4AF37),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      customer.name.isNotEmpty
                          ? customer.name[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        color: _goldLight,
                        fontSize: 18,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customer.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _textPrimary,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        statusText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Last purchase: ${customer.lastPurchaseDate}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onGenerateGst,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x1AD4AF37),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0x66D4AF37),
                          width: 1,
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,
                            color: _goldLight,
                            size: 15,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'GST',
                            style: TextStyle(
                              color: _goldLight,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
