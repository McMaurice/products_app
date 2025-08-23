import 'package:flutter/material.dart';
import 'package:products_app/services/connection_service.dart';
import 'package:products_app/services/product/product_list_service.dart';
import 'package:products_app/widgets/status_message.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late ConnectionService connectionService;
  //late ProductService productListService;
  final ProductListService productListService = ProductListService();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // AFTER
    connectionService = ConnectionService(productListService);
    connectionService.watchConnectivity(productListService);
    // Check scrol and retrive products
    scrollController.addListener(() {
      if (scrollController.offset ==
              scrollController.position.maxScrollExtent &&
          !productListService.isProductLoading) {
        // Load 10 more products
        // TODO: Implement product loading logic
      }
    });
  }

  @override
  void dispose() {
    // BEFORE
    super.dispose();
  }

  Future<bool> checkInternetConnection() async {
    final hasConnection = await connectionService.isInternetConnectionAvailable(productListService);
    productListService.internetConnectionAvailability = hasConnection;

    if (!hasConnection) {
      productListService.isProductLoading = false;
      productListService.addProductError('No internet connection available');
    }

    return hasConnection;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: SafeArea(
        child: StreamBuilder(
          initialData: const [],
          stream: productListService.getProductsList,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (!productListService.internetConnectionAvailability) {
              return const StatusMessage(
                message: 'Internet Connection Unavailable', 
                bannerMessage: 'none', 
                bannerColor: Colors.yellow, 
                textColor: Colors.black) ;
            }

            // TODO: Check snapshot connection

            return const Text('hello');
          },
        ),
      ),
    );
  }
}
