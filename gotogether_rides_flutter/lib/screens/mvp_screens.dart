import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gotogether_rides_client/gotogether_rides_client.dart';

import '../main.dart';

class CommuteBanner extends ConsumerWidget {
  const CommuteBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(bookingProvider);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [ink, teal], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [
          Icon(Icons.directions_car_filled, color: amber, size: 22),
          SizedBox(width: 10),
          Expanded(child: Text('GoTogetherRides • Hyderabad',
            style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800))),
        ]),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 6, children: [
          const _BannerPill('0% Driver Fee', Icons.account_balance_wallet_outlined),
          _BannerPill(booking == null ? 'No active booking' : 'Booking: ' + booking.bookingStatus, Icons.route_outlined),
        ]),
      ]),
    );
  }
}

class _BannerPill extends StatelessWidget {
  final String label;
  final IconData icon;
  const _BannerPill(this.label, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.white.withOpacity(.14), borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: amber, size: 15),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

class _Hub {
  final String name;
  final double lat;
  final double lng;
  const _Hub(this.name, this.lat, this.lng);
}

const _hubs = [
  _Hub('Secunderabad Railway Station', 17.4399, 78.4983),
  _Hub('Begumpet / Paradise', 17.4410, 78.4650),
  _Hub('Ameerpet Metro', 17.4375, 78.4482),
  _Hub('Kukatpally KPHB', 17.4948, 78.3996),
  _Hub('HITEC City Cyber Towers', 17.4435, 78.3772),
  _Hub('Gachibowli Financial District', 17.4401, 78.3489),
  _Hub('Gandipet / CBIT Campus', 17.3919, 78.3193),
];

double _distance(_Hub a, _Hub b) {
  double rad(double x) => x * math.pi / 180;
  final dLat = rad(b.lat - a.lat);
  final dLng = rad(b.lng - a.lng);
  final h = math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(a.lat)) * math.cos(rad(b.lat)) * math.pow(math.sin(dLng / 2), 2);
  return 6371 * 2 * math.asin(math.sqrt(h.clamp(0, 1).toDouble())) * 1.25;
}

String _polyline(_Hub a, _Hub b) {
  final result = StringBuffer();
  void encode(int delta) {
    int n = delta < 0 ? ~(delta << 1) : delta << 1;
    while (n >= 32) {
      result.writeCharCode((32 | (n & 31)) + 63);
      n >>= 5;
    }
    result.writeCharCode(n + 63);
  }
  int lat = 0, lng = 0;
  for (final hub in [a, b]) {
    final nextLat = (hub.lat * 100000).round();
    final nextLng = (hub.lng * 100000).round();
    encode(nextLat - lat);
    encode(nextLng - lng);
    lat = nextLat;
    lng = nextLng;
  }
  return result.toString();
}

void _notify(BuildContext context, String message) {
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _Page extends StatelessWidget {
  final List<Widget> children;
  const _Page({required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mist,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
            children: children,
          ),
        ),
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final IconData icon;
  const _Intro(this.eyebrow, this.title, this.subtitle, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [ink, Color(0xff076b63)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(eyebrow, style: const TextStyle(color: amber, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.7)),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, height: 1.15)),
              const SizedBox(height: 8),
              Text(subtitle, style: const TextStyle(color: Color(0xffd6e9e5), fontSize: 14, height: 1.4)),
            ],
          )),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(.12), borderRadius: BorderRadius.circular(18)),
            child: Icon(icon, color: amber, size: 30),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  const _Panel(this.title, this.icon, {required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xffe0eae5)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(icon, color: teal),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800))),
        ]),
        const SizedBox(height: 16),
        ...children,
      ]),
    );
  }
}

class _HubPicker extends StatelessWidget {
  final String label;
  final _Hub value;
  final ValueChanged<_Hub> onChanged;
  const _HubPicker(this.label, this.value, this.onChanged);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<_Hub>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(label == 'Pickup' || label == 'Origin' ? Icons.trip_origin : Icons.location_on_outlined)),
      items: [for (final hub in _hubs) DropdownMenuItem(value: hub, child: Text(hub.name, overflow: TextOverflow.ellipsis))],
      onChanged: (hub) { if (hub != null) onChanged(hub); },
    );
  }
}

class _TimeTile extends StatelessWidget {
  final DateTime time;
  final ValueChanged<DateTime> onChanged;
  const _TimeTile(this.time, this.onChanged);

