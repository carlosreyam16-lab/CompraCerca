class FoodItem {
  const FoodItem({required this.id,required this.name,required this.quantity,required this.unit,required this.expiry});
  final String id,name,unit; final int quantity; final DateTime expiry;
  Map<String,dynamic> toJson()=>{'id':id,'name':name,'quantity':quantity,'unit':unit,'expiry':expiry.toIso8601String()};
  factory FoodItem.fromJson(Map<String,dynamic> j)=>FoodItem(id:j['id'],name:j['name'],quantity:j['quantity'],unit:j['unit'],expiry:DateTime.parse(j['expiry']));
}
