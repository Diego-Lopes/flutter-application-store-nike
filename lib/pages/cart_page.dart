import 'package:flutter/material.dart';
import 'package:flutter_application_store_nike/components/cart_item.dart';
import 'package:flutter_application_store_nike/models/cart.dart';
import 'package:flutter_application_store_nike/models/shoe.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // heading
            Text(
              'My Cart',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                itemCount: value.getUserCart().length,
                itemBuilder: (context, index) {
                  // get individual shoe
                  Shoe individual = value.getShoeList()[index];

                  // return the cart item
                  return CartItem(shoe: individual);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
