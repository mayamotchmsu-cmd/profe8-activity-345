import 'package:flutter/material.dart';

class Order {
  final String id;
  final String eventName;
  final DateTime eventDate;
  final String status;
  final double totalAmount;

  Order({
    required this.id,
    required this.eventName,
    required this.eventDate,
    required this.status,
    required this.totalAmount,
  });
}

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  // Dummy data for demonstration
  final List<Order> _orders = [
    Order(
      id: 'ORD001',
      eventName: 'Corporate Lunch',
      eventDate: DateTime.now().add(const Duration(days: 5)),
      status: 'Confirmed',
      totalAmount: 22500.0,
    ),
    Order(
      id: 'ORD002',
      eventName: 'Birthday Party',
      eventDate: DateTime.now().add(const Duration(days: 2)),
      status: 'In Progress',
      totalAmount: 42500.0,
    ),
    Order(
      id: 'ORD003',
      eventName: 'Wedding Reception',
      eventDate: DateTime.now().add(const Duration(days: 15)),
      status: 'Pending',
      totalAmount: 125000.0,
    ),
  ];

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Colors.green;
      case 'in progress':
        return Colors.blue;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Tracking')),
      body: ListView.builder(
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final order = _orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ExpansionTile(
              title: Text(
                order.eventName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Order ID: ${order.id}'),
              trailing: Chip(
                label: Text(
                  order.status,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: _getStatusColor(order.status),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Event Date: ${order.eventDate.day}/${order.eventDate.month}/${order.eventDate.year}',
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Total Amount: ₱${order.totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: order.status == 'Confirmed'
                            ? 1.0
                            : order.status == 'In Progress'
                            ? 0.5
                            : 0.25,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _getStatusColor(order.status),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
