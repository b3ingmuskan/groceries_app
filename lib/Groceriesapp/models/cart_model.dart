class CartModel {
  String name;
  String image;
  double price;
  int qty;

  CartModel({
    required this.name,
    required this.image,
    
    required this.price,
    this.qty = 1,
  });
}
