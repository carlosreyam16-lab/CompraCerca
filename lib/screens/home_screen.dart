import 'package:flutter/material.dart';import '../models/food_item.dart';import '../widgets/food_tile.dart';
class HomeScreen extends StatelessWidget{const HomeScreen({super.key,required this.foods,required this.go});final List<FoodItem> foods;final ValueChanged<int> go;
 @override Widget build(BuildContext context){final urgent=foods.where((f)=>daysUntil(f.expiry)<=3).toList()..sort((a,b)=>daysUntil(a.expiry).compareTo(daysUntil(b.expiry)));
 return ListView(padding:const EdgeInsets.all(18),children:[
 const Text('¡Hola! 👋',style:TextStyle(fontSize:28,fontWeight:FontWeight.bold,color:Color(0xFF174B38))),const Text('Tu despensa está en orden'),
 const SizedBox(height:18),Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:const Color(0xFF267653),borderRadius:BorderRadius.circular(20)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('RESUMEN',style:TextStyle(color:Colors.white70)),const SizedBox(height:10),Row(children:[Text('${foods.length} productos',style:const TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(width:22),Text('${urgent.length} por vencer',style:const TextStyle(color:Colors.white))]),const SizedBox(height:10),const Text('ORGANIZA · PREVIENE · APROVECHA',style:TextStyle(color:Colors.white70))])),
 const SizedBox(height:22),Row(children:[const Expanded(child:Text('Próximos a vencer',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold))),TextButton(onPressed:()=>go(1),child:const Text('Ver todos'))]),
 if(urgent.isEmpty)const Text('No tienes productos próximos a vencer.'),...urgent.take(4).map((f)=>FoodTile(food:f)),
 const SizedBox(height:18),const Text('Accesos rápidos',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
 Wrap(spacing:8,children:[ActionChip(avatar:const Icon(Icons.kitchen),label:const Text('Alimentos'),onPressed:()=>go(1)),ActionChip(avatar:const Icon(Icons.restaurant),label:const Text('Recetas'),onPressed:()=>go(2)),ActionChip(avatar:const Icon(Icons.shopping_basket),label:const Text('Compras'),onPressed:()=>go(3))])
 ]);}
}
