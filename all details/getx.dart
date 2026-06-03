import 'package:get/get.dart';


 
class CartItem {
  final String pic;
  final String name;
  final int amt;
  RxInt quantity;

  CartItem({
    required this.pic,
    required this.name,
    required this.amt,
    int quantity = 1,
  }) : quantity = quantity.obs;
} 


class DataController extends GetxController {
  var name = ''.obs;
   var amt = ''.obs;
    var pic= ''.obs;

  void updateData(String valueN, int valueA, String valueP) {
    name.value= valueN;
    amt.value = "$valueA";
   pic.value = valueP;
  }



////////////////////////////////////////////////////////////////////////////////////////







 var cartItems = <CartItem>[].obs;
 var total=''.obs;
 var ctotal =''.obs;

 void price(int price){

  total.value="${price+37}";


 }




  void addItem(CartItem item) {
    final index = cartItems.indexWhere((i) => i.name == item.name);
    if (index >= 0) {
      cartItems[index].quantity++;
      cartItems.refresh();
      
     
    } else {
      
      cartItems.add(item);
    }
  }
  //  void increaseQuantity(String name) {
  //   final index = cartItems.indexWhere((i) => i.name == name);
  //   if (index >= 0) {
  //     cartItems[index].quantity++;
  //     cartItems.refresh();
  //   }
  // }
    void remove(CartItem item) {
    final index = cartItems.indexWhere((i) => i.name ==item.name);
    if (index >= 0 && cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
      cartItems.refresh();
    } else {
      cartItems.remove(item);
    }
  }



  void removeItem(String name) {
  
   
   cartItems.removeWhere((item) => item.name == name);
    Get.snackbar('Removed', '$name removed from cart');
  }


  // double get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price * item.quantity);
  // int get totalQuantity => cartItems.fold(0, (sum, item) => sum + item.quantity);

  void clearCart() {
    cartItems.clear();
  }
  var hname=''.obs;



  
}
















 

  





