import 'package:flutter/material.dart';
import 'package:freshcery/Model/DTO/cartDTO.dart';
import 'package:freshcery/Model/productModel.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Services/Api/cartApi.dart';
import 'package:freshcery/Services/Api/productApi.dart';
import 'package:freshcery/Services/SharedPref/userSharedPref.dart';
import 'package:freshcery/const/global.dart';

class ProductDetail extends StatefulWidget {
  final Product product;
  ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  late List<Product> filterProduct = [];
  ProductApiHandler productApiHandler = ProductApiHandler();
  CartapiHandler cartapiHandler = CartapiHandler();

  void getProductByCategory() async {
    var allProduct = await productApiHandler.getProducts();
    var filterProducts = allProduct.where((product) {
      return product.categoryId == widget.product.categoryId &&
          product.id != widget.product.id;
    }).toList();
    setState(() {
      filterProduct = filterProducts;
    });
  }

  void addToCart() async {
    Usersharedpref usersharedpref = Usersharedpref();
    int? userId = await usersharedpref.getUserId();
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(
            child: Text(
              "Product Added To Cart!",
              style: TextStyle(color: FreshceryColors.background),
            ),
          ),
          backgroundColor: FreshceryColors.error,
        ),
      );
    } else {
      CartDTO cartDTO = CartDTO(
        id: 0,
        userId: userId,
        proId: widget.product.id,
        proQty: quantity,
        product: ProductDTO(
          id: widget.product.id,
          title: widget.product.title,
          price: widget.product.price,
          image: widget.product.image.toString(),
        ),
      );
      var response = await cartapiHandler.addToCart(cart: cartDTO);
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                "Product Added To Cart!",
                style: TextStyle(color: FreshceryColors.background),
              ),
            ),
            backgroundColor: FreshceryColors.primary,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                "An Unknown Error Accured!",
                style: TextStyle(color: FreshceryColors.background),
              ),
            ),
            backgroundColor: FreshceryColors.error,
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getProductByCategory();
  }

  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: FreshceryColors.grey300,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: FreshceryColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.20),
          child: Text(
            "Add to cart",
            style: TextStyle(
              color: FreshceryColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: FreshceryColors.grey200,
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: FreshceryColors.primary.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: isSmallScreen
                    ? Column(
                        children: [
                          // Image section
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20.0),
                            child: Image.network(
                              url +
                                  "lib/product/" +
                                  widget.product.image.toString(),
                              width: screenWidth * 0.6,
                              height: screenWidth * 0.6,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 20),
                          // Details section
                          _buildProductDetails(screenWidth),
                        ],
                      )
                    : Row(
                        children: [
                          // Image section
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20.0),
                            child: Image.network(
                              url +
                                  "lib/product/" +
                                  widget.product.image.toString(),
                              width: isPortrait
                                  ? screenWidth * 0.4
                                  : screenWidth * 0.3,
                              height: isPortrait
                                  ? screenWidth * 0.4
                                  : screenWidth * 0.3,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 20),
                          // Details section
                          Expanded(child: _buildProductDetails(screenWidth)),
                        ],
                      ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  widget.product.description.trimLeft(),
                  style: TextStyle(
                    fontSize: screenWidth * 0.04,
                    color: Colors.black87,
                  ),
                ),
              ),
              Divider(height: 40, color: Colors.grey),
              SizedBox(height: 30),

              // Related Product Section
              Text(
                "Related Product",
                style: TextStyle(
                  fontSize: screenWidth * 0.06,
                  fontWeight: FontWeight.bold,
                  color: FreshceryColors.primary,
                ),
              ),

              SizedBox(height: 20),

              // Products Grid
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isSmallScreen ? 2 : 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: isSmallScreen ? 0.7 : 0.8,
                ),
                itemCount: filterProduct.length,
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
                        // Product Image
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          child: Image.network(
                            url +
                                "lib/product/" +
                                filterProduct[index].image.toString(),
                            width: double.infinity,
                            height: isSmallScreen ? 120 : 150,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: isSmallScreen ? 120 : 150,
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
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product Name
                              Text(
                                filterProduct[index].title,
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 14 : 16,
                                  fontWeight: FontWeight.bold,
                                  color: FreshceryColors.textPrimary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),

                              SizedBox(height: 5),

                              // Product Price
                              Text(
                                "\$" + filterProduct[index].price.toString(),
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 16 : 18,
                                  fontWeight: FontWeight.bold,
                                  color: FreshceryColors.primary,
                                ),
                              ),

                              SizedBox(height: 10),

                              // Add to Cart Button
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetail(
                                        product: filterProduct[index],
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: FreshceryColors.primary,
                                  foregroundColor: Colors.white,
                                  minimumSize: Size(double.infinity, 40),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  "Add to Cart",
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 12 : 14,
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductDetails(double screenWidth) {
    final isSmallScreen = screenWidth < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            widget.product.title,
            style: TextStyle(
              fontSize: isSmallScreen ? 22 : 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            IconButton(
              onPressed: () {
                if (quantity > 1) {
                  setState(() {
                    quantity--;
                  });
                }
              },
              icon: Icon(Icons.remove_circle_outline),
            ),
            Container(
              width: 50,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(color: FreshceryColors.grey900, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  quantity.toString(),
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  quantity++;
                });
              },
              icon: Icon(Icons.add_circle_outline),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          '\$ ${(widget.product.price * quantity).toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isSmallScreen ? 18 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            addToCart();
            Navigator.pop(context, true);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: FreshceryColors.primary,
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 15 : 20,
              vertical: isSmallScreen ? 12 : 15,
            ),
            textStyle: TextStyle(
              fontSize: isSmallScreen ? 14 : 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add_shopping_cart,
                color: Colors.white,
                size: isSmallScreen ? 18 : 24,
              ),
              SizedBox(width: 5),
              Text('Add to Cart', style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ],
    );
  }
}
