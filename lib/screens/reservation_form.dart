// Activity 3: Forms & Input Handling
// Reservation form demonstrates date/time pickers, numeric inputs, and form submission.
import 'package:flutter/material.dart';

class ReservationForm extends StatefulWidget {
  const ReservationForm({super.key});

  @override
  State<ReservationForm> createState() => _ReservationFormState();
}

class _ReservationFormState extends State<ReservationForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _eventTypeController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  int _numberOfGuests = 50;
  String _selectedVenue = 'On-site';
  bool _isLoading = false;

  final List<String> _venueOptions = ['On-site', 'Client Venue'];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _eventTypeController.dispose();
    super.dispose();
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
      setState(() {
        _isLoading = true;
      });

      // TODO: Implement reservation submission logic
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reservation submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        // Reset form
        _formKey.currentState!.reset();
        _nameController.clear();
        _phoneController.clear();
        _addressController.clear();
        _eventTypeController.clear();
        setState(() {
          _numberOfGuests = 50;
          _selectedVenue = 'On-site';
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Make a Reservation')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Contact Name',
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter contact name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter phone number';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _eventTypeController,
              decoration: const InputDecoration(
                labelText: 'Event Type',
                prefixIcon: Icon(Icons.celebration),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter event type';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedVenue,
              decoration: const InputDecoration(
                labelText: 'Venue Type',
                prefixIcon: Icon(Icons.location_on),
              ),
              items: _venueOptions.map((venue) {
                return DropdownMenuItem(value: venue, child: Text(venue));
              }).toList(),
              onChanged: (String? value) {
                if (value != null) {
                  setState(() {
                    _selectedVenue = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            if (_selectedVenue == 'Client Venue')
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: 'Venue Address',
                  prefixIcon: Icon(Icons.map),
                ),
                validator: (value) {
                  if (_selectedVenue == 'Client Venue' &&
                      (value == null || value.isEmpty)) {
                    return 'Please enter venue address';
                  }
                  return null;
                },
              ),
            if (_selectedVenue == 'Client Venue') const SizedBox(height: 16),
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
            Row(
              children: [
                const Text('Number of Guests:'),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (_numberOfGuests > 50) _numberOfGuests -= 25;
                    });
                  },
                  icon: const Icon(Icons.remove),
                ),
                Text(
                  _numberOfGuests.toString(),
                  style: const TextStyle(fontSize: 18),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _numberOfGuests += 25;
                    });
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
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
                  : const Text('Submit Reservation'),
            ),
          ],
        ),
      ),
    );
  }
}
