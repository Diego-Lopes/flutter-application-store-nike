import 'package:flutter/material.dart';
import 'package:flutter_application_store_nike/models/shoe.dart';

class Cart extends ChangeNotifier {
  // list of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Air Jordan 1 low SE',
      price: '1299.99',
      description:
          'Sempre na moda, sempre novo. O Air Jordan 1 Low oferece um pouco da história da Jordan sem abrir a mão do conforto.',
      imagePath: 'lib/images/08142015A2.avif',
    ),
    Shoe(
      name: 'Air Jordan 1 low SE',
      price: '1199.99',
      description:
          'Calce um tênis grandioso: AJ1. Esta edição especial foi fabricada em couro de qualidade, com um amortecimento Nike Air confortável e detalhes Jordan exclusivos.',
      imagePath: 'lib/images/05836415A1.avif',
    ),
    Shoe(
      name: 'Air Jordan 1 High OG',
      price: '1599.99',
      description:
          'O tratamento vintage contribui para a nostalgia: como se tivesse guardado este par desde 1985.',
      imagePath: 'lib/images/09758415A1.avif',
    ),
  ];

  // list of items in user cart
  List<Shoe> userCart = [];

  // get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
