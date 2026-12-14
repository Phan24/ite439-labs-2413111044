class Product {
  //fields
  final String id;
  final String name;
  final double price;
  final int stock;

  //Constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  String shippingLabel() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  //getter method
  bool get isInstrock => stock > 0;

  String get priceWithVat => (price * 1.07).toStringAsFixed(2);
} //end of class Product

class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });
  @override
  String shippingLabel() => 'ส่งฟรีทุกกรณี';
}

void main() {
  //กำหนด object เพื่อเรืยกใช้ fields จาก class Product
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32900, stock: 5);

  //แสดงผลข้อมูลประจำ object
  print(mouse.name);
  print(laptop.name);

  //เรียกใช method  toString()
  print(mouse); //print(mouse.toString())
  print(laptop.shippingLabel());

  //เรียกใช้ getter method
  print(mouse.isInstrock);
  print(laptop.priceWithVat);

  //กำหนด object ของ class book
  final book = Book(
    id: 'b1',
    name: 'เรียน Flutter ง่ายนิดเดียว',
    price: 450,
    stock: 3,
    author: 'Pote',
  );

  print(book.isInstrock);
  final cart = <Product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} -> ${item.shippingLabel()}');
  }
} // end of main() method
