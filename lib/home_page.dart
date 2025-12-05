import 'package:flutter/material.dart';
import 'package:shared_prefence_dart/prefs_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController textCtrl = TextEditingController();
  final PrefsService prefs = PrefsService();
String savedName = "";
  @override
  void initState() {
    super.initState();
    loadName();
  }

  void loadName() async {
    String? name = await prefs.getName();
    setState(() {
   savedName = name ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text("Save name"),
        
      ),
      body: Padding(padding: EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: textCtrl,
            decoration: InputDecoration(
              labelText: "Enter your name",
              border: OutlineInputBorder(),


            ),
          ),
          SizedBox(height: 20,),
        ElevatedButton(onPressed: ()async  {
          await prefs.saveName(textCtrl.text);
          loadName();
        }, child: Text("Save name"),),
        SizedBox(height: 10,),
        ElevatedButton(onPressed: ()async {
          await prefs.clearName();
          loadName();
        }, child: Text("Clear Name"),
           
        ),

        SizedBox(height: 30,),
        Text("Saved Name: $savedName", style: TextStyle(fontSize: 22),)
            
        ],
      ),
      ),
      
    
    );
  }
}