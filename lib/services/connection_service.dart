import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'product/product_list_service.dart';

class ConnectionService {
  late StreamSubscription<List<ConnectivityResult>> connectivity;
  late ProductListService productListService;

  ConnectionService(ProductListService service) {
    productListService = service;
  }

  Future<bool> isInternetConnectionAvailable(ProductListService productListService) async {
  bool isConnectionAvailable = true;

  // Returns List<ConnectivityResult>
  var connectivityResults = await Connectivity().checkConnectivity();
  final status = connectivityResults.isNotEmpty ? connectivityResults.first : ConnectivityResult.none;

  if (status == ConnectivityResult.none) {
    isConnectionAvailable = false;
    productListService.internetConnectionAvailability = false;
    productListService.isProductLoading = false;
    productListService.addProductError('No internet connection available');
  } else {
    productListService.internetConnectionAvailability = true;
  }

  return isConnectionAvailable;
}


  watchConnectivity(ProductListService productListService) {
    connectivity = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      final status = results.isNotEmpty
          ? results.first
          : ConnectivityResult.none;

      switch (status) {
        case ConnectivityResult.none:
          productListService.internetConnectionAvailability = false;
          productListService.isProductLoading = false;
          productListService.addProductError(
            'No internet connection available',
          );
          break;
        default:
          productListService.internetConnectionAvailability = true;
          productListService.refreshCurrentListProducts();
      }
    });
  }

  void cancel() {
    connectivity.cancel();
  }
}
