import 'package:flutter/material.dart';

class Settingsscreen extends StatelessWidget {
  const Settingsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    List settings = [
      {
      'text':'settings'
    },
     {
      'text':'privacy'
    },
     {
      'text':'personal information'
    },
     {
      'text':'notifications'
    },
     {
      'text':'logout'
    }
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('settings'),
      ),
      body: ListView.builder(
        itemCount: settings.length,
        itemBuilder: (context,index){
           return ListTile(
            
            title: Text(settings[index]['text']),
           );
      }),
    );
  }
}