  @override
  Widget build(BuildContext context) {
    final local = time.toLocal();
    final date = MaterialLocalizations.of(context).formatMediumDate(local);
    final clock = TimeOfDay.fromDateTime(local).format(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.schedule, color: teal),
      title: const Text('Departure time'),
      subtitle: Text('$date · $clock'),
      trailing: const Icon(Icons.edit_calendar_outlined),
      onTap: () async {
        final now = DateTime.now();
        final day = await showDatePicker(
          context: context,
          initialDate: local.isBefore(now) ? now : local,
          firstDate: DateTime(now.year, now.month, now.day),
          lastDate: DateTime(now.year + 1),
        );
        if (day == null || !context.mounted) return;
        final picked = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(local));
        if (picked != null) onChanged(DateTime(day.year, day.month, day.day, picked.hour, picked.minute));
      },
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final IconData icon;
  const _Pill(this.text, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: const Color(0xffe3f2eb), borderRadius: BorderRadius.circular(30)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 15, color: teal),
        const SizedBox(width: 5),
        Flexible(child: Text(text, style: const TextStyle(color: teal, fontSize: 11, fontWeight: FontWeight.w700))),
      ]),
    );
  }
}

class _RideCardData {
  final RideOffer? offer;
  final String driver;
  final String vehicle;
  final double price;
  final DateTime time;
  final bool demo;
  final _Hub from;
  final _Hub to;
  const _RideCardData({
    required this.offer, required this.driver, required this.vehicle,
    required this.price, required this.time, required this.demo,
    required this.from, required this.to,
  });
}

final _demoTripProvider = StateProvider<_RideCardData?>((ref) => null);

class FindRideScreen extends ConsumerStatefulWidget {
  final VoidCallback onOpenTrip;
  const FindRideScreen({super.key, required this.onOpenTrip});

  @override
  ConsumerState<FindRideScreen> createState() => _FindRideScreenState();
}

class _FindRideScreenState extends ConsumerState<FindRideScreen> {
  _Hub from = _hubs[0];
  _Hub to = _hubs[4];
  DateTime time = DateTime.now().add(const Duration(hours: 1));
  bool womenOnly = false;
  bool busy = false;
  bool searched = false;
  bool demo = false;
  List<_RideCardData> rides = [];

  void clearResults() {
    rides = [];
    searched = false;
    demo = false;
  }

