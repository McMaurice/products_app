import 'dart:async';

import 'package:products_app/models/product/product_model.dart';

class ProductListService {
  bool internetConnectionAvailability = true;
  bool isProductLoading = false;
  int skip = 0;
  List<ProductModel> productList = <ProductModel>[];

  final StreamController<List<ProductModel>> _productListController =
      StreamController<List<ProductModel>>.broadcast();
  Sink<List<ProductModel>> get _addProductsList => _productListController.sink;
  Stream<List<ProductModel>> get productListStream =>
      _productListController.stream;

  ProductListService() {
    startListeners();
  }

  void dispose() {
    _productListController.close();
  }

  void startListeners() {
    _productListController.stream.listen((product) {
      // Handle the product list updates here
      isProductLoading = false;
    });
  }

  void addProducts(List<ProductModel> addToProductList) {
    // Add products to the product list
    if (addToProductList.isNotEmpty) {
      isProductLoading = true;
      productList.addAll(addToProductList);
    }
    _addProductsList.add(productList);
  }

  void addProductError(String errorMessage) {
    // Handle product error
    isProductLoading = false;
    _productListController.addError(errorMessage);
  }

  void refreshCurrentListProducts() {
    // Reset the product list and skip counter
    _addProductsList.add(productList);
  }

  void clearProductList() {
    // Clear the product list
    productList.clear();
    skip = 0;
    _addProductsList.add([]);
  }
}
