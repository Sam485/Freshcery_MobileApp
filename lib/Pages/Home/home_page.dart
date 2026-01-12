import 'package:flutter/material.dart';
import 'package:freshcery/Model/categoryModel.dart';
import 'package:freshcery/Model/productModel.dart';
import 'package:freshcery/const/ThemeColor.dart';
import 'package:freshcery/Pages/Home/product_detail.dart';
import 'package:freshcery/Services/Api/cartApi.dart';
import 'package:freshcery/Services/Api/categoryApi.dart';
import 'package:freshcery/Services/Api/productApi.dart';
import 'package:freshcery/Services/SharedPref/userSharedPref.dart';
import 'package:freshcery/const/global.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ProductApiHandler productApiHandler = ProductApiHandler();
  CategoryApiHandler categoryApiHandler = CategoryApiHandler();
  CartapiHandler cartapiHandler = CartapiHandler();
  Usersharedpref usersharedpref = Usersharedpref();

  late List<Category> cateData = [];
  late List<Product> proData = [];
  late List<Product> filteredProducts = [];
  late var cartData = [];

  // For search functionality
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  void getData() async {
    proData = await productApiHandler.getProducts();
    cateData = await categoryApiHandler.getCategories();
    // Initialize filtered products with all products
    filteredProducts = List.from(proData);
    int? userId = await usersharedpref.getUserId();
    var data = await cartapiHandler.getCarts();
    cartData = data.where((cart) {
      return cart.userId == userId;
    }).toList();
    setState(() {});
  }

  bool isProductInCart(Product product) {
    return cartData.any((cartItem) => cartItem.proId == product.id);
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  int selectedCategoryIndex = 0;

  // Filter products by category
  void filterProductsByCategory(int categoryIndex) {
    setState(() {
      selectedCategoryIndex = categoryIndex;

      if (categoryIndex == 0) {
        // Show all products
        filteredProducts = List.from(proData);
      } else {
        // Get the selected category
        final selectedCategory = cateData[categoryIndex - 1];
        // Filter products by category
        filteredProducts = proData.where((product) {
          return product.categoryId == selectedCategory.id;
        }).toList();
      }

      // Apply search filter if there's a search query
      if (_searchQuery.isNotEmpty) {
        filteredProducts = filteredProducts.where((product) {
          return product.title.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
        }).toList();
      }
    });
  }

  // Filter products by search query
  void filterProductsBySearch(String query) {
    setState(() {
      _searchQuery = query;

      if (query.isEmpty) {
        // If search query is empty, show products based on category filter
        if (selectedCategoryIndex == 0) {
          filteredProducts = List.from(proData);
        } else {
          final selectedCategory = cateData[selectedCategoryIndex];
          filteredProducts = proData.where((product) {
            return product.categoryId == selectedCategory.id;
          }).toList();
        }
      } else {
        // Filter by both category and search query
        if (selectedCategoryIndex == 0) {
          filteredProducts = proData.where((product) {
            return product.title.toLowerCase().contains(query.toLowerCase());
          }).toList();
        } else {
          final selectedCategory = cateData[selectedCategoryIndex];
          filteredProducts = proData.where((product) {
            return product.categoryId == selectedCategory.id &&
                product.title.toLowerCase().contains(query.toLowerCase());
          }).toList();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final bool isSmallScreen = screenSize.width < 600;
    final bool isVerySmallScreen = screenSize.width < 400;
    final double horizontalPadding = isSmallScreen ? 15.0 : 20.0;

    return SingleChildScrollView(
      child: Container(
        color: FreshceryColors.grey200,
        padding: EdgeInsets.only(
          top: isSmallScreen ? 30 : 50,
          left: horizontalPadding,
          right: horizontalPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              padding: EdgeInsets.all(isSmallScreen ? 4 : 5),
              decoration: BoxDecoration(
                color: FreshceryColors.grey300,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: filterProductsBySearch,
                style: TextStyle(fontSize: isSmallScreen ? 16 : 18),
                textAlign: TextAlign.start,
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: Icon(
                    Icons.search,
                    color: Colors.grey,
                    size: isSmallScreen ? 20 : 24,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 12 : 15,
                    vertical: isSmallScreen ? 10 : 12,
                  ),
                ),
              ),
            ),

            SizedBox(height: isSmallScreen ? 15 : 20),

            // Category Title
            Text(
              "Category",
              style: TextStyle(
                fontSize: isSmallScreen ? 24 : 30,
                fontWeight: FontWeight.bold,
                color: FreshceryColors.primary,
              ),
            ),

            SizedBox(height: isSmallScreen ? 15 : 20),

            // Horizontal Category List
            SizedBox(
              height: isSmallScreen ? 100 : 120, // Responsive height
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: cateData.length + 1, // +1 for "All" category
                itemBuilder: (BuildContext context, int index) {
                  // First item is "All" category
                  if (index == 0) {
                    return GestureDetector(
                      onTap: () {
                        filterProductsByCategory(0);
                      },
                      child: Container(
                        width: isSmallScreen ? 85 : 100,
                        margin: EdgeInsets.only(right: isSmallScreen ? 10 : 15),
                        decoration: BoxDecoration(
                          color: selectedCategoryIndex == 0
                              ? FreshceryColors.primary.withOpacity(0.2)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selectedCategoryIndex == 0
                                ? FreshceryColors.primary
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: isSmallScreen ? 50 : 60,
                              height: isSmallScreen ? 50 : 60,
                              decoration: BoxDecoration(
                                color: FreshceryColors.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.all_inclusive,
                                color: FreshceryColors.primary,
                                size: isSmallScreen ? 24 : 28,
                              ),
                            ),
                            SizedBox(height: isSmallScreen ? 5 : 8),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4),
                              child: Text(
                                "All",
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 12 : 14,
                                  fontWeight: FontWeight.w500,
                                  color: FreshceryColors.textPrimary,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  // Adjust index for category data (since we added "All" at index 0)
                  final categoryIndex = index - 1;

                  return GestureDetector(
                    onTap: () {
                      filterProductsByCategory(index);
                    },
                    child: Container(
                      width: isSmallScreen ? 85 : 100,
                      margin: EdgeInsets.only(right: isSmallScreen ? 10 : 15),
                      decoration: BoxDecoration(
                        color: selectedCategoryIndex == index
                            ? FreshceryColors.primary.withOpacity(0.2)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: selectedCategoryIndex == index
                              ? FreshceryColors.primary
                              : Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Category Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.network(
                              url +
                                  "lib/product/" +
                                  cateData
                                      .elementAt(categoryIndex)
                                      .image
                                      .toString(),
                              width: isSmallScreen ? 50 : 60,
                              height: isSmallScreen ? 50 : 60,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: isSmallScreen ? 50 : 60,
                                  height: isSmallScreen ? 50 : 60,
                                  color: Colors.grey.shade200,
                                  child: Icon(
                                    Icons.image,
                                    color: Colors.grey,
                                    size: isSmallScreen ? 20 : 24,
                                  ),
                                );
                              },
                            ),
                          ),

                          SizedBox(height: isSmallScreen ? 5 : 8),

                          // Category Name
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            child: Text(
                              cateData.elementAt(categoryIndex).name,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 12 : 14,
                                fontWeight: FontWeight.w500,
                                color: FreshceryColors.textPrimary,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: isSmallScreen ? 20 : 30),

            // Popular Products Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (selectedCategoryIndex == 0)
                  Text(
                    "Popular Products",
                    style: TextStyle(
                      fontSize: isSmallScreen ? 20 : 24,
                      fontWeight: FontWeight.bold,
                      color: FreshceryColors.primary,
                    ),
                  )
                else
                  Text(
                    cateData.elementAt(selectedCategoryIndex - 1).name,
                    style: TextStyle(
                      fontSize: isSmallScreen ? 20 : 24,
                      fontWeight: FontWeight.bold,
                      color: FreshceryColors.primary,
                    ),
                  ),

                if (filteredProducts.isNotEmpty)
                  Text(
                    "${filteredProducts.length} products",
                    style: TextStyle(
                      fontSize: isSmallScreen ? 14 : 16,
                      color: Colors.grey,
                    ),
                  ),
              ],
            ),

            SizedBox(height: isSmallScreen ? 15 : 20),

            // Products Grid or Empty State
            if (filteredProducts.isEmpty)
              Container(
                height: 200,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 50, color: Colors.grey),
                    SizedBox(height: 10),
                    Text(
                      "No products found",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Try a different search or category",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isVerySmallScreen ? 1 : 2,
                  crossAxisSpacing: isSmallScreen ? 10 : 15,
                  mainAxisSpacing: isSmallScreen ? 10 : 15,
                  childAspectRatio: isVerySmallScreen
                      ? 0.9
                      : (isSmallScreen ? 0.65 : 0.7),
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: isProductInCart(filteredProducts[index])
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetail(
                                  product: filteredProducts.elementAt(index),
                                ),
                              ),
                            );
                          },
                    child: Container(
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
                                  "/lib/product/" +
                                  filteredProducts
                                      .elementAt(index)
                                      .image
                                      .toString(),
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
                                // Product Name
                                Text(
                                  filteredProducts.elementAt(index).title,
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
                                  "\$${(filteredProducts.elementAt(index).price).toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : 18,
                                    fontWeight: FontWeight.bold,
                                    color: FreshceryColors.primary,
                                  ),
                                ),

                                SizedBox(height: isSmallScreen ? 8 : 10),

                                // Add to Cart Button
                                ElevatedButton(
                                  onPressed:
                                      isProductInCart(
                                        filteredProducts.elementAt(index),
                                      )
                                      ? null // Disable button if product is in cart
                                      : () async {
                                          // Navigate to product detail when adding to cart
                                          final result = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ProductDetail(
                                                    product: filteredProducts
                                                        .elementAt(index),
                                                  ),
                                            ),
                                          );

                                          if (result == true) {
                                            getData(); // Refresh your data
                                          }
                                        },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        isProductInCart(
                                          filteredProducts.elementAt(index),
                                        )
                                        ? Colors
                                              .grey // Grey color when disabled
                                        : FreshceryColors
                                              .primary, // Primary color when enabled
                                    foregroundColor: Colors.white,
                                    minimumSize: Size(
                                      double.infinity,
                                      isSmallScreen ? 35 : 40,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    isProductInCart(
                                          filteredProducts.elementAt(index),
                                        )
                                        ? "Added to Cart" // Different text when in cart
                                        : "Add to Cart",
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
                    ),
                  );
                },
              ),

            SizedBox(
              height: isSmallScreen ? 20 : 30,
            ), // Responsive bottom padding
          ],
        ),
      ),
    );
  }
}