  Future<void> search() async {
    if (from == to) {
      _notify(context, 'Choose two different commuter hubs.');
      return;
    }
    final start = from, end = to, when = time, filter = womenOnly;
    setState(() => busy = true);
    try {
      final offers = await ref.read(clientProvider).ride.searchMatchingRides(
        pickupLat: start.lat, pickupLng: start.lng,
        dropLat: end.lat, dropLng: end.lng,
        preferredTime: when.toUtc(), womenOnly: filter,
      ).timeout(const Duration(seconds: 8));
      if (!mounted) return;
      setState(() {
        demo = false;
        searched = true;
        rides = [
          for (final offer in offers)
            _RideCardData(
              offer: offer, driver: 'Driver #${offer.driverId}', vehicle: 'Pool ride',
              price: offer.pricePerSeat, time: offer.departureTime.toLocal(),
              demo: false, from: start, to: end,
            ),
        ];
      });
    } catch (_) {
      if (!mounted) return;
      final names = filter ? ['Ananya', 'Meera', 'Divya'] : ['Ananya', 'Arjun', 'Meera'];
      setState(() {
        demo = true;
        searched = true;
        rides = [
          for (int i = 0; i < names.length; i++)
            _RideCardData(
              offer: null, driver: names[i], vehicle: i == 1 ? 'Bike' : 'Car',
              price: [55.0, 45.0, 60.0][i],
              time: when.add(Duration(minutes: i * 5)),
              demo: true, from: start, to: end,
            ),
        ];
      });
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> request(_RideCardData ride) async {
    if (ride.demo) {
      ref.read(_demoTripProvider.notifier).state = ride;
      ref.read(bookingProvider.notifier).state = null;
      widget.onOpenTrip();
      return;
    }
    final profileId = ref.read(profileIdProvider);
    final id = ride.offer?.id;
    if (profileId == null || id == null) {
      _notify(context, 'Set your profile ID in Trip, Safety & Pass first.');
      return;
    }
    setState(() => busy = true);
    try {
      final booking = await ref.read(clientProvider).mvp.requestBooking(
        rideOfferId: id, passengerId: profileId,
        pickupLat: ride.from.lat, pickupLng: ride.from.lng,
        dropLat: ride.to.lat, dropLng: ride.to.lng, seatsBooked: 1,
      );
      ref.read(bookingProvider.notifier).state = booking;
      ref.read(_demoTripProvider.notifier).state = null;
      if (mounted) widget.onOpenTrip();
    } catch (error) {
      if (mounted) _notify(context, 'Request failed: $error');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _Page(children: [
      const _Intro('HYDERABAD COMMUTE', 'Find your corridor', 'Share a ride across the city with a clear fare and zero driver commission.', Icons.route),
      _Panel('Ride search', Icons.search, children: [
        _HubPicker('Origin', from, (v) => setState(() { from = v; clearResults(); })),
        Align(alignment: Alignment.centerRight, child: IconButton.filledTonal(
          tooltip: 'Swap locations',
          onPressed: busy ? null : () => setState(() { final old = from; from = to; to = old; clearResults(); }),
          icon: const Icon(Icons.swap_vert),
        )),
        _HubPicker('Destination', to, (v) => setState(() { to = v; clearResults(); })),
        _TimeTile(time, (v) => setState(() { time = v; clearResults(); })),
        Align(alignment: Alignment.centerLeft, child: FilterChip(
          avatar: const Icon(Icons.woman, size: 18),
          label: const Text('Women-Only Ride'),
          selected: womenOnly,
          onSelected: (v) => setState(() { womenOnly = v; clearResults(); }),
        )),
        _CorridorRouteSummaryCard(origin: from, destination: to),
        FilledButton.icon(onPressed: busy ? null : search,
          icon: busy ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.search),
          label: const Text('Search Corridor Rides')),
      ]),
      if (searched) ...[
        const SizedBox(height: 22),
        Text('Corridor matches', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
        if (demo)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('Demo matches · Live service unavailable. These are sample rides.', style: TextStyle(color: teal, fontWeight: FontWeight.w600)),
          ),
        if (rides.isEmpty) const Padding(padding: EdgeInsets.all(16), child: Text('No matching rides in this time window. Try another time or hub.')),
        for (final ride in rides)
          _RideCard(ride: ride, busy: busy, onRequest: () => request(ride)),
      ],
    ]);
  }
}

class _RideCard extends StatelessWidget {
  final _RideCardData ride;
  final bool busy;
  final VoidCallback onRequest;
  const _RideCard({required this.ride, required this.busy, required this.onRequest});

  @override
  Widget build(BuildContext context) {
    final km = _distance(ride.from, ride.to);
    final eta = (km * 2).ceil();
    final initials = ride.driver.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty)
      .take(2).map((s) => s[0].toUpperCase()).join();
    final time = TimeOfDay.fromDateTime(ride.time).format(context);
    return Container(
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xffdce9e3))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          CircleAvatar(radius: 23, backgroundColor: const Color(0xffd9eee5),
            child: Text(initials.isEmpty ? '?' : initials, style: const TextStyle(color: teal, fontWeight: FontWeight.w800))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ride.driver, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            Text(ride.demo ? 'Campus commuter · Sample ride' : 'Hyderabad commuter',
              style: Theme.of(context).textTheme.bodySmall),
          ])),
          Icon(ride.vehicle == 'Bike' ? Icons.two_wheeler : Icons.directions_car, color: teal),
        ]),
        const SizedBox(height: 14),
        Text(ride.from.name + ' → ' + ride.to.name, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 6, children: [
          _Pill(km.toStringAsFixed(1) + ' km est.', Icons.route_outlined),
          _Pill('~$eta min est.', Icons.schedule),
          _Pill(ride.vehicle, Icons.directions_car_outlined),
        ]),
        const SizedBox(height: 14),
        Text('₹' + ride.price.toStringAsFixed(0) + ' • 0% Driver Commission',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: teal, fontWeight: FontWeight.w800)),
        Text('$time · Platform fee ₹10 or ₹0 with Pass'),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: busy ? null : onRequest, icon: const Icon(Icons.event_seat_outlined),
          label: Text(ride.demo ? 'Request Seat · Demo' : 'Request Seat')),
      ]),
    );
  }
}

class OfferRideScreen extends ConsumerStatefulWidget {
  const OfferRideScreen({super.key});

  @override
  ConsumerState<OfferRideScreen> createState() => _OfferRideScreenState();
}

class _OfferRideScreenState extends ConsumerState<OfferRideScreen> {
  _Hub from = _hubs[0], to = _hubs[4];
  DateTime time = DateTime.now().add(const Duration(hours: 1));
  String vehicle = 'Car';
  int seats = 2;
  double fare = 60;
  bool womenOnly = false, busy = false;

