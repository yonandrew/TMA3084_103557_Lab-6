import 'package:flutter/material.dart';
import '../theme.dart';

class Room {
  final int id;
  final String name;
  final String type;
  final double price;
  final String description;
  final List<String> facilities;
  final String imageSeed;

  const Room({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.facilities,
    required this.imageSeed,
  });
}

const List<Room> allRooms = [
  Room(
    id: 1,
    name: 'Cozy Single Room',
    type: 'Single',
    price: 120,
    description: 'A compact and comfortable room ideal for solo travellers, with a work desk and city view.',
    facilities: ['Wi-Fi', 'Breakfast'],
    imageSeed: 'room-single',
  ),
  Room(
    id: 2,
    name: 'Deluxe Double Room',
    type: 'Double',
    price: 220,
    description: 'Spacious room with a queen-size bed, private balcony and modern bathroom.',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking'],
    imageSeed: 'room-double',
  ),
  Room(
    id: 3,
    name: 'Family Suite',
    type: 'Suite',
    price: 380,
    description: 'Two bedrooms and a living area, perfect for families. Includes a mini kitchen.',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
    imageSeed: 'room-suite',
  ),
  Room(
    id: 4,
    name: 'Executive Double Room',
    type: 'Double',
    price: 290,
    description: 'Premium double room with lounge access, king-size bed and sea view.',
    facilities: ['Wi-Fi', 'Parking', 'Swimming Pool'],
    imageSeed: 'room-exec',
  ),
  Room(
    id: 5,
    name: 'Presidential Suite',
    type: 'Suite',
    price: 520,
    description: 'Our finest suite with panoramic views, private jacuzzi and butler service.',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
    imageSeed: 'room-president',
  ),
];

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  // Radio button
  String _roomType = 'All';
  // Slider
  double _maxPrice = 600;
  // Checkboxes
  final Map<String, bool> _facilities = {
    'Wi-Fi': false,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };
  // Expansion panels
  final Set<int> _expanded = {};

  List<Room> get _filtered {
    final selected = _facilities.entries.where((e) => e.value).map((e) => e.key);
    return allRooms.where((r) {
      final typeOk = _roomType == 'All' || r.type == _roomType;
      final priceOk = r.price <= _maxPrice;
      final facOk = selected.every(r.facilities.contains);
      return typeOk && priceOk && facOk;
    }).toList();
  }

  IconData _facIcon(String f) {
    switch (f) {
      case 'Wi-Fi':
        return Icons.wifi;
      case 'Breakfast':
        return Icons.free_breakfast;
      case 'Parking':
        return Icons.local_parking;
      default:
        return Icons.pool;
    }
  }

  @override
  Widget build(BuildContext context) {
    final rooms = _filtered;

    return Scaffold(
      appBar: AppBar(title: const Text('Available Rooms')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _filterCard(),
          const SizedBox(height: 16),
          Text('${rooms.length} room${rooms.length == 1 ? '' : 's'} found',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          if (rooms.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('No rooms match your filters.')),
            )
          else
            ...rooms.map((room) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: ExpansionPanelList(
                  elevation: 2,
                  expandedHeaderPadding: EdgeInsets.zero,
                  expansionCallback: (index, isExpanded) {
                    setState(() {
                      if (_expanded.contains(room.id)) {
                        _expanded.remove(room.id);
                      } else {
                        _expanded.add(room.id);
                      }
                    });
                  },
                  children: [
                ExpansionPanel(
                  canTapOnHeader: true,
                  isExpanded: _expanded.contains(room.id),
                  headerBuilder: (context, isOpen) => Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        hotelImage(room.imageSeed,
                            height: 80, width: 100, radius: BorderRadius.circular(12)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(room.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 15)),
                              const SizedBox(height: 2),
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: kPrimary.withAlpha(30),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(room.type,
                                    style: const TextStyle(
                                        fontSize: 11, color: kPrimary)),
                              ),
                              Text('RM ${room.price.toStringAsFixed(0)} / night',
                                  style: const TextStyle(
                                      color: kPrimary, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  body: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(room.description),
                        const SizedBox(height: 12),
                        const Text('Facilities',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          children: room.facilities
                              .map((f) => Chip(
                                    avatar: Icon(_facIcon(f), size: 16, color: kPrimary),
                                    label: Text(f),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${room.name} selected (UI demo)')),
                          ),
                          child: const Text('Book Now'),
                        ),
                      ],
                    ),
                  ),
                ),
                  ],
                ),
              ),
            )),
        ],
      ),
    );
  }

  Widget _filterCard() {
    final types = ['All', 'Single', 'Double', 'Suite'];
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Filter Rooms',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Radio buttons - room type
            const Text('Room Type', style: TextStyle(fontWeight: FontWeight.w600)),
            Wrap(
              children: types
                  .map((t) => SizedBox(
                        width: 150,
                        child: RadioListTile<String>(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(t),
                          value: t,
                          groupValue: _roomType,
                          activeColor: kPrimary,
                          onChanged: (v) => setState(() => _roomType = v!),
                        ),
                      ))
                  .toList(),
            ),
            const Divider(),

            // Slider - price
            Text('Max Price: RM ${_maxPrice.round()} / night',
                style: const TextStyle(fontWeight: FontWeight.w600)),
            Slider(
              min: 100,
              max: 600,
              divisions: 10,
              value: _maxPrice,
              label: 'RM ${_maxPrice.round()}',
              activeColor: kPrimary,
              onChanged: (v) => setState(() => _maxPrice = v),
            ),
            const Divider(),

            // Checkboxes - facilities
            const Text('Additional Facilities',
                style: TextStyle(fontWeight: FontWeight.w600)),
            Wrap(
              children: _facilities.keys
                  .map((f) => SizedBox(
                        width: 160,
                        child: CheckboxListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: kPrimary,
                          title: Text(f, style: const TextStyle(fontSize: 13)),
                          value: _facilities[f],
                          onChanged: (v) => setState(() => _facilities[f] = v!),
                        ),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
