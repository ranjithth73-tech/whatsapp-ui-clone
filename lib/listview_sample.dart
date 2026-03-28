import 'package:flutter/material.dart';

class ListviewSample extends StatelessWidget {
  const ListviewSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("WhatsAPP"),
        backgroundColor: const Color.fromARGB(255, 6, 95, 11),
      ),
      body: SafeArea(
        child: ListView.separated(
          itemBuilder: (ctx, index) {
            return ListTile(
              title: (Text('PERSON $index')),
              subtitle: Text('$index new messages'),
              leading: CircleAvatar(
                radius: 30,
                backgroundColor: Colors.green.shade900,
                backgroundImage: AssetImage('assets/images/Pasted image.png'),
              ),
              trailing: Text('1$index:00 PM '),
            );
          },
          separatorBuilder: (ctx, index) {
            return Divider();
          },
          itemCount: 30,
        ),
      ),
    );
  }
}