  Future<void> publish() async {
    final id = ref.read(profileIdProvider);
    if (id == null) {
      _notify(context, 'Set your profile ID in the last tab first.');
      return;
    }
    if (from == to) {
      _notify(context, 'Choose different origin and destination hubs.');
      return;
    }
    setState(() => busy = true);
    try {
      final offer = RideOffer(
        driverId: id, originName: from.name, originLat: from.lat, originLng: from.lng,
        destName: to.name, destLat: to.lat, destLng: to.lng,
        encodedPolyline: _polyline(from, to), departureTime: time.toUtc(),
        availableSeats: seats, pricePerSeat: fare, womenOnly: womenOnly, status: 'scheduled',
      );
      await ref.read(clientProvider).ride.createRideOffer(offer);
      if (mounted) _notify(context, 'Your ride has been published.');
    } catch (error) {
      if (mounted) _notify(context, 'Could not publish ride: $error');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _Page(children: [
      const _Intro('DRIVER SPACE', 'Offer a ride', 'Share commute costs with Hyderabad riders.', Icons.directions_car),
      _Panel('Trip details', Icons.alt_route, children: [
        _HubPicker('Origin', from, (v) => setState(() => from = v)),
        const SizedBox(height: 12),
        _HubPicker('Destination', to, (v) => setState(() => to = v)),
        _TimeTile(time, (v) => setState(() => time = v)),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'Car', icon: Icon(Icons.directions_car), label: Text('Car')),
            ButtonSegment(value: 'Bike', icon: Icon(Icons.two_wheeler), label: Text('Bike')),
          ],
          selected: {vehicle},
          onSelectionChanged: (v) => setState(() => vehicle = v.first),
        ),
        const SizedBox(height: 12),
        Row(children: [
          const Expanded(child: Text('Available seats', style: TextStyle(fontWeight: FontWeight.w700))),
          IconButton.filledTonal(onPressed: seats > 1 ? () => setState(() => seats--) : null, icon: const Icon(Icons.remove)),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('$seats', style: const TextStyle(fontWeight: FontWeight.w800))),
          IconButton.filledTonal(onPressed: seats < 4 ? () => setState(() => seats++) : null, icon: const Icon(Icons.add)),
        ]),
        SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Women-Only'),
          value: womenOnly, onChanged: (v) => setState(() => womenOnly = v)),
      ]),
      _Panel('Cost per seat', Icons.account_balance_wallet_outlined, children: [
        Text('₹${fare.round()} per seat', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: teal, fontWeight: FontWeight.w800)),
        Slider(value: fare, min: 20, max: 120, divisions: 100, label: '₹${fare.round()}',
          onChanged: (v) => setState(() => fare = v)),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xffe3f2eb), borderRadius: BorderRadius.circular(16)),
          child: Text('Driver Keeps 100%: ₹' + fare.round().toString() + ' | Platform Cut: ₹0',
            style: const TextStyle(color: teal, fontWeight: FontWeight.w800)),
        ),
        const SizedBox(height: 14),
        _CorridorRouteSummaryCard(origin: from, destination: to),
        FilledButton.icon(onPressed: busy ? null : publish, icon: const Icon(Icons.publish), label: const Text('Publish Ride')),
      ]),
      const _IncomingSeatRequestCard(),
    ]);
  }
}

class ActiveRideAndPassScreen extends ConsumerStatefulWidget {
  const ActiveRideAndPassScreen({super.key});

  @override
  ConsumerState<ActiveRideAndPassScreen> createState() => _ActiveRideAndPassScreenState();
}

class _ActiveRideAndPassScreenState extends ConsumerState<ActiveRideAndPassScreen> {
  final profile = TextEditingController();
  bool busy = false;
  DateTime? passExpiry;
  int patternVersion = 0;
  int qrSeconds = 30;
  int qrElapsedSeconds = 0;
  Timer? qrTimer;

