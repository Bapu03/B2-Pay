import 'package:flutter/material.dart';
import 'widgets/ui.dart';

void main() => runApp(const PaywaveApp());
class PaywaveApp extends StatelessWidget {
  const PaywaveApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'PayWave DEMO', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: purple),
      scaffoldBackgroundColor: bg, fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(backgroundColor: purple, foregroundColor: Colors.white)),
    home: const Dashboard());
}
class Dashboard extends StatefulWidget {
  const Dashboard({super.key});
  @override State<Dashboard> createState() => _DashboardState();
}
class _DashboardState extends State<Dashboard> {
  int tab = 0;
  final search = TextEditingController();
  String query = '';
  final labels = const ['Home', 'History', 'Scan', 'Rewards', 'Profile'];
  final icons = const [Icons.home_rounded, Icons.receipt_long_rounded, Icons.qr_code_scanner_rounded, Icons.card_giftcard_rounded, Icons.person_rounded];
  @override void dispose() { search.dispose(); super.dispose(); }
  void open(String title, [String description = 'This is a fictional preview. No real payment is available.']) {
    FocusScope.of(context).unfocus();
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => DemoPage(title: title, description: description)));
  }
  void changeTab(int i) { FocusScope.of(context).unfocus(); setState(() => tab = i); }
  Widget home() {
    final matches = [...transfers, ...bills].where((s) => s.name.toLowerCase().contains(query.toLowerCase())).toList();
    return Column(children: [
      Container(color: purple, padding: const EdgeInsets.fromLTRB(16, 10, 16, 16), child: Column(children: [
        Row(children: [
          InkWell(onTap: () => changeTab(4), borderRadius: BorderRadius.circular(24), child: const CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.person_outline, color: Colors.white))),
          const SizedBox(width: 10),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('PayWave', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 22)),
            Text('DEMO • Fictional app', style: TextStyle(color: Colors.white70, fontSize: 11))])),
          IconButton(onPressed: () => open('Notifications', 'You have no demo notifications.'), icon: const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 27)),
          IconButton(onPressed: () => changeTab(2), icon: const Icon(Icons.qr_code_scanner_rounded, color: Colors.white, size: 27)),
        ]),
        const SizedBox(height: 14),
        TextField(controller: search, onChanged: (v) => setState(() => query = v.trim()),
          decoration: InputDecoration(filled: true, fillColor: Colors.white, hintText: 'Search services',
            prefixIcon: const Icon(Icons.search, color: muted),
            suffixIcon: query.isEmpty ? null : IconButton(icon: const Icon(Icons.close), onPressed: () { search.clear(); setState(() => query = ''); }),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(vertical: 13))),
      ])),
      Expanded(child: ListView(padding: const EdgeInsets.all(12), keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, children: [
        if (query.isNotEmpty) ...[
          if (matches.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Text('No matching services.'))
          else SectionCard(title: 'Search results', items: matches, columns: 4, onTap: (s) => open(s.name)),
        ] else ...[
          SectionCard(title: 'Money Transfer', items: transfers, columns: 4, onTap: (s) => open(s.name)),
          const SizedBox(height: 12),
          SectionCard(title: 'Recharge & Bills', items: bills, columns: 3, onTap: (s) => open(s.name)),
          const SizedBox(height: 12),
          OfferBanner(onTap: () => changeTab(3)),
          const SizedBox(height: 12),
        ],
      ])),
    ]);
  }
  Widget page(int i) {
    switch (i) {
      case 0: return home();
      case 1: return const TabPage(title: 'History', icon: Icons.receipt_long_rounded, message: 'No demo transactions yet.');
      case 2: return const TabPage(title: 'Scan', icon: Icons.qr_code_scanner_rounded, message: 'Demo scanner preview. Camera scanning is disabled.');
      case 3: return const TabPage(title: 'Rewards', icon: Icons.card_giftcard_rounded, message: 'Sample offer: 50 demo points. No real cashback.');
      default: return const TabPage(title: 'Profile', icon: Icons.person_rounded, message: 'Demo User • Fictional profile');
    }
  }
  @override Widget build(BuildContext context) => PopScope(
    canPop: tab == 0, onPopInvoked: (didPop) { if (!didPop && tab != 0) changeTab(0); },
    child: Scaffold(body: SafeArea(bottom: false, child: AnimatedSwitcher(duration: const Duration(milliseconds: 220),
      child: KeyedSubtree(key: ValueKey(tab), child: page(tab)))),
      bottomNavigationBar: NavigationBar(height: 68, selectedIndex: tab, onDestinationSelected: changeTab,
        backgroundColor: Colors.white, indicatorColor: const Color(0xffeadcf8),
        destinations: List.generate(5, (i) => NavigationDestination(icon: Icon(icons[i], color: tab == i ? purple : muted), label: labels[i])))));
}
class TabPage extends StatelessWidget {
  final String title, message;
  final IconData icon;
  const TabPage({super.key, required this.title, required this.icon, required this.message});
  @override Widget build(BuildContext context) => Column(children: [
    Container(width: double.infinity, color: purple, padding: const EdgeInsets.all(20), child: Text('$title  ·  DEMO', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))),
    Expanded(child: Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: purple, size: 72), const SizedBox(height: 16),
      Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, color: ink)),
    ]))))]);
}
class DemoPage extends StatelessWidget {
  final String title, description;
  const DemoPage({super.key, required this.title, required this.description});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text('$title · DEMO')),
    body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
      const DemoLogo(size: 72), const SizedBox(height: 18), Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), Text(description, textAlign: TextAlign.center), const SizedBox(height: 20),
      FilledButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Back to home')),
    ]))));
}
