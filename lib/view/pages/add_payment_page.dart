// import 'package:flutter/material.dart';

// class AddPaymentPage extends StatefulWidget {
//   const AddPaymentPage({super.key});

//   @override
//   State<AddPaymentPage> createState() => _AddPaymentPageState();
// }

// class _AddPaymentPageState extends State<AddPaymentPage> {
//   void _showAddCardDialog() {
//     final nameController = TextEditingController();
//     final cardNumberController = TextEditingController();
//     final expiryController = TextEditingController();
//     final cvvController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text("Add MasterCard"),
//         content: SingleChildScrollView(
//           child: Column(
//             children: [
//               TextField(
//                 controller: nameController,
//                 decoration: const InputDecoration(
//                   labelText: "Cardholder Name",
//                   prefixIcon: Icon(Icons.person),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               TextField(
//                 controller: cardNumberController,
//                 keyboardType: TextInputType.number,
//                 decoration: const InputDecoration(
//                   labelText: "Card Number",
//                   prefixIcon: Icon(Icons.credit_card),
//                   hintText: "XXXX XXXX XXXX XXXX",
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: expiryController,
//                       keyboardType: TextInputType.datetime,
//                       decoration: const InputDecoration(
//                         labelText: "Expiry (MM/YY)",
//                         prefixIcon: Icon(Icons.date_range),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: TextField(
//                       controller: cvvController,
//                       keyboardType: TextInputType.number,
//                       decoration: const InputDecoration(
//                         labelText: "CVV",
//                         prefixIcon: Icon(Icons.lock),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.green,
//             ),
//             onPressed: () {
//               debugPrint("Name: ${nameController.text}");
//               debugPrint("Card: ${cardNumberController.text}");
//               debugPrint("Expiry: ${expiryController.text}");
//               debugPrint("CVV: ${cvvController.text}");
//               Navigator.pop(context);
//             },
//             child: const Text("Add Card"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Add Payment Method")),
//       body: Center(
//         child: ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             textStyle: const TextStyle(color: Colors.white),
//             backgroundColor: Colors.green,
            
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
            
//             ),
            
//           ),
//           onPressed: _showAddCardDialog,
//           child: const Text("Add MasterCard"),
//         ),
//       ),
//     );
//   }
// }