  @override
  void initState() {
    super.initState();
    qrTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        qrElapsedSeconds++;
        final remainder = qrElapsedSeconds % 30;
        qrSeconds = remainder == 0 ? 0 : 30 - remainder;
        if (remainder == 0) patternVersion++;
      });
    });
  }
  bool captainUnlocked = false;
  bool streakUnlocked = false;
  final Map<String, int> campusRidesAdded = {};
  String selectedCampus = 'CBIT Hyderabad';
  int? streamRideId;
  Stream<LocationUpdate>? locations;

  @override
  void dispose() {
    qrTimer?.cancel();
    profile.dispose();
    super.dispose();
  }

  Stream<LocationUpdate> track(int id) {
    if (streamRideId != id) {
      streamRideId = id;
      locations = ref.read(clientProvider).mvp.trackRide(id);
    }
    return locations!;
  }

  void selectProfile() {
    final id = int.tryParse(profile.text);
    if (id == null || id < 1) {
      _notify(context, 'Enter a valid profile ID.');
      return;
    }
    ref.read(profileIdProvider.notifier).state = id;
    setState(() => passExpiry = null);
    _notify(context, 'Profile selected.');
  }

  Future<void> buy() async {
    final id = ref.read(profileIdProvider);
    if (id == null) { _notify(context, 'Select your profile first.'); return; }
    setState(() => busy = true);
    try {
      final saved = await ref.read(clientProvider).mvp.buyMonthlyCommuterPass(id);
      if (mounted) {
        setState(() => passExpiry = saved.passExpiry);
        _notify(context, 'Commuter Pass activated.');
      }
    } catch (error) {
      if (mounted) _notify(context, 'Could not activate pass: $error');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> pay(RideBooking booking) async {
    if (booking.id == null) return;
    try {
      final payload = await ref.read(clientProvider).mvp.createRazorpaySplitPayload(booking.id!);
      if (!mounted) return;
      await showDialog<void>(context: context, builder: (context) => AlertDialog(
        title: const Text('Razorpay Route split'),
        content: Text('Total: ₹${(payload['totalPaise'] as num) / 100}\n'
          'Driver: ₹${(payload['driverTransferPaise'] as num) / 100}\n'
          'Platform: ₹${(payload['platformFeePaise'] as num) / 100}\n\nCheckout requires a connected Razorpay integration.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
      ));
    } catch (error) {
      if (mounted) _notify(context, 'Could not prepare payment: $error');
    }
  }

  Future<void> sos() async {
    await showDialog<void>(context: context, builder: (context) => AlertDialog(
      title: const Text('Emergency assistance'),
      content: const Text('If you are in immediate danger in India, call 112.'),
      actions: [
        TextButton(onPressed: () async {
          await Clipboard.setData(const ClipboardData(text: '112'));
          if (context.mounted) Navigator.pop(context);
        }, child: const Text('Copy 112')),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final booking = ref.watch(bookingProvider);
    final demo = ref.watch(_demoTripProvider);
    return _Page(children: [
      const _Intro('TRIPS & PASS', 'Your ride dashboard', 'Review your trip, fare split, safety updates and commuter benefits.', Icons.dashboard_outlined),
      _Panel('Active ride & safety', Icons.shield_outlined, children: [
        if (booking != null) ...[
          Text('Booking #${booking.id} · ${booking.bookingStatus}'),
          const SizedBox(height: 10),
          StreamBuilder<LocationUpdate>(
            stream: track(booking.rideOfferId),
            builder: (context, snapshot) {
              final location = snapshot.data;
              if (snapshot.hasError) return const _Pill('GPS unavailable', Icons.gps_off);
              if (location == null) return const _Pill('Waiting for live GPS', Icons.gps_not_fixed);
              return _LiveGpsStatus(latitude: location.lat, longitude: location.lng);
            },
          ),
        ] else if (demo != null) ...[
          Text('Sample trip with ${demo.driver}'),
          Text('${demo.from.name} → ${demo.to.name}'),
          const _Pill('Demo trip', Icons.route),
        ] else
          const Text('Request a seat to see your trip here.'),
        const SizedBox(height: 12),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700, foregroundColor: Colors.white),
          onPressed: sos, icon: const Icon(Icons.emergency), label: const Text('SOS EMERGENCY'),
        ),
      ]),
      _Panel('QR pattern preview', Icons.qr_code_2, children: [
        Center(child: DynamicQrWidget(
          data: 'GTR-HYD-' + (ref.watch(profileIdProvider)?.toString() ?? 'guest') + '-' + patternVersion.toString(),
          size: 160,
        )),
        const SizedBox(height: 8),
        Text('Refreshes in ' + qrSeconds.toString() + 's', textAlign: TextAlign.center,
          style: const TextStyle(color: teal, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        const Center(child: _Pill('Location Range: Within 50m (12m) · Sample', Icons.location_on_outlined)),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => setState(() {
            patternVersion++;
            qrElapsedSeconds = 0;
            qrSeconds = 30;
          }),
          icon: const Icon(Icons.refresh),
          label: const Text('Refresh QR Pattern'),
        ),
      ]),
      _FareSplitReceiptCard(hasStudentPass: passExpiry != null && passExpiry!.isAfter(DateTime.now()), booking: booking),
      _Panel('Zero-commission fare split', Icons.account_balance_wallet_outlined, children: [
        const Text('Driver Share: 100%'),
        Text('Platform Convenience Fee: ₹10 or ₹0 with Commuter Pass'),
        if (booking != null) ...[
          const SizedBox(height: 8),
          Text('Driver: ₹${booking.baseFare.toStringAsFixed(2)} · Platform: ₹${booking.convenienceFee.toStringAsFixed(2)}'),
          const SizedBox(height: 12),
          FilledButton(onPressed: () => pay(booking), child: const Text('Pay via Razorpay Route')),
        ],
        if (demo != null) const Text('Sample trip payments are disabled.'),
      ]),
      _MilestoneCards(
        captainUnlocked: captainUnlocked,
        streakUnlocked: streakUnlocked,
        campusRidesAdded: campusRidesAdded,
        selectedCampus: selectedCampus,
        onCampusChanged: (campus) => setState(() => selectedCampus = campus),
        onCaptainRide: () => setState(() {
          captainUnlocked = true;
          campusRidesAdded.update(selectedCampus, (count) => count + 1, ifAbsent: () => 1);
          passExpiry = DateTime.now().add(const Duration(days: 30));
        }),
        onStreakRide: () => setState(() {
          streakUnlocked = true;
          campusRidesAdded.update(selectedCampus, (count) => count + 1, ifAbsent: () => 1);
          passExpiry = DateTime.now().add(const Duration(days: 30));
        }),
      ),
      _Panel('Trust & Commuter Pass', Icons.card_membership, children: [
        TextField(controller: profile, keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Profile ID', prefixIcon: Icon(Icons.person_outline))),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: selectProfile, child: const Text('Select profile')),
        if (passExpiry != null) Text('Pass expires: ${passExpiry!.toLocal()}'),
        const SizedBox(height: 8),
        FilledButton(onPressed: busy ? null : buy, child: const Text('Activate 30-Day Student Commuter Pass (₹0 Fee)')),
      ]),
    ]);
  }
}


// Illustrative route summary for the selected hubs.
class _CorridorRouteSummaryCard extends StatelessWidget {
  final _Hub origin;
  final _Hub destination;
  const _CorridorRouteSummaryCard({required this.origin, required this.destination});

  @override
  Widget build(BuildContext context) {
    final km = _distance(origin, destination);
    final minutes = (km * 2).round();
    final savings = (km / 14.5 * 140).round();
    final emissions = (km / 14.5 * 1.8).toStringAsFixed(1);
    return Card(
      color: const Color(0xffe4f1eb),
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Corridor preview', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Row(children: [
            const Icon(Icons.location_on, color: teal),
            Expanded(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: SizedBox(height: 20, child: CustomPaint(painter: _DottedRouteLine())),
            )),
            const Icon(Icons.flag, color: teal),
          ]),
          const SizedBox(height: 6),
          Text(origin.name + ' → ' + destination.name, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(km.toStringAsFixed(1) + ' km • ~' + minutes.toString() + ' mins'),
          const SizedBox(height: 10),
          Chip(
            backgroundColor: const Color(0xffcce8d8),
            avatar: const Icon(Icons.eco_outlined, color: teal, size: 18),
            label: Text('₹' + savings.toString() + ' saved vs solo cab • ' + emissions + ' kg CO₂ saved'),
          ),
          Text('Approximate route and savings estimates', style: Theme.of(context).textTheme.bodySmall),
        ]),
      ),
    );
  }
}

