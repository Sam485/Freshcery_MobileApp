import 'package:flutter/material.dart';
import 'package:freshcery/Model/DTO/orderDTO.dart';
import 'package:freshcery/Model/productModel.dart';
import 'package:freshcery/Pages/Auth/login_page.dart';
import 'package:freshcery/Pages/Home/product_detail.dart';
import 'package:freshcery/Services/Api/productApi.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Pages/profile/accountsetting_page.dart';
import 'package:freshcery/Pages/profile/help_page.dart';
import 'package:freshcery/Pages/profile/notifications_page.dart';
import 'package:freshcery/Pages/profile/paymentmethod_page.dart';
import 'package:freshcery/Pages/profile/toreceive_page.dart';
import 'package:freshcery/Pages/profile/transaction_page.dart';
import 'package:freshcery/Services/Api/transaction.dart';
import 'package:freshcery/Services/SharedPref/userSharedPref.dart';
import 'package:freshcery/const/global.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Usersharedpref usersharedpref = Usersharedpref();
  TransactionApiHandler transactionApiHandler = TransactionApiHandler();
  ProductApiHandler productApiHandler = ProductApiHandler();

  // User data
  String userLevel = "Fresh Food Lover";
  String image = "";
  String name = "";
  String email = "";
  int userId = 0;
  bool isLoading = true;
  late List<OrderDTO> orderDTO = [];
  late List<OrderDTO> toReceive = [];
  late List<ProductDTO> recentVisit = [];
  late List<Product> allProduct = [];

  void getAllTransaction() async {
    var alldata = await transactionApiHandler.getAllOrders();
    int? userId = await usersharedpref.getUserId();
    allProduct = await productApiHandler.getProducts();
    orderDTO = alldata.where((element) {
      return element.userId == userId;
    }).toList();
    toReceive = orderDTO.where((element) {
      return element.status != "Delivered";
    }).toList();
    recentVisit = orderDTO
        .expand((order) => order.orderDetails)
        .map((detail) => detail.product)
        .toSet()
        .toList();
    setState(() {});
  }

  Product getProductById(ProductDTO product) {
    return allProduct.firstWhere((element) => element.id == product.id);
  }

  @override
  void initState() {
    getUserData();
    getAllTransaction();
    super.initState();
  }

  void getUserData() async {
    try {
      String userName = await usersharedpref.getUserName() ?? "User Name";
      String userImage = await usersharedpref.getUserImage() ?? "";
      String userIdValue = await usersharedpref.getUserId().toString() ?? "";
      String userEmail = await usersharedpref.getUserEmail() ?? "";

      setState(() {
        name = userName;
        image = userImage;
        userId = int.parse(userIdValue);
        email = userEmail;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error loading user data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.3,
        backgroundColor: FreshceryColors.primary,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () {
              _showEditProfileDialog();
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: isLoading
                  ? CircularProgressIndicator()
                  : image.isNotEmpty
                  ? Image.network(
                      "${url}lib/img/logo/$image", // Replace with your actual domain
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.person,
                          size: 32,
                          color: Colors.white,
                        );
                      },
                    )
                  : Icon(Icons.person, size: 32, color: Colors.white),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isLoading ? "Loading..." : name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: FreshceryColors.grey100,
              ),
            ),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 16),
                SizedBox(width: 4),
                Text(
                  userLevel,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: FreshceryColors.grey200,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              _showSettingsBottomSheet();
            },
            icon: Icon(
              Icons.settings_outlined,
              color: FreshceryColors.grey100,
              size: 28,
            ),
          ),
          IconButton(
            onPressed: () {
              _showNotifications();
            },
            icon: Badge(
              label: Text('3'),
              child: Icon(
                Icons.notifications_none,
                color: FreshceryColors.grey100,
                size: 28,
              ),
            ),
          ),
        ],
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Container(
                color: Colors.grey.shade50,
                padding: EdgeInsets.all(0),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    // Quick Actions
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: FreshceryColors.primary,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 10,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildActionButton(
                            icon: Icons.local_shipping_outlined,
                            label: "To Receive",
                            count: toReceive.length,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ToReceivePage(),
                                ),
                              );
                            },
                          ),
                          _buildActionButton(
                            icon: Icons.receipt_long_outlined,
                            label: "Transaction",
                            count: orderDTO.length,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TransactionPage(),
                                ),
                              );
                            },
                          ),
                          _buildActionButton(
                            icon: Icons.favorite_border_outlined,
                            label: "Wish List",
                            count: 0,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24),

                    // Recently Viewed Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Recently Viewed",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: FreshceryColors.textPrimary,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "See All",
                              style: TextStyle(
                                color: FreshceryColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(
                      height: 180,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        itemCount: recentVisit.length,
                        itemBuilder: (context, index) {
                          return Container(
                            width: 140,
                            margin: EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  blurRadius: 5,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(15),
                                    topRight: Radius.circular(15),
                                  ),
                                  child: Image.network(
                                    "${url}lib/product/${recentVisit[index].image}",
                                    width: double.infinity,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: 80,
                                        color: Colors.grey.shade200,
                                        child: Icon(
                                          Icons.shopping_bag,
                                          size: 30,
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${recentVisit[index].title}",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: FreshceryColors.textPrimary,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "\$${recentVisit[index].price.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: FreshceryColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 24),

                    // Favorites Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Your Favorites",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: FreshceryColors.textPrimary,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "See All",
                              style: TextStyle(
                                color: FreshceryColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Products Grid
                    GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: recentVisit.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(15),
                                      topRight: Radius.circular(15),
                                    ),
                                    child: Image.network(
                                      "${url}lib/product/${recentVisit[index].image}",
                                      width: double.infinity,
                                      height: 110,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              height: 120,
                                              color: Colors.grey.shade200,
                                              child: Icon(
                                                Icons.shopping_bag,
                                                size: 40,
                                                color: Colors.grey,
                                              ),
                                            );
                                          },
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: CircleAvatar(
                                      radius: 16,
                                      backgroundColor: Colors.white,
                                      child: IconButton(
                                        icon: Icon(
                                          Icons.favorite,
                                          color: Colors.red,
                                          size: 16,
                                        ),
                                        onPressed: () {},
                                        padding: EdgeInsets.zero,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      recentVisit[index].title,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: FreshceryColors.textPrimary,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "\$${recentVisit[index].price.toStringAsFixed(2)}",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: FreshceryColors.primary,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ProductDetail(
                                              product: getProductById(
                                                recentVisit[index],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            FreshceryColors.primary,
                                        foregroundColor: Colors.white,
                                        minimumSize: Size(double.infinity, 40),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                      child: Text("Add to Cart"),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required int count,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Badge(
              label: Text(count.toString()),
              child: Icon(icon, color: FreshceryColors.grey900, size: 28),
            ),
            SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: FreshceryColors.surface,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Edit Profile"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage("${url}lib/img/logo/$image"),
                  onBackgroundImageError: (e, s) {
                    // Handle error
                  },
                  child: image.isEmpty ? Icon(Icons.person, size: 40) : null,
                ),
                SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    labelText: "User Name",
                    border: OutlineInputBorder(),
                  ),
                  controller: TextEditingController(text: name),
                ),
                SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  controller: TextEditingController(text: email),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Save profile changes
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  void _showSettingsBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.person_outline),
                title: Text("Account Settings"),
                onTap: () async {
                  Navigator.pop(context);
                  var result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AccountSettingsPage(),
                    ),
                  );
                  if (result == true) {
                    getUserData();
                    getAllTransaction();
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.notifications_none),
                title: Text("Notifications"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NotificationsPage(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.payment),
                title: Text("Payment Methods"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentMethodsPage(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.help_outline),
                title: Text("Help & Support"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HelpSupportPage()),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text("Logout"),
                onTap: () {
                  usersharedpref.removeUserPref();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showNotifications() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("You have 3 new notifications"),
        action: SnackBarAction(
          label: "View",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NotificationsPage()),
            );
          },
        ),
      ),
    );
  }
}
