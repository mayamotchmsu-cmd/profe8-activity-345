// Activity 3: Forms & Input Handling
// This file implements the Catering Order form used in Activity 3.
// It demonstrates TextFormField, Checkboxes, Date/Time pickers, form validation,
// a GlobalKey<FormState> and local in-memory submission handling.
import 'package:flutter/material.dart';

class MenuItem {
  final String name;
  final double price;
  final String description;
  bool isSelected;

  MenuItem({
    required this.name,
    required this.price,
    required this.description,
    this.isSelected = false,
  });
}

class CateringOrderForm extends StatefulWidget {
  const CateringOrderForm({super.key});

  @override
  State<CateringOrderForm> createState() => _CateringOrderFormState();
}

class _CateringOrderFormState extends State<CateringOrderForm> {
  final _formKey = GlobalKey<FormState>();
  final _eventNameController = TextEditingController();
  final _guestCountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  bool _isLoading = false;

  final List<MenuItem> _menuItems = [
    MenuItem(
      name: 'Appetizer Package',
      price: 7500.0,
      description:
          'Selection of premium appetizers including lumpia, cheese sticks, and calamares',
    ),
    MenuItem(
      name: 'Main Course Package',
      price: 12500.0,
      description:
          'Choice of chicken, pork, beef, and fish dishes with rice and vegetables',
    ),
    MenuItem(
      name: 'Dessert Package',
      price: 5000.0,
      description:
          'Variety of Filipino desserts including leche flan, buko pandan, and fresh fruits',
    ),
    MenuItem(
      name: 'Beverage Package',
      price: 2500.0,
      description:
          'Assorted drinks including sodas, iced tea, and fruit juices',
    ),
    MenuItem(
      name: 'Full Course Package',
      price: 22500.0,
      description:
          'Complete package including appetizers, main course, desserts, and beverages',
    ),
  ];

  double get _totalPrice {
    return _menuItems
        .where((item) => item.isSelected)
        .fold(0, (sum, item) => sum + item.price);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      if (!_menuItems.any((item) => item.isSelected)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select at least one menu item'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      // TODO: Implement order submission logic
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Order submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        // Reset form
        _formKey.currentState!.reset();
        _eventNameController.clear();
        _guestCountController.clear();
        setState(() {
          for (var item in _menuItems) {
            item.isSelected = false;
          }
        });
      });
    }
  }

  @override
  void dispose() {
    _eventNameController.dispose();
    _guestCountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Place Catering Order')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _eventNameController,
              decoration: const InputDecoration(
                labelText: 'Event Name',
                prefixIcon: Icon(Icons.event),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter event name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _guestCountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Number of Guests',
                prefixIcon: Icon(Icons.people),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter number of guests';
                }
                if (int.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Event Date'),
              subtitle: Text(
                '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
              ),
              leading: const Icon(Icons.calendar_today),
              onTap: () => _selectDate(context),
            ),
            ListTile(
              title: const Text('Event Time'),
              subtitle: Text(_selectedTime.format(context)),
              leading: const Icon(Icons.access_time),
              onTap: () => _selectTime(context),
            ),
            const SizedBox(height: 16),
            const Text(
              'Select Menu Items:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...List.generate(_menuItems.length, (index) {
              final item = _menuItems[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: CheckboxListTile(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '₱${item.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(item.description),
                  value: item.isSelected,
                  onChanged: (bool? value) {
                    setState(() {
                      item.isSelected = value ?? false;
                    });
                  },
                ),
              );
            }),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Total: ₱${_totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _handleSubmit,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Submit Order'),
            ),
          ],
        ),
      ),
    );
  }
}
