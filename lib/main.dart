import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:oisis2/screens/start.dart';
import 'package:oisis2/supabase/supabase_manger.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseManger.init();
  runApp( GetMaterialApp(
    debugShowCheckedModeBanner: false,
    home: Start(),
  ));
}

