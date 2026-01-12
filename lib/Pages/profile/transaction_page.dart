import 'package:flutter/material.dart';
import 'package:freshcery/Model/DTO/orderDTO.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/transaction.dart';
import 'package:freshcery/const/global.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  int _selectedFilter = 0;
  TransactionApiHandler transactionApiHandler = TransactionApiHandler();
  late List<OrderDTO> data = [];
  final List<String> filters = ['All', 'In Progress', 'Delivered', 'Cancelled'];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Delivered':
        return Colors.green;
      case 'In Progress':
        return Colors.orange;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void getAllOrders() async {
    data = await transactionApiHandler.getAllOrders();
    setState(() {});
  }

  @override
  void initState() {
    getAllOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final filteredTransactions = _selectedFilter == 0
        ? data
        : data.where((t) => t.status == filters[_selectedFilter]).toList();

    // Get screen size for responsive design
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isMediumScreen = screenWidth >= 600 && screenWidth < 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        backgroundColor: FreshceryColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Responsive filter chips
          Container(
            height: isSmallScreen ? 50 : 60,
            padding: EdgeInsets.symmetric(
              vertical: isSmallScreen ? 6 : 8,
              horizontal: isSmallScreen ? 8 : 12,
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 4 : 6,
                    vertical: isSmallScreen ? 2 : 4,
                  ),
                  child: FilterChip(
                    label: Text(
                      filters[index],
                      style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
                    ),
                    selected: _selectedFilter == index,
                    onSelected: (selected) {
                      setState(() {
                        _selectedFilter = selected ? index : 0;
                      });
                    },
                    selectedColor: FreshceryColors.primary,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: _selectedFilter == index
                          ? Colors.white
                          : Colors.black87,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 8 : 12,
                      vertical: isSmallScreen ? 4 : 6,
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: filteredTransactions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long,
                          size: isSmallScreen ? 48 : 64,
                          color: Colors.grey.shade400,
                        ),
                        SizedBox(height: isSmallScreen ? 12 : 16),
                        Text(
                          'No transactions found',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 16 : 18,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        SizedBox(height: isSmallScreen ? 4 : 8),
                        Text(
                          'Try selecting a different filter',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 12 : 14,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(isSmallScreen ? 8 : 16),
                    itemCount: filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final transaction = filteredTransactions[index];
                      return Card(
                        margin: EdgeInsets.only(bottom: isSmallScreen ? 8 : 12),
                        child: isSmallScreen
                            ? _buildSmallTransactionItem(transaction, context)
                            : isMediumScreen
                            ? _buildMediumTransactionItem(transaction, context)
                            : _buildLargeTransactionItem(transaction, context),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Layout for small screens (mobile phones)
  Widget _buildSmallTransactionItem(
    OrderDTO transaction,
    BuildContext context,
  ) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return ListTile(
      contentPadding: EdgeInsets.all(isSmallScreen ? 12 : 16),
      leading: Container(
        width: isSmallScreen ? 40 : 48,
        height: isSmallScreen ? 40 : 48,
        decoration: BoxDecoration(
          color: FreshceryColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(isSmallScreen ? 20 : 24),
        ),
        child: Icon(
          Icons.receipt,
          color: FreshceryColors.primary,
          size: isSmallScreen ? 20 : 24,
        ),
      ),
      title: Text(
        "#${transaction.id}",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: isSmallScreen ? 14 : 16,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: isSmallScreen ? 2 : 4),
          Text(
            formatOrderDate(transaction.createdAt.toString()),
            style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
          ),
          SizedBox(height: isSmallScreen ? 2 : 4),
          Text(
            '${transaction.orderDetails.length} items',
            style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
          ),
        ],
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '\$${transaction.price.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isSmallScreen ? 14 : 16,
            ),
          ),
          SizedBox(height: isSmallScreen ? 4 : 6),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 6 : 8,
              vertical: isSmallScreen ? 2 : 4,
            ),
            decoration: BoxDecoration(
              color: _getStatusColor(transaction.status),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              transaction.status,
              style: TextStyle(
                color: Colors.white,
                fontSize: isSmallScreen ? 10 : 12,
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        // Show transaction details
        _showTransactionDetails(transaction, context);
      },
    );
  }

  // Layout for medium screens (tablets)
  Widget _buildMediumTransactionItem(
    OrderDTO transaction,
    BuildContext context,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMediumScreen = screenWidth >= 600 && screenWidth < 900;

    return Padding(
      padding: EdgeInsets.all(isMediumScreen ? 12 : 16),
      child: Row(
        children: [
          Container(
            width: isMediumScreen ? 44 : 50,
            height: isMediumScreen ? 44 : 50,
            decoration: BoxDecoration(
              color: FreshceryColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(isMediumScreen ? 22 : 25),
            ),
            child: Icon(
              Icons.receipt,
              color: FreshceryColors.primary,
              size: isMediumScreen ? 22 : 26,
            ),
          ),
          SizedBox(width: isMediumScreen ? 12 : 16),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "#${transaction.id}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isMediumScreen ? 15 : 16,
                  ),
                ),
                SizedBox(height: isMediumScreen ? 4 : 6),
                Text(
                  formatOrderDate(transaction.createdAt.toString()),
                  style: TextStyle(fontSize: isMediumScreen ? 13 : 14),
                ),
                SizedBox(height: isMediumScreen ? 2 : 4),
                Text(
                  '${transaction.orderDetails.length} items',
                  style: TextStyle(fontSize: isMediumScreen ? 13 : 14),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${transaction.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isMediumScreen ? 16 : 18,
                  ),
                ),
                SizedBox(height: isMediumScreen ? 6 : 8),
                Chip(
                  label: Text(
                    transaction.status,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMediumScreen ? 12 : 13,
                    ),
                  ),
                  backgroundColor: _getStatusColor(transaction.status),
                  padding: EdgeInsets.symmetric(
                    horizontal: isMediumScreen ? 8 : 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Layout for large screens (desktop/tablet landscape)
  Widget _buildLargeTransactionItem(
    OrderDTO transaction,
    BuildContext context,
  ) {
    final isLargeScreen = MediaQuery.of(context).size.width >= 900;

    return Padding(
      padding: EdgeInsets.all(isLargeScreen ? 16 : 20),
      child: Row(
        children: [
          Container(
            width: isLargeScreen ? 50 : 56,
            height: isLargeScreen ? 50 : 56,
            decoration: BoxDecoration(
              color: FreshceryColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(isLargeScreen ? 25 : 28),
            ),
            child: Icon(
              Icons.receipt,
              color: FreshceryColors.primary,
              size: isLargeScreen ? 26 : 30,
            ),
          ),
          SizedBox(width: isLargeScreen ? 16 : 20),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "#${transaction.id}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isLargeScreen ? 16 : 18,
                  ),
                ),
                SizedBox(height: isLargeScreen ? 6 : 8),
                Text(
                  formatOrderDate(transaction.createdAt.toString()),
                  style: TextStyle(fontSize: isLargeScreen ? 14 : 16),
                ),
                SizedBox(height: isLargeScreen ? 4 : 6),
                Text(
                  '${transaction.orderDetails.length} items',
                  style: TextStyle(fontSize: isLargeScreen ? 14 : 16),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${transaction.orderDetails.length}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isLargeScreen ? 18 : 20,
                  ),
                ),
                SizedBox(height: isLargeScreen ? 8 : 10),
                Chip(
                  label: Text(
                    transaction.status,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isLargeScreen ? 13 : 14,
                    ),
                  ),
                  backgroundColor: _getStatusColor(transaction.status),
                  padding: EdgeInsets.symmetric(
                    horizontal: isLargeScreen ? 10 : 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showTransactionDetails(OrderDTO transaction, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Transaction Details',
            style: TextStyle(fontSize: isSmallScreen ? 18 : 20),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailRow(
                  'Transaction ID',
                  "#${transaction.id.toString()}",
                  context,
                ),
                _buildDetailRow(
                  'Date',
                  formatOrderDate(transaction.createdAt.toString()),
                  context,
                ),
                _buildDetailRow('Status', transaction.status, context),
                _buildDetailRow(
                  'Items',
                  '${transaction.orderDetails.length}',
                  context,
                ),
                _buildDetailRow(
                  'Amount',
                  '\$${transaction.price.toStringAsFixed(2)}',
                  context,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Close',
                style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value, BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 6 : 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isSmallScreen ? 14 : 16,
            ),
          ),
          Text(value, style: TextStyle(fontSize: isSmallScreen ? 14 : 16)),
        ],
      ),
    );
  }
}