class _DottedRouteLine extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xff006b64)..style = PaintingStyle.fill;
    for (double x = 2; x < size.width; x += 8) {
      canvas.drawCircle(Offset(x, size.height / 2), 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DottedRouteLine oldDelegate) => false;
}

class _IncomingSeatRequestCard extends ConsumerStatefulWidget {
  const _IncomingSeatRequestCard();

  @override
  ConsumerState<_IncomingSeatRequestCard> createState() => _IncomingSeatRequestCardState();
}

class _IncomingSeatRequestCardState extends ConsumerState<_IncomingSeatRequestCard> {
  final bookingId = TextEditingController();
  bool busy = false;
  String? result;

  @override
  void dispose() {
    bookingId.dispose();
    super.dispose();
  }

  Future<void> respond(bool accept) async {
    final id = int.tryParse(bookingId.text.trim());
    if (id == null || id < 1) {
      _notify(context, 'Enter the incoming booking ID.');
      return;
    }
    setState(() => busy = true);
    try {
      final updated = await ref.read(clientProvider).mvp.respondBooking(id, accept);
      if (ref.read(bookingProvider)?.id == id) {
        ref.read(bookingProvider.notifier).state = updated;
      }
      if (mounted) {
        setState(() => result = updated.bookingStatus == 'accepted'
          ? 'Seat Confirmed ✓'
          : updated.bookingStatus == 'cancelled' ? 'Seat Declined' : updated.bookingStatus);
      }
    } catch (error) {
      if (mounted) _notify(context, 'Could not respond to booking: ' + error.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 16),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('Incoming Campus Seat Request',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text('Example: Sneha M. • CBIT 3rd Yr • 1 Seat • ₹55'),
          const SizedBox(height: 12),
          TextField(
            controller: bookingId,
            keyboardType: TextInputType.number,
            enabled: !busy,
            decoration: const InputDecoration(labelText: 'Incoming booking ID'),
            onChanged: (_) { if (result != null) setState(() => result = null); },
          ),
          if (result != null) ...[
            const SizedBox(height: 10),
            Text(result!, style: const TextStyle(color: teal, fontWeight: FontWeight.w800)),
          ],
          const SizedBox(height: 12),
          Wrap(spacing: 10, runSpacing: 8, children: [
            FilledButton(onPressed: busy || result != null ? null : () => respond(true), child: const Text('Accept')),
            FilledButton(onPressed: busy || result != null ? null : () => respond(false), child: const Text('Decline')),
          ]),
        ]),
      ),
    );
  }
}

