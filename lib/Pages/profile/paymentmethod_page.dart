import 'package:flutter/material.dart';
import 'package:freshcery/const/ThemeColor.dart';

class PaymentMethodsPage extends StatefulWidget {
  const PaymentMethodsPage({super.key});

  @override
  State<PaymentMethodsPage> createState() => _PaymentMethodsPageState();
}

class _PaymentMethodsPageState extends State<PaymentMethodsPage> {
  int _selectedMethod = 0;

  final List<Map<String, dynamic>> paymentMethods = [
    {
      'type': 'card',
      'title': 'Credit/Debit Card',
      'icon': Icons.credit_card,
      'details': '**** **** **** 1234',
      'isDefault': true,
    },
    {
      'type': 'paypal',
      'title': 'PayPal',
      'icon': Icons.account_balance_wallet,
      'details': 'user@example.com',
      'isDefault': false,
    },
    {
      'type': 'bank',
      'title': 'Bank Transfer',
      'icon': Icons.account_balance,
      'details': 'Checking •••• 5678',
      'isDefault': false,
    },
  ];

  void _addPaymentMethod() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return const AddPaymentMethodSheet();
      },
    );
  }

  void _setDefaultMethod(int index) {
    setState(() {
      for (var method in paymentMethods) {
        method['isDefault'] = false;
      }
      paymentMethods[index]['isDefault'] = true;
      _selectedMethod = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Methods'),
        backgroundColor: FreshceryColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
              itemCount: paymentMethods.length,
              itemBuilder: (context, index) {
                final method = paymentMethods[index];
                return Card(
                  margin: EdgeInsets.only(bottom: isSmallScreen ? 8 : 12),
                  child: ListTile(
                    leading: Icon(
                      method['icon'],
                      size: isSmallScreen ? 28 : 32,
                    ),
                    title: Text(
                      method['title'],
                      style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                    ),
                    subtitle: Text(
                      method['details'],
                      style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (method['isDefault'])
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isSmallScreen ? 6 : 8,
                              vertical: isSmallScreen ? 3 : 4,
                            ),
                            decoration: BoxDecoration(
                              color: FreshceryColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Default',
                              style: TextStyle(
                                color: FreshceryColors.primary,
                                fontSize: isSmallScreen ? 10 : 12,
                              ),
                            ),
                          ),
                        IconButton(
                          icon: Icon(
                            Icons.more_vert,
                            size: isSmallScreen ? 20 : 24,
                          ),
                          onPressed: () {
                            _showMethodOptions(context, index);
                          },
                        ),
                      ],
                    ),
                    onTap: () {
                      _setDefaultMethod(index);
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
            child: ElevatedButton.icon(
              onPressed: _addPaymentMethod,
              style: ElevatedButton.styleFrom(
                backgroundColor: FreshceryColors.primary,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, isSmallScreen ? 45 : 50),
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 12 : 16,
                  vertical: isSmallScreen ? 10 : 12,
                ),
              ),
              icon: Icon(Icons.add, size: isSmallScreen ? 18 : 24),
              label: Text(
                'Add Payment Method',
                style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showMethodOptions(BuildContext context, int index) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.star, size: isSmallScreen ? 20 : 24),
                title: Text(
                  'Set as Default',
                  style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _setDefaultMethod(index);
                },
              ),
              ListTile(
                leading: Icon(Icons.edit, size: isSmallScreen ? 20 : 24),
                title: Text(
                  'Edit',
                  style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                ),
                onTap: () {
                  Navigator.pop(context);
                  // Edit payment method
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.delete,
                  color: Colors.red,
                  size: isSmallScreen ? 20 : 24,
                ),
                title: Text(
                  'Remove',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: isSmallScreen ? 14 : 16,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _removePaymentMethod(index);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _removePaymentMethod(int index) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Remove Payment Method',
            style: TextStyle(fontSize: isSmallScreen ? 18 : 20),
          ),
          content: Text(
            'Are you sure you want to remove this payment method?',
            style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  paymentMethods.removeAt(index);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Payment method removed')),
                );
              },
              child: Text(
                'Remove',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: isSmallScreen ? 14 : 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class AddPaymentMethodSheet extends StatefulWidget {
  const AddPaymentMethodSheet({super.key});

  @override
  State<AddPaymentMethodSheet> createState() => _AddPaymentMethodSheetState();
}

class _AddPaymentMethodSheetState extends State<AddPaymentMethodSheet> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  String _selectedMethod = 'card';

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: isSmallScreen ? 12 : 16,
        right: isSmallScreen ? 12 : 16,
        top: isSmallScreen ? 12 : 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add Payment Method',
            style: TextStyle(
              fontSize: isSmallScreen ? 18 : 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: isSmallScreen ? 12 : 16),
          DropdownButtonFormField(
            value: _selectedMethod,
            items: const [
              DropdownMenuItem(value: 'card', child: Text('Credit/Debit Card')),
              DropdownMenuItem(value: 'paypal', child: Text('PayPal')),
              DropdownMenuItem(value: 'bank', child: Text('Bank Account')),
            ],
            onChanged: (value) {
              setState(() {
                _selectedMethod = value!;
              });
            },
            decoration: const InputDecoration(
              labelText: 'Payment Method Type',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: isSmallScreen ? 12 : 16),
          if (_selectedMethod == 'card') _buildCardForm(isSmallScreen),
          if (_selectedMethod == 'paypal') _buildPaypalForm(isSmallScreen),
          if (_selectedMethod == 'bank') _buildBankForm(isSmallScreen),
          SizedBox(height: isSmallScreen ? 16 : 24),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Payment method added successfully'),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: FreshceryColors.primary,
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, isSmallScreen ? 45 : 50),
            ),
            child: Text(
              'Add Payment Method',
              style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
            ),
          ),
          SizedBox(height: isSmallScreen ? 12 : 16),
        ],
      ),
    );
  }

  Widget _buildCardForm(bool isSmallScreen) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _cardNumberController,
            decoration: const InputDecoration(
              labelText: 'Card Number',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.credit_card),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter card number';
              }
              if (value.length < 16) {
                return 'Please enter a valid card number';
              }
              return null;
            },
          ),
          SizedBox(height: isSmallScreen ? 12 : 16),
          TextFormField(
            controller: _cardHolderController,
            decoration: const InputDecoration(
              labelText: 'Card Holder Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter card holder name';
              }
              return null;
            },
          ),
          SizedBox(height: isSmallScreen ? 12 : 16),
          isSmallScreen
              ? Column(
                  children: [
                    TextFormField(
                      controller: _expiryController,
                      decoration: const InputDecoration(
                        labelText: 'MM/YY',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter expiry date';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: isSmallScreen ? 12 : 16),
                    TextFormField(
                      controller: _cvvController,
                      decoration: const InputDecoration(
                        labelText: 'CVV',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter CVV';
                        }
                        if (value.length < 3) {
                          return 'Please enter a valid CVV';
                        }
                        return null;
                      },
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _expiryController,
                        decoration: const InputDecoration(
                          labelText: 'MM/YY',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter expiry date';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: isSmallScreen ? 8 : 16),
                    Expanded(
                      child: TextFormField(
                        controller: _cvvController,
                        decoration: const InputDecoration(
                          labelText: 'CVV',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter CVV';
                          }
                          if (value.length < 3) {
                            return 'Please enter a valid CVV';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildPaypalForm(bool isSmallScreen) {
    return Form(
      key: _formKey,
      child: TextFormField(
        decoration: const InputDecoration(
          labelText: 'PayPal Email',
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.email),
        ),
        keyboardType: TextInputType.emailAddress,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter PayPal email';
          }
          if (!value.contains('@')) {
            return 'Please enter a valid email';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildBankForm(bool isSmallScreen) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Account Number',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.numbers),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter account number';
              }
              return null;
            },
          ),
          SizedBox(height: isSmallScreen ? 12 : 16),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Routing Number',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.account_balance),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter routing number';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
