import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/food_item.dart';
class StorageService {
 static const fk='foods_v1', sk='shopping_v1';
 Future<List<FoodItem>> loadFoods() async {
  final p=await SharedPreferences.getInstance(); final raw=p.getString(fk);
  if(raw==null){final n=DateTime.now();return [
   FoodItem(id:'1',name:'Leche',quantity:1,unit:'caja',expiry:n.add(const Duration(days:1))),
   FoodItem(id:'2',name:'Tomates',quantity:4,unit:'unidades',expiry:n.add(const Duration(days:3))),
   FoodItem(id:'3',name:'Huevos',quantity:6,unit:'unidades',expiry:n.add(const Duration(days:7)))];}
  return (jsonDecode(raw) as List).map((e)=>FoodItem.fromJson(Map<String,dynamic>.from(e))).toList();
 }
 Future<void> saveFoods(List<FoodItem> v) async {final p=await SharedPreferences.getInstance();await p.setString(fk,jsonEncode(v.map((e)=>e.toJson()).toList()));}
 Future<List<String>> loadShopping() async {final p=await SharedPreferences.getInstance();final r=p.getString(sk);return r==null?['Arroz','Aceite','Manzanas','Detergente']:List<String>.from(jsonDecode(r));}
 Future<void> saveShopping(List<String> v) async {final p=await SharedPreferences.getInstance();await p.setString(sk,jsonEncode(v));}
}