String _rupees(double amount) => amount == amount.roundToDouble()
    ? amount.toStringAsFixed(0)
    : amount.toStringAsFixed(2);

class _FareSplitReceiptCard extends StatelessWidget {
  final bool hasStudentPass;
  final RideBooking? booking;
  const _FareSplitReceiptCard({required this.hasStudentPass, required this.booking});

  Future<void> showReceipt(BuildContext context) {
    final driver = booking?.baseFare ?? 55.0;
    final fee = booking?.convenienceFee ?? (hasStudentPass ? 0.0 : 10.0);
    final paid = booking?.paymentStatus == 'paid';
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('Split-Payment Receipt',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          if (booking == null) const Text('Sample fare breakdown'),
          const SizedBox(height: 16),
          Text('Driver Share (100%): ₹' + _rupees(driver)),
          const SizedBox(height: 8),
          Text(fee == 0
            ? 'Platform Convenience Fee: ₹0 (Student Pass Active)'
            : 'Platform Convenience Fee: ₹' + _rupees(fee)),
          const Divider(height: 28),
          Text((paid ? 'Total Paid: ₹' : 'Total: ₹') + _rupees(driver + fee),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: teal, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          if (paid)
            const Align(alignment: Alignment.centerLeft, child: Chip(
              backgroundColor: Color(0xffcce8d8),
              avatar: Icon(Icons.check_circle, color: teal),
              label: Text('Payment Confirmed ✓'),
            ))
          else
            const Text('Payment pending confirmation.'),
          const SizedBox(height: 12),
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton.icon(
          onPressed: () => showReceipt(context),
          icon: const Icon(Icons.receipt_long_outlined),
          label: const Text('Complete Split Payment'),
        ),
      ),
    );
  }
}

class _LiveGpsStatus extends StatefulWidget {
  final double latitude;
  final double longitude;
  const _LiveGpsStatus({required this.latitude, required this.longitude});

  @override
  State<_LiveGpsStatus> createState() => _LiveGpsStatusState();
}

class _LiveGpsStatusState extends State<_LiveGpsStatus> with SingleTickerProviderStateMixin {
  late final AnimationController pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
    lowerBound: .65,
    upperBound: 1,
  )..repeat(reverse: true);

  @override
  void dispose() {
    pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xffe3f2eb), borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        FadeTransition(opacity: pulse, child: const Icon(Icons.gps_fixed, color: teal)),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Live Route Sharing Active', style: TextStyle(color: teal, fontWeight: FontWeight.w800)),
          Text(widget.latitude.toStringAsFixed(4) + ', ' + widget.longitude.toStringAsFixed(4),
            style: Theme.of(context).textTheme.bodySmall),
        ])),
      ]),
    );
  }
}



class _MilestoneCards extends StatelessWidget {
  final bool captainUnlocked;
  final bool streakUnlocked;
  final Map<String, int> campusRidesAdded;
  final String selectedCampus;
  final ValueChanged<String> onCampusChanged;
  final VoidCallback onCaptainRide;
  final VoidCallback onStreakRide;

