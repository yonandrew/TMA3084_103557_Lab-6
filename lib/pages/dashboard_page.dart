import 'package:flutter/material.dart';
import '../theme.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime? _checkIn;
  DateTime? _checkOut;
  int _tab = 0;

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  String _fmt(DateTime? d) =>
      d == null ? 'Select date' : '${d.day} ${_months[d.month - 1]} ${d.year}';

  Future<void> _pickDate({required bool isCheckIn}) async {
    final now = DateTime.now();
    final first = isCheckIn ? now : (_checkIn ?? now).add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      initialDate: first,
      firstDate: first,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked == null) return;
    setState(() {
      if (isCheckIn) {
        _checkIn = picked;
        if (_checkOut != null && !_checkOut!.isAfter(picked)) _checkOut = null;
      } else {
        _checkOut = picked;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final nights = (_checkIn != null && _checkOut != null)
        ? _checkOut!.difference(_checkIn!).inDays
        : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grand Horizon Hotel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Hello, Guest! 👋',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kPrimary)),
            const SizedBox(height: 4),
            const Text('Find your perfect stay with us.',
                style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 16),

            // Banner
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  hotelImage('hotel-banner', height: 200, width: double.infinity),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withAlpha(170)],
                        ),
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 16,
                    bottom: 16,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Grand Horizon Hotel',
                            style: TextStyle(
                                color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            Icon(Icons.location_on, color: kAccent, size: 16),
                            Text(' Kota Kinabalu, Sabah',
                                style: TextStyle(color: Colors.white)),
                            Spacer(),
                            Icon(Icons.star, color: kAccent, size: 18),
                            Text(' 4.8', style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Quick navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _navTile(Icons.bed, 'Rooms', () => Navigator.pushNamed(context, '/rooms')),
                _navTile(Icons.restaurant, 'Dining', () {}),
                _navTile(Icons.spa, 'Spa', () {}),
                _navTile(Icons.pool, 'Pool', () {}),
              ],
            ),
            const SizedBox(height: 24),

            // Date picker card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Book Your Stay',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                            child: _dateBox('Check-in', _checkIn, () => _pickDate(isCheckIn: true))),
                        const SizedBox(width: 12),
                        Expanded(
                            child: _dateBox(
                                'Check-out', _checkOut, () => _pickDate(isCheckIn: false))),
                      ],
                    ),
                    if (nights > 0) ...[
                      const SizedBox(height: 12),
                      Text('$nights night${nights > 1 ? 's' : ''} selected',
                          style: const TextStyle(
                              color: kPrimary, fontWeight: FontWeight.w600)),
                    ],
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/rooms'),
                      icon: const Icon(Icons.search),
                      label: const Text('Search Rooms'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Hotel info
            const Text('Hotel Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: const Column(
                children: [
                  ListTile(
                      leading: Icon(Icons.access_time, color: kPrimary),
                      title: Text('Check-in 2:00 PM  |  Check-out 12:00 PM')),
                  Divider(height: 1),
                  ListTile(
                      leading: Icon(Icons.phone, color: kPrimary),
                      title: Text('+60 88-123 456')),
                  Divider(height: 1),
                  ListTile(
                      leading: Icon(Icons.wifi, color: kPrimary),
                      title: Text('Free Wi-Fi, 24-hour front desk, airport shuttle')),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        selectedItemColor: kPrimary,
        onTap: (i) {
          setState(() => _tab = i);
          if (i == 1) Navigator.pushNamed(context, '/rooms');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bed), label: 'Rooms'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _navTile(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kPrimary.withAlpha(25),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: kPrimary, size: 28),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _dateBox(String label, DateTime? date, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kPrimary.withAlpha(60)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.calendar_month, size: 16, color: kPrimary),
              const SizedBox(width: 4),
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ]),
            const SizedBox(height: 4),
            Text(_fmt(date), style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
