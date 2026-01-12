import 'package:flutter/material.dart';
// import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:freshcery/Model/cartModel.dart';
import 'package:freshcery/Model/productModel.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Pages/Home/product_detail.dart';
import 'package:freshcery/Services/Api/cartApi.dart';
import 'package:freshcery/Services/Api/productApi.dart';
import 'package:freshcery/Services/SharedPref/addressSharedPref.dart';
import 'package:freshcery/Services/SharedPref/userSharedPref.dart';
import 'package:freshcery/const/global.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _formKey = GlobalKey<FormState>();
  CartapiHandler cartapiHandler = CartapiHandler();
  Usersharedpref usersharedpref = Usersharedpref();
  Addresssharedpref addresssharedpref = Addresssharedpref();
  ProductApiHandler productApiHandler = ProductApiHandler();

  late List<Cart> cartData = [];
  late List<Product> moreProduct = [];
  double total = 0;
  String address = "N/A"; // Default address

  // Address form controllers
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController companyController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postcodeController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController notesController = TextEditingController();

  void getCartData() async {
    int? userId = await usersharedpref.getUserId();
    var data = await cartapiHandler.getCarts();

    setState(() {
      cartData = data.where((cart) => cart.userId == userId).toList();
      calculatePrice(); // Calculate after setting cartData
    });

    var data2 = await productApiHandler.getProducts();
    setState(() {
      moreProduct = data2.where((filter) => !isInCart(filter)).toList();
    });
  }

  bool isInCart(Product product) {
    return cartData.any((cartItem) => cartItem.proId == product.id);
  }

  void calculatePrice() {
    double newTotal = 0.0;
    for (var cartItem in cartData) {
      // Add null safety checks
      if (cartItem.product != null && cartItem.proQty > 0) {
        newTotal += cartItem.product!.price * cartItem.proQty;
      }
    }
    setState(() {
      total = newTotal;
    });
  }

  void removeItem(int cartId) async {
    var response = await cartapiHandler.deleteCart(id: cartId);
    if (response.statusCode >= 200 && response.statusCode <= 299) {
      setState(() {
        cartData.removeWhere((item) => item.id == cartId);
        calculatePrice();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(
            child: Text(
              "An Unknown error accured!",
              style: TextStyle(color: FreshceryColors.background),
            ),
          ),
          backgroundColor: FreshceryColors.error,
        ),
      );
    }
  }

  Future<void> setDeliveryAdress() async {
    await addresssharedpref.saveFirstName(firstNameController.text);
    await addresssharedpref.saveLastName(lastNameController.text);
    await addresssharedpref.saveCompanyName(companyController.text);
    await addresssharedpref.saveAddress(addressController.text);
    await addresssharedpref.saveTownCity(cityController.text);
    await addresssharedpref.saveStateCountry(stateController.text);
    await addresssharedpref.savePostCode(postcodeController.text);
    await addresssharedpref.saveEmailAddress(emailController.text);
    await addresssharedpref.savePhoneNumber(phoneController.text);
    await addresssharedpref.saveOrderNote(notesController.text);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Center(
          child: Text(
            "Address added!",
            style: TextStyle(color: FreshceryColors.background),
          ),
        ),
        backgroundColor: FreshceryColors.primary,
      ),
    );
  }

  Future<void> getAddress() async {
    final firstName = await addresssharedpref.getFirstName() ?? "";
    final lastName = await addresssharedpref.getLastName() ?? "";
    final company = await addresssharedpref.getCompanyName() ?? "";
    final addressValue = await addresssharedpref.getAddress() ?? "";
    final city = await addresssharedpref.getTownCity() ?? "";
    final state = await addresssharedpref.getStateCountry() ?? "";
    final postcode = await addresssharedpref.getPostCode() ?? "";
    final email = await addresssharedpref.getEmailAddress() ?? "";
    final phone = await addresssharedpref.getPhoneNumber() ?? "";
    final notes = await addresssharedpref.getOrderNote() ?? "";

    setState(() {
      firstNameController.text = firstName;
      lastNameController.text = lastName;
      companyController.text = company;
      addressController.text = addressValue;
      address = addressValue; // Update the displayed address
      cityController.text = city;
      stateController.text = state;
      postcodeController.text = postcode;
      emailController.text = email;
      phoneController.text = phone;
      notesController.text = notes;
    });
  }

  @override
  void initState() {
    getCartData();
    getAddress();
    super.initState();
    // Set initial address in the controller
    addressController.text = address;
  }

  // Function to show address input form
  void _showAddressForm() {
    // Create form key if not already created
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        final bool isSmallScreen = MediaQuery.of(context).size.width < 600;

        return Dialog(
          insetPadding: EdgeInsets.all(isSmallScreen ? 10 : 20),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isSmallScreen ? 15 : 20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Text(
                      "Delivery Address",
                      style: TextStyle(
                        fontSize: isSmallScreen ? 18 : 20,
                        fontWeight: FontWeight.bold,
                        color: FreshceryColors.primary,
                      ),
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 15 : 20),

                  // Name row - stack vertically on small screens
                  if (isSmallScreen) ...[
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your first name";
                        }
                        return null;
                      },
                      controller: firstNameController,
                      decoration: InputDecoration(
                        labelText: "First Name",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your last name";
                        }
                        return null;
                      },
                      controller: lastNameController,
                      decoration: InputDecoration(
                        labelText: "Last Name",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ] else
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your first name";
                              }
                              return null;
                            },
                            controller: firstNameController,
                            decoration: InputDecoration(
                              labelText: "First Name",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your last name";
                              }
                              return null;
                            },
                            controller: lastNameController,
                            decoration: InputDecoration(
                              labelText: "Last Name",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 15),

                  // Company (optional, so no validation needed)
                  TextFormField(
                    controller: companyController,
                    decoration: InputDecoration(
                      labelText: "Company Name (Optional)",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),

                  // Address
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your address";
                      }
                      return null;
                    },
                    controller: addressController,
                    decoration: InputDecoration(
                      labelText: "Address",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  SizedBox(height: 15),

                  // City and State row
                  if (isSmallScreen) ...[
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your city";
                        }
                        return null;
                      },
                      controller: cityController,
                      decoration: InputDecoration(
                        labelText: "Town / City",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your state/country";
                        }
                        return null;
                      },
                      controller: stateController,
                      decoration: InputDecoration(
                        labelText: "State / Country",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ] else
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your city";
                              }
                              return null;
                            },
                            controller: cityController,
                            decoration: InputDecoration(
                              labelText: "Town / City",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your state/country";
                              }
                              return null;
                            },
                            controller: stateController,
                            decoration: InputDecoration(
                              labelText: "State / Country",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 15),

                  // Postcode
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your postcode";
                      }
                      return null;
                    },
                    controller: postcodeController,
                    decoration: InputDecoration(
                      labelText: "Postcode / Zip",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 15),

                  // Contact info
                  if (isSmallScreen) ...[
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email address";
                        }
                        if (!RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return "Please enter a valid email address";
                        }
                        return null;
                      },
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: "Email Address",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your phone number";
                        }
                        return null;
                      },
                      controller: phoneController,
                      decoration: InputDecoration(
                        labelText: "Phone Number",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                  ] else
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your email address";
                              }
                              if (!RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              ).hasMatch(value)) {
                                return "Please enter a valid email address";
                              }
                              return null;
                            },
                            controller: emailController,
                            decoration: InputDecoration(
                              labelText: "Email Address",
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your phone number";
                              }
                              return null;
                            },
                            controller: phoneController,
                            decoration: InputDecoration(
                              labelText: "Phone Number",
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 15),

                  // Order notes (optional)
                  TextFormField(
                    controller: notesController,
                    decoration: InputDecoration(
                      labelText: "Order Notes (Optional)",
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    maxLines: 3,
                  ),
                  SizedBox(height: 20),

                  // Buttons
                  if (MediaQuery.of(context).size.width < 400)
                    Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                // Form is valid, save the address
                                await setDeliveryAdress();
                                await getAddress();
                                Navigator.of(context).pop();
                              }
                            },
                            child: Text("Save Address"),
                          ),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text("Cancel"),
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text("Cancel"),
                        ),
                        SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              // Form is valid, save the address
                              await setDeliveryAdress();
                              await getAddress();
                              Navigator.of(context).pop();
                            }
                          },
                          child: Text("Save Address"),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // void paymentForm() {
  //   Navigator.of(context).push(
  //     MaterialPageRoute(
  //       builder: (BuildContext context) => PaypalCheckoutView(
  //         sandboxMode: true,
  //         clientId:
  //             "Ac_Wv3laZ7Nhg6R5EOeeXEbhjXlF7VJCNlaQ1hpZOaXa-SQ3d6-L7G9PT5bR4uMp3u37W_H5Qtr2uhN9",
  //         secretKey:
  //             "ELwBO3dXglvPi4cfZc2TX4I7NtSb1JpJFufdo3AAUBlifrUx_brjNxHxsLYB5gWK05p8zAmokyOmNX3V",
  //         transactions: [
  //           {
  //             "amount": {
  //               "total": '100',
  //               "currency": "USD",
  //               "details": {
  //                 "subtotal": '100',
  //                 "shipping": '0',
  //                 "shipping_discount": 0,
  //               },
  //             },
  //             "description": "Freshcery orders: ${cartData.length} -items.",
  //             "item_list": {
  //               "items": [
  //                 {
  //                   "name": "Apple",
  //                   "quantity": 4,
  //                   "price": '10',
  //                   "currency": "USD",
  //                 },
  //                 {
  //                   "name": "Pineapple",
  //                   "quantity": 5,
  //                   "price": '12',
  //                   "currency": "USD",
  //                 },
  //               ],
  //             },
  //           },
  //         ],
  //         note: "Contact us for any questions on your order.",
  //         onSuccess: (Map params) async {
  //           print(params);
  //           Navigator.pop(context);
  //         },
  //         onError: (error) {
  //           print(error);
  //           Navigator.pop(context);
  //         },
  //         onCancel: () {
  //           print('cancelled:');
  //           Navigator.pop(context);
  //         },
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final bool isSmallScreen = screenSize.width < 600;
    final bool isVerySmallScreen = screenSize.width < 400;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Container(
              color: FreshceryColors.grey200,
              padding: EdgeInsets.only(top: 20, bottom: 100),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 5 : 10,
                    ),
                    height: isSmallScreen ? 70 : 50,
                    child: isSmallScreen
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cartData.length.toString() + " Items",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: FreshceryColors.primaryDark,
                                ),
                              ),
                              SizedBox(height: 5),
                              GestureDetector(
                                onTap: _showAddressForm,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "Address: $address",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: FreshceryColors.grey700,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Icon(
                                      Icons.location_on_outlined,
                                      color: FreshceryColors.primaryDark,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              Text(
                                cartData.length.toString() + " Items",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: FreshceryColors.primaryDark,
                                ),
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: _showAddressForm,
                                child: Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      "Address:  $address",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: FreshceryColors.grey700,
                                      ),
                                    ),
                                    Icon(
                                      Icons.location_on_outlined,
                                      color: FreshceryColors.primaryDark,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                  ),
                  Divider(color: FreshceryColors.primary, thickness: 1.5),
                  SizedBox(height: 10),
                  // Cart items would be listed here
                  // Replace the entire cart items section with this:
                  cartData.isEmpty
                      ? SizedBox(
                          height: 200,
                          child: Center(
                            child: Text(
                              "Empty Cart!",
                              style: TextStyle(
                                color: FreshceryColors.grey600,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        )
                      : Column(
                          children: List.generate(cartData.length, (index) {
                            final item = cartData[index];
                            return Container(
                              height: isSmallScreen ? 150 : 120,
                              margin: EdgeInsets.symmetric(
                                horizontal: isSmallScreen ? 5 : 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: FreshceryColors.grey200,
                              ),
                              child: Container(
                                padding: EdgeInsets.all(isSmallScreen ? 5 : 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      blurRadius: 5,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: isSmallScreen ? 70 : 90,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: AspectRatio(
                                          aspectRatio: 1,
                                          child: Image.network(
                                            url +
                                                "lib/product/${item.product?.image}",
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return Image.asset(
                                                    "assets/img/product/${item.product?.image}",
                                                    fit: BoxFit.cover,
                                                  );
                                                },
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: isSmallScreen ? 15 : 30),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.product?.title ??
                                                "Product Name",
                                            style: TextStyle(
                                              fontSize: isSmallScreen ? 16 : 18,
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  FreshceryColors.textPrimary,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            "\$${(item.product!.price * item.proQty).toStringAsFixed(2)}",
                                            style: TextStyle(
                                              fontSize: isSmallScreen ? 14 : 16,
                                              color: FreshceryColors.primary,
                                            ),
                                          ),
                                          SizedBox(height: 5),
                                          Row(
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  // Decrease quantity
                                                  if (item.proQty > 1) {
                                                    setState(() {
                                                      item.proQty--;
                                                      calculatePrice();
                                                    });
                                                  }
                                                },
                                                icon: Icon(
                                                  Icons.remove_circle_outline,
                                                  color:
                                                      FreshceryColors.primary,
                                                  size: isSmallScreen ? 20 : 24,
                                                ),
                                              ),
                                              Text(
                                                "${item.proQty}",
                                                style: TextStyle(
                                                  fontSize: isSmallScreen
                                                      ? 16
                                                      : 18,
                                                  color: FreshceryColors
                                                      .textPrimary,
                                                ),
                                              ),
                                              IconButton(
                                                onPressed: () {
                                                  // Increase quantity
                                                  setState(() {
                                                    item.proQty++;
                                                    calculatePrice();
                                                  });
                                                },
                                                icon: Icon(
                                                  Icons.add_circle_outline,
                                                  color:
                                                      FreshceryColors.primary,
                                                  size: isSmallScreen ? 20 : 24,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.delete,
                                        color: FreshceryColors.error,
                                        size: isSmallScreen ? 30 : 40,
                                      ),
                                      onPressed: () {
                                        // Remove item
                                        setState(() {
                                          removeItem(item.id);
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),

                  Divider(color: FreshceryColors.primary, thickness: 1.5),
                  SizedBox(height: 10),
                  // Assurance Section
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 10.0 : 20.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Freshcery",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 20 : 25,
                                fontWeight: FontWeight.bold,
                                color: FreshceryColors.primary,
                              ),
                            ),
                            Text(
                              " Assurance",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 20 : 25,
                                fontWeight: FontWeight.bold,
                                color: FreshceryColors.grey900,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.wallet,
                              color: FreshceryColors.primary,
                              size: isSmallScreen ? 24 : 30,
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Safe Payment",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 16 : 20,
                                      fontWeight: FontWeight.bold,
                                      color: FreshceryColors.grey900,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "We ensure your transactions are protected every step of the way.",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 12 : 14,
                                      color: FreshceryColors.grey700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lock,
                              color: FreshceryColors.primary,
                              size: isSmallScreen ? 24 : 30,
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Security & Privacy",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 16 : 20,
                                      fontWeight: FontWeight.bold,
                                      color: FreshceryColors.grey900,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "We safeguard your personal details with utmost care.",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 12 : 14,
                                      color: FreshceryColors.grey700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.handshake,
                              color: FreshceryColors.primary,
                              size: isSmallScreen ? 24 : 30,
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Buyer Protection",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 16 : 20,
                                      fontWeight: FontWeight.bold,
                                      color: FreshceryColors.grey900,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "Get \$10 voucher for delays, or a refund if your item is damage or lost in transit.",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 12 : 14,
                                      color: FreshceryColors.grey700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                      ],
                    ),
                  ),
                  Divider(color: FreshceryColors.primary, thickness: 1.5),
                  SizedBox(height: 10),
                  Text(
                    "More Products",
                    style: TextStyle(
                      fontSize: isSmallScreen ? 20 : 24,
                      fontWeight: FontWeight.bold,
                      color: FreshceryColors.primary,
                    ),
                  ),

                  SizedBox(height: 15),

                  // Products Grid
                  Padding(
                    padding: EdgeInsets.all(isSmallScreen ? 5.0 : 10.0),
                    child: GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isVerySmallScreen
                            ? 1
                            : isSmallScreen
                            ? 2
                            : 2,
                        crossAxisSpacing: isSmallScreen ? 10 : 15,
                        mainAxisSpacing: isSmallScreen ? 10 : 15,
                        childAspectRatio: isVerySmallScreen
                            ? 1.2
                            : isSmallScreen
                            ? 0.65
                            : 0.7,
                      ),
                      itemCount: moreProduct.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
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
                                  url +
                                      "lib/product/${moreProduct[index].image}",
                                  width: double.infinity,
                                  height: isSmallScreen ? 100 : 120,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      height: isSmallScreen ? 100 : 120,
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

                              Padding(
                                padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      moreProduct[index].title,
                                      style: TextStyle(
                                        fontSize: isSmallScreen ? 14 : 16,
                                        fontWeight: FontWeight.bold,
                                        color: FreshceryColors.textPrimary,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    SizedBox(height: 5),

                                    Text(
                                      "\$${moreProduct[index].price.toStringAsFixed(2)}",
                                      style: TextStyle(
                                        fontSize: isSmallScreen ? 16 : 18,
                                        fontWeight: FontWeight.bold,
                                        color: FreshceryColors.primary,
                                      ),
                                    ),

                                    SizedBox(height: 8),

                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ProductDetail(
                                              product: moreProduct[index],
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
                                      child: Text(
                                        "Add to Cart",
                                        style: TextStyle(
                                          fontSize: isSmallScreen ? 14 : 16,
                                        ),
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
                ],
              ),
            ),
          ),

          // Floating Checkout Section
          if (cartData.isNotEmpty)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.all(isSmallScreen ? 15 : 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: isSmallScreen
                    ? Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total:",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '\$$total',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4CAF50),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                // paymentForm();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4CAF50),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                "Checkout",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total:",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '\$10.00',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4CAF50),
                            ),
                          ),
                          SizedBox(
                            width: 200,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                // paymentForm();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4CAF50),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                "Checkout",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
        ],
      ),
    );
  }
}