  const _MilestoneCards({
    required this.captainUnlocked,
    required this.streakUnlocked,
    required this.campusRidesAdded,
    required this.selectedCampus,
    required this.onCampusChanged,
    required this.onCaptainRide,
    required this.onStreakRide,
  });

  static const campuses = [
    'CBIT Hyderabad', 'VNR VJIET', 'IIIT Hyderabad', 'JNTUH Hyderabad',
  ];
  static const rideCounts = [1420, 1285, 1110, 980];
  static const captains = [14, 11, 9, 8];
  static const emissions = ['2.1t', '1.9t', '1.6t', '1.4t'];

  @override
  Widget build(BuildContext context) {
    final rows = List<int>.generate(campuses.length, (i) => i)
      ..sort((a, b) {
        final countA = rideCounts[a] + (campusRidesAdded[campuses[a]] ?? 0);
        final countB = rideCounts[b] + (campusRidesAdded[campuses[b]] ?? 0);
        return countB.compareTo(countA);
      });
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _Panel('100-Ride Zone Captain', Icons.emoji_events_outlined, children: [
        Text(captainUnlocked
          ? 'Zone Captain • Secunderabad–HITEC Zone 🏆'
          : 'Zone Captain Progress: 99 / 100 Rides (Secunderabad–HITEC Zone)',
          style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        LinearProgressIndicator(value: captainUnlocked ? 1 : .99, minHeight: 8,
          borderRadius: BorderRadius.circular(8)),
        const SizedBox(height: 12),
        if (captainUnlocked)
          const _Pill('₹0 platform fee active', Icons.check_circle_outline)
        else
          FilledButton.icon(onPressed: onCaptainRide, icon: const Icon(Icons.add),
            label: const Text('+1 Complete Ride (Unlock 100/100)')),
      ]),
      _Panel('30 × 20 Monthly Commuter Streak', Icons.local_fire_department_outlined, children: [
        Text(streakUnlocked
          ? '20 / 20 Streak Unlocked • Free 30-Day Pass Active ✓'
          : '30 × 20 Monthly Streak: 19 / 20 Rides in 30 Days',
          style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        const Text('Complete 20 rides in 30 days to unlock ₹0 convenience fee for next month'),
        const SizedBox(height: 12),
        LinearProgressIndicator(value: streakUnlocked ? 1 : .95, minHeight: 8,
          borderRadius: BorderRadius.circular(8)),
        const SizedBox(height: 12),
        if (!streakUnlocked)
          FilledButton.icon(onPressed: onStreakRide, icon: const Icon(Icons.add),
            label: const Text('+1 Complete Ride')),
      ]),
      _Panel('Inter-College Commute Leaderboard', Icons.leaderboard_outlined, children: [
        DropdownButtonFormField<String>(
          value: selectedCampus,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Your campus'),
          items: [for (final campus in campuses) DropdownMenuItem(value: campus, child: Text(campus))],
          onChanged: (value) { if (value != null) onCampusChanged(value); },
        ),
        const SizedBox(height: 12),
        for (int rank = 0; rank < rows.length; rank++)
          _CampusRankTile(
            rank: rank + 1,
            campus: campuses[rows[rank]],
            rides: rideCounts[rows[rank]] + (campusRidesAdded[campuses[rows[rank]]] ?? 0),
            captains: captains[rows[rank]],
            emissions: emissions[rows[rank]],
            selected: campuses[rows[rank]] == selectedCampus,
          ),
      ]),
      const Padding(
        padding: EdgeInsets.only(top: 12),
        child: Text('Milestones and rankings are a local demo.',
          style: TextStyle(color: teal, fontSize: 12)),
      ),
    ]);
  }
}

class _CampusRankTile extends StatelessWidget {
  final int rank;
  final String campus;
  final int rides;
  final int captains;
  final String emissions;
  final bool selected;
  const _CampusRankTile({
    required this.rank, required this.campus, required this.rides,
    required this.captains, required this.emissions, required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final count = rides.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',');
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: selected ? const Color(0xffdcefe5) : const Color(0xfff4f7f5),
        borderRadius: BorderRadius.circular(16),
        border: selected ? Border.all(color: teal) : null,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('#' + rank.toString() + ' ' + campus,
          style: const TextStyle(fontWeight: FontWeight.w800)),
        if (selected) ...[
          const SizedBox(height: 6),
          const _Pill('Your Campus', Icons.school_outlined),
        ],
        const SizedBox(height: 4),
        Text(count + ' Rides • ' + captains.toString() + ' Zone Captains • ' + emissions + ' CO₂ Saved'),
      ]),
    );
  }
}
