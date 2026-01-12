import 'package:flutter/material.dart';
import 'package:freshcery/Model/DTO/orderDTO.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/transaction.dart';
import 'package:freshcery/const/global.dart';

class ToReceivePage extends StatefulWidget {
  const ToReceivePage({super.key});

  @override
  State<ToReceivePage> createState() => _ToReceivePageState();
}

class _ToReceivePageState extends State<ToReceivePage> {
  TransactionApiHandler transactionApiHandler = TransactionApiHandler();
  List<OrderDTO> data = [];

  void getAllData() async {
    var alldata = await transactionApiHandler.getAllOrders();
    data = alldata.where((element) {
      return element.status != "Delivered";
    }).toList();
    setState(() {});
  }

  @override
  void initState() {
    getAllData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('To Receive'),
        backgroundColor: FreshceryColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
        itemCount: data.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.only(bottom: isSmallScreen ? 12 : 16),
            child: Padding(
              padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order ID and Status
                  isSmallScreen
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "#${data[index].id.toString()}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: isSmallScreen ? 14 : 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Chip(
                              label: Text(
                                data[index].status,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isSmallScreen ? 12 : 14,
                                ),
                              ),
                              backgroundColor:
                                  data[index].status == 'Sent To Admin'
                                  ? Colors.orange
                                  : Colors.blue,
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              data[index].id.toString(),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: isSmallScreen ? 14 : 16,
                              ),
                            ),
                            Chip(
                              label: Text(
                                data[index].status,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isSmallScreen ? 12 : 14,
                                ),
                              ),
                              backgroundColor:
                                  data[index].status == 'Sent To Admin'
                                  ? Colors.orange
                                  : Colors.blue,
                            ),
                          ],
                        ),

                  SizedBox(height: isSmallScreen ? 8 : 12),
                  Text(
                    'Order Date: ${formatOrderDate(data[index].createdAt.toString())}',
                    style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
                  ),
                  SizedBox(height: isSmallScreen ? 8 : 12),
                  Text(
                    'The total is included with the shipping fee: \$20!',
                    style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
                  ),
                  SizedBox(height: isSmallScreen ? 12 : 16),

                  // Products List
                  ...data[index].orderDetails.map<Widget>((product) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Image.network(
                        url + "lib/product/${product.product.image}",
                        width: isSmallScreen ? 40 : 50,
                        height: isSmallScreen ? 40 : 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: isSmallScreen ? 40 : 50,
                            height: isSmallScreen ? 40 : 50,
                            color: Colors.grey.shade200,
                            child: Icon(
                              Icons.shopping_bag,
                              size: isSmallScreen ? 20 : 24,
                            ),
                          );
                        },
                      ),
                      title: Text(
                        product.product.title,
                        style: TextStyle(fontSize: isSmallScreen ? 13 : 15),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        'Qty: ${product.quantity}',
                        style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
                      ),
                      trailing: Text(
                        '\$${product.price}',
                        style: TextStyle(fontSize: isSmallScreen ? 13 : 15),
                      ),
                    );
                  }).toList(),

                  const Divider(),

                  // Total and Items
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${data[index].orderDetails.length} items',
                        style: TextStyle(fontSize: isSmallScreen ? 13 : 15),
                      ),
                      Text(
                        '\$${data[index].price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: isSmallScreen ? 16 : 18,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: isSmallScreen ? 12 : 16),

                  // Buttons
                  isSmallScreen
                      ? Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {},
                                child: Text(
                                  'Track Order',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 13 : 15,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: FreshceryColors.primary,
                                ),
                                child: Text(
                                  'Received',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 13 : 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                    vertical: isSmallScreen ? 10 : 12,
                                  ),
                                ),
                                child: Text(
                                  'Track Order',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 13 : 15,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: isSmallScreen ? 6 : 8),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: FreshceryColors.primary,
                                  padding: EdgeInsets.symmetric(
                                    vertical: isSmallScreen ? 10 : 12,
                                  ),
                                ),
                                child: Text(
                                  'Received',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 13 : 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
