import 'package:flutter/material.dart';
import '../models/food_item.dart';import '../services/storage_service.dart';
import 'home_screen.dart';import 'foods_screen.dart';import 'recipes_screen.dart';import 'shopping_screen.dart';
class MainScreen extends StatefulWidget{const MainScreen({super.key});@override State<MainScreen> createState()=>_MainScreenState();}
class _MainScreenState extends State<MainScreen>{
 final store=StorageService();int tab=0;bool loading=true;List<FoodItem> foods=[];List<String> shopping=[];
 @override void initState(){super.initState();load();}
 Future<void> load()async{final f=await store.loadFoods(),s=await store.loadShopping();if(!mounted)return;setState((){foods=f;shopping=s;loading=false;});await store.saveFoods(foods);await store.saveShopping(shopping);}
 Future<void> addFood()async{
  final name=TextEditingController(),qty=TextEditingController(text:'1'),unit=TextEditingController(text:'unidades');DateTime expiry=DateTime.now().add(const Duration(days:7));
  final ok=await showDialog<bool>(context:context,builder:(ctx)=>StatefulBuilder(builder:(ctx,ds)=>AlertDialog(title:const Text('Agregar alimento'),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
   TextField(controller:name,decoration:const InputDecoration(labelText:'Nombre')),
   TextField(controller:qty,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Cantidad')),
   TextField(controller:unit,decoration:const InputDecoration(labelText:'Unidad')),
   TextButton.icon(icon:const Icon(Icons.calendar_month),label:Text('Vence: ${expiry.day}/${expiry.month}/${expiry.year}'),onPressed:()async{final d=await showDatePicker(context:ctx,initialDate:expiry,firstDate:DateTime.now().subtract(const Duration(days:365)),lastDate:DateTime.now().add(const Duration(days:3650)));if(d!=null)ds(()=>expiry=d);})
  ])),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('Cancelar')),FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('Guardar'))])));
  if(ok==true&&name.text.trim().isNotEmpty){setState(()=>foods.add(FoodItem(id:DateTime.now().microsecondsSinceEpoch.toString(),name:name.text.trim(),quantity:int.tryParse(qty.text)??1,unit:unit.text.trim(),expiry:expiry)));await store.saveFoods(foods);}
 }
 Future<void> addShopping()async{final c=TextEditingController();final ok=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(title:const Text('Añadir producto'),content:TextField(controller:c),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('Cancelar')),FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('Añadir'))]));if(ok==true&&c.text.trim().isNotEmpty){setState(()=>shopping.add(c.text.trim()));await store.saveShopping(shopping);}}
 @override Widget build(BuildContext context){if(loading)return const Scaffold(body:Center(child:CircularProgressIndicator()));
 final pages=[HomeScreen(foods:foods,go:(i)=>setState(()=>tab=i)),FoodsScreen(foods:foods,remove:(f)async{setState(()=>foods.removeWhere((x)=>x.id==f.id));await store.saveFoods(foods);}),RecipesScreen(foods:foods),ShoppingScreen(items:shopping,changed:(v)async{setState(()=>shopping=v);await store.saveShopping(shopping);})];
 return Scaffold(body:SafeArea(child:IndexedStack(index:tab,children:pages)),
 floatingActionButton:tab==1?FloatingActionButton.extended(onPressed:addFood,icon:const Icon(Icons.add),label:const Text('Agregar alimento')):tab==3?FloatingActionButton.extended(onPressed:addShopping,icon:const Icon(Icons.add),label:const Text('Añadir producto')):null,
 bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(i)=>setState(()=>tab=i),destinations:const[
 NavigationDestination(icon:Icon(Icons.home_outlined),label:'Inicio'),NavigationDestination(icon:Icon(Icons.kitchen_outlined),label:'Alimentos'),NavigationDestination(icon:Icon(Icons.restaurant_menu),label:'Recetas'),NavigationDestination(icon:Icon(Icons.shopping_cart_outlined),label:'Compras')]));
 }
}
