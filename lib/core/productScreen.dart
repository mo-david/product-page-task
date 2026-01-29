import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/bloc/product_bloc.dart';
import '/bloc/product_event.dart';
import '/bloc/product_state.dart';
import 'product.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, toolbarHeight: 0),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  for (int i = 0; i < state.products.length; i += 2)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _productCustomWidget(state.products[i]),
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: i + 1 < state.products.length
                                ? _productCustomWidget(state.products[i + 1])
                                : Container(),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          } else if (state is ProductError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else {
            return const Center(child: Text('Something went wrong'));
          }
        },
      ),
    );
  }
}

Widget _productCustomWidget(Product product) {
  return Container(
    margin: const EdgeInsets.only(top: 4.0),
    child: AspectRatio(
      aspectRatio: 0.8,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Image.network(
                      product.image,
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 5.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          product.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFF311B92),
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                          ),
                        ),

                        Text(
                          product.description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Color(0xFF311B92),
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                          ),
                        ),

                        Text(
                          'EGP ${product.price}',
                          style: const TextStyle(
                            color: Color(0xFF311B92),
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              "Review (${product.ratings.rate})",
                              style: TextStyle(
                                color: Color(0xFF311B92),
                                fontSize: 14,
                              ),
                            ),
                            Icon(Icons.star, size: 14, color: Colors.amber),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 10,
            right: 10,
            child: Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 2)],
              ),
              child: const Icon(
                Icons.favorite_border,
                size: 18,
                color: Colors.blue,
              ),
            ),
          ),

          Positioned(
            bottom: 10,
            right: 10,
            child: Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Colors.indigo,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, size: 20, color: Colors.white),
            ),
          ),
        ],
      ),
    ),
  );
}
