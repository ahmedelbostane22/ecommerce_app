import 'package:flutter/material.dart';

class MyordersPage extends StatelessWidget {
  const MyordersPage({super.key});

  final List<Map<String, String>> orders = const [
    {
      'id': '1001',
      'date': '2025-11-07',
      'status': 'Pending',
      'total': '\$120',
      'image':
          'https://images.unsplash.com/photo-1518806118471-f28b20a1d79d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Z2lybHxlbnwwfHwwfHx8MA%3D%3D&w=1000&q=80'
    },
    {
      'id': '1002',
      'date': '2025-11-03',
      'status': 'Shipped',
      'total': '\$250',
      'image':
          'https://images.unsplash.com/photo-1518806118471-f28b20a1d79d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Z2lybHxlbnwwfHwwfHx8MA%3D%3D&w=1000&q=80'
    },
    {
      'id': '1003',
      'date': '2025-10-30',
      'status': 'Delivered',
      'total': '\$80',
      'image':
          'https://images.unsplash.com/photo-1518806118471-f28b20a1d79d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Z2lybHxlbnwwfHwwfHx8MA%3D%3D&w=1000&q=80'
    },
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange;
      case 'Shipped':
        return Colors.blue;
      case 'Delivered':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Image.network(
                order['image']!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(
                'Order #${order['id']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('Date: ${order['date']}'),
                  const SizedBox(height: 2),
                  Text(
                    'Status: ${order['status']}',
                    style: TextStyle(
                        color: _statusColor(order['status']!),
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text('Total: ${order['total']}'),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // هنا ممكن تفتح تفاصيل الطلب
              },
            ),
          );
        },
      ),
    );
  }
}
