import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gotogether_rides_client/gotogether_rides_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'screens/mvp_screens.dart';

const String serverUrl = 'https://gotogether-rides.api.serverpod.space/';

const ink = Color(0xff142d39);
const teal = Color(0xff006b64);
const mist = Color(0xfff2f7f5);
const amber = Color(0xfff2b84b);

final clientProvider = Provider<Client>(
  (ref) => Client(serverUrl)..connectivityMonitor = FlutterConnectivityMonitor(),
);
final profileIdProvider = StateProvider<int?>((ref) => null);
final bookingProvider = StateProvider<RideBooking?>((ref) => null);

void main() => runApp(const ProviderScope(child: GoTogetherApp()));

class GoTogetherApp extends StatefulWidget {
  const GoTogetherApp({super.key});

  @override
  State<GoTogetherApp> createState() => _GoTogetherAppState();
}

class _GoTogetherAppState extends State<GoTogetherApp> {
  int? initialTab;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoTogetherRides',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: teal, primary: teal, surface: Colors.white),
        scaffoldBackgroundColor: mist,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xfff6f9f8),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Color(0xffd4ece5),
          height: 70,
        ),
      ),
      builder: (context, child) => LayoutBuilder(
        builder: (context, constraints) {
          final desktop = constraints.maxWidth > 480;
          return ColoredBox(
            color: const Color(0xffdce5ea),
            child: Center(child: SizedBox(
              width: desktop ? 480 : constraints.maxWidth,
              height: constraints.maxHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: mist,
                  borderRadius: BorderRadius.circular(desktop ? 22 : 0),
                  boxShadow: desktop ? const [
                    BoxShadow(color: Color(0x330e2633), blurRadius: 28, offset: Offset(0, 8)),
                  ] : const [],
                ),
                child: ClipRRect(borderRadius: BorderRadius.circular(desktop ? 22 : 0), child: child),
              ),
            )),
          );
        },
      ),
      home: initialTab == null
        ? CommuterEntryScreen(onEnter: (tab) => setState(() => initialTab = tab))
        : HomeShell(initialTab: initialTab!),
    );
  }
}

class HomeShell extends StatefulWidget {
  final int initialTab;
  const HomeShell({super.key, required this.initialTab});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late int selected = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(children: [
          const CommuteBanner(),
          Expanded(child: IndexedStack(
            index: selected,
            children: [
              FindRideScreen(onOpenTrip: () => setState(() => selected = 2)),
              const OfferRideScreen(),
              const ActiveRideAndPassScreen(),
            ],
          )),
        ]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (index) => setState(() => selected = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.search), selectedIcon: Icon(Icons.travel_explore), label: 'Find Ride'),
          NavigationDestination(icon: Icon(Icons.add_road), selectedIcon: Icon(Icons.directions_car), label: 'Offer Ride'),
          NavigationDestination(icon: Icon(Icons.account_circle_outlined), selectedIcon: Icon(Icons.account_circle), label: 'Peer QR & Pass'),
        ],
      ),
    );
  }
}

enum _CommuterRole { passenger, driver }
enum _EntryPath { institution, peers }

class CommuterEntryScreen extends StatefulWidget {
  final ValueChanged<int> onEnter;
  const CommuterEntryScreen({super.key, required this.onEnter});

  @override
  State<CommuterEntryScreen> createState() => _CommuterEntryScreenState();
}

class _CommuterEntryScreenState extends State<CommuterEntryScreen> {
  static const organizations = [
    'CBIT Hyderabad', 'VNR VJIET', 'IIIT Hyderabad',
    'TCS Synergy Park', 'Infosys Pocharam', 'Deloitte HITEC City',
  ];
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  final employeeId = TextEditingController();
  final phoneCtrl = TextEditingController();
  String selectedGender = 'Other';
  final vehicleNumber = TextEditingController();
  _CommuterRole role = _CommuterRole.passenger;
  _EntryPath path = _EntryPath.institution;
  String organization = organizations.first;
  String vehicle = 'Car';

