import 'package:flutter/material.dart';
import '../models/food_item.dart';
int daysUntil(DateTime d){final n=DateTime.now();return DateTime(d.year,d.month,d.day).difference(DateTime(n.year,n.month,n.day)).inDays;}
class FoodTile extends StatelessWidget {
 const FoodTile({super.key,required this.food,this.onDelete}); final FoodItem food; final VoidCallback? onDelete;
 @override Widget build(BuildContext context){
  final d=daysUntil(food.expiry), c=d<0?Colors.red:d<=3?Colors.orange:Colors.green;
  final label=d<0?'Vencido':d==0?'Vence hoy':d==1?'Vence mañana':'Vence en $d días';
  return Card(color:Colors.white,elevation:0,child:ListTile(
   leading:CircleAvatar(backgroundColor:c.withOpacity(.12),child:Icon(Icons.eco_outlined,color:c)),
   title:Text(food.name,style:const TextStyle(fontWeight:FontWeight.bold)),
   subtitle:Text('${food.quantity} ${food.unit} · $label',style:TextStyle(color:c)),
   trailing:onDelete==null?null:IconButton(icon:const Icon(Icons.delete_outline),onPressed:onDelete)));
 }
}
