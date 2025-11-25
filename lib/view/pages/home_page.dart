import 'package:ecommerce_app/local_notification.dart';
import 'package:ecommerce_app/view/pages/Category_TabBar.dart';
import 'package:ecommerce_app/view/pages/Home_TabBar.dart';

import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with TickerProviderStateMixin {
  late final TabController tabController;
  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return 
       Scaffold(
          body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                 
         
                TabBar(
                  controller: tabController,
                  unselectedLabelColor: Colors.grey,
                  tabs: [
                    Tab(icon: Icon(Icons.home), text: 'Home'),
                    Tab(icon: Icon(Icons.category), text: 'category'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    controller: tabController,
                    children: [HomeTabbar(), CategoryTabbar()],
                  ),
                ),
         
                const SizedBox(height: 20),
         

//          ElevatedButton(
//   onPressed: () {
//     LocalNotification.showNotification(
//       title: "Hello!",
//       body: "ده إشعار تجريبي من التطبيق",
//     );
//   },
//   child: Text("إظهار إشعار"),
// ),
                // 🔹 Carousel Banners
              ],
            ),
          ),
               
             ),
       );
  }
}