  @override
  void dispose() {
    email.dispose();
    employeeId.dispose();
    phoneCtrl.dispose();
    vehicleNumber.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [ink, teal, Color(0xff087f5b)],
                begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.route, color: amber, size: 30),
              SizedBox(height: 12),
              Text('GoTogetherRides • Hyderabad', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text('Zero-Commission Campus & IT Corridor Carpool',
                style: TextStyle(color: Color(0xffd6e9e5), fontSize: 15)),
            ]),
          ),
          const SizedBox(height: 16),
          Text('Commuter onboarding', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Card(color: Colors.white, child: Padding(
            padding: const EdgeInsets.all(18),
            child: Form(key: form, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text('Choose your role', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              SegmentedButton<_CommuterRole>(
                direction: Axis.vertical,
                segments: const [
                  ButtonSegment(value: _CommuterRole.passenger, label: Text('Passenger (Find Ride)'), icon: Icon(Icons.person_search)),
                  ButtonSegment(value: _CommuterRole.driver, label: Text('Driver / Rider (Offer Ride)'), icon: Icon(Icons.directions_car)),
                ],
                selected: {role},
                onSelectionChanged: (value) => setState(() => role = value.first),
              ),
              const SizedBox(height: 20),
              Text('Community entry', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8, children: [
                ChoiceChip(label: const Text('Campus / Office Email'),
                  selected: path == _EntryPath.institution,
                  onSelected: (_) => setState(() => path = _EntryPath.institution)),
                ChoiceChip(label: const Text('3-Peer QR Circle'),
                  selected: path == _EntryPath.peers,
                  onSelected: (_) => setState(() => path = _EntryPath.peers)),
              ]),
              const SizedBox(height: 16),
              if (path == _EntryPath.institution) ...[
                DropdownButtonFormField<String>(
                  value: organization, isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Organization / College'),
                  items: [for (final name in organizations) DropdownMenuItem(value: name, child: Text(name))],
                  onChanged: (value) { if (value != null) setState(() => organization = value); },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: employeeId,
                  decoration: const InputDecoration(labelText: 'Roll / Employee ID'),
                  validator: (value) => (value ?? '').trim().isEmpty ? 'Enter your roll or employee ID' : null,
                ),
                const SizedBox(height: 12),
                Center(child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: employeeId,
                  builder: (context, value, child) => DynamicQrWidget(
                    data: 'GTR-HYD-' + organization + '-' + value.text.trim(),
                    size: 132,
                  ),
                )),
                const SizedBox(height: 12),
                TextFormField(
                  controller: email, keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Work or College Email', hintText: 'name@cbit.ac.in'),
                  validator: (value) {
                    if (path != _EntryPath.institution) return null;
                    final text = (value ?? '').trim();
                    return text.contains('@') && text.contains('.') ? null : 'Enter an email address';
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Phone Number', hintText: '+919876543210'),
                  validator: (value) => (value ?? '').trim().isEmpty ? 'Enter your phone number' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: selectedGender,
                  decoration: const InputDecoration(labelText: 'Gender'),
                  items: [for (final gender in ['Male', 'Female', 'Other'])
                    DropdownMenuItem(value: gender, child: Text(gender))],
                  onChanged: (value) { if (value != null) setState(() => selectedGender = value); },
                ),
                if (role == _CommuterRole.driver) ...[
                  const SizedBox(height: 16),
                  Text('Vehicle type', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'Car', label: Text('Car'), icon: Icon(Icons.directions_car)),
                      ButtonSegment(value: 'Bike', label: Text('Bike'), icon: Icon(Icons.two_wheeler)),
                    ],
                    selected: {vehicle},
                    onSelectionChanged: (value) => setState(() => vehicle = value.first),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: vehicleNumber,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(labelText: 'Vehicle Number', hintText: 'TS 09 ...'),
                    validator: (value) => role == _CommuterRole.driver && path == _EntryPath.institution &&
                      (value ?? '').trim().isEmpty ? 'Enter your vehicle number' : null,
                  ),
                ],
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () {
                    if (form.currentState!.validate()) widget.onEnter(role == _CommuterRole.passenger ? 0 : 1);
                  },
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Enter GoTogetherRides'),
                ),
              ] else ...[
                const Icon(Icons.qr_code_2, size: 72, color: teal),
                const SizedBox(height: 8),
                const Text('No college or office email? Get vouched by 3 active community peers via QR scan.'),
                const SizedBox(height: 8),
                const Text('Peer QR onboarding is unavailable in this build.'),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => setState(() => path = _EntryPath.institution),
                  child: const Text('Use campus / office email'),
                ),
              ],
            ])),
          )),
        ],
      )),
    );
  }
}


// A deterministic decorative pattern. It is not a scannable QR code.
class DynamicQrWidget extends StatelessWidget {
  final String data;
  final double size;
  const DynamicQrWidget({super.key, required this.data, required this.size});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Semantics(
        label: 'Decorative QR-style pattern',
        child: Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: CustomPaint(painter: _QrPatternPainter(data)),
        ),
      ),
      const SizedBox(height: 6),
      Text(data, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
    ]);
  }
}

class _QrPatternPainter extends CustomPainter {
  final String data;
  const _QrPatternPainter(this.data);
  static const int modules = 21;

  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.shortestSide / modules;
    final dark = Paint()..color = ink..isAntiAlias = false;
    final light = Paint()..color = Colors.white..isAntiAlias = false;
    canvas.drawRect(Offset.zero & size, light);

    void square(int x, int y, int width, Paint paint) {
      canvas.drawRect(Rect.fromLTWH(x * unit, y * unit, width * unit, width * unit), paint);
    }

    int seed = 1;
    for (final code in data.codeUnits) {
      seed = (seed * 31 + code) & 0x7fffffff;
    }
    for (int y = 0; y < modules; y++) {
      for (int x = 0; x < modules; x++) {
        final finderArea = (x < 8 && y < 8) || (x >= 13 && y < 8) || (x < 8 && y >= 13);
        if (finderArea) continue;
        seed ^= (seed << 13) & 0x7fffffff;
        seed ^= seed >> 17;
        seed ^= (seed << 5) & 0x7fffffff;
        if ((seed & 1) == 1) square(x, y, 1, dark);
      }
    }
    for (final corner in const [(0, 0), (14, 0), (0, 14)]) {
      square(corner.$1, corner.$2, 7, dark);
      square(corner.$1 + 1, corner.$2 + 1, 5, light);
      square(corner.$1 + 2, corner.$2 + 2, 3, dark);
    }
  }

  @override
  bool shouldRepaint(covariant _QrPatternPainter oldDelegate) => oldDelegate.data != data;
}
