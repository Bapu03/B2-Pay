import 'package:flutter/material.dart';

const purple = Color(0xff5f259f);
const ink = Color(0xff24212b);
const muted = Color(0xff6b6873);
const bg = Color(0xfff5f3f8);

class DemoLogo extends StatelessWidget {
  final double size;
  const DemoLogo({super.key, this.size = 44});
  @override Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(color: purple, borderRadius: BorderRadius.circular(size * .25)),
    child: Icon(Icons.bolt_rounded, color: Colors.white, size: size * .68));
}
class ServiceItem {
  final String name;
  final IconData icon;
  final Color color;
  const ServiceItem(this.name, this.icon, this.color);
}
const transfers = [
  ServiceItem('To Mobile Number', Icons.phone_android_rounded, Color(0xff6650b5)),
  ServiceItem('To Bank Account', Icons.account_balance_rounded, Color(0xff4272b7)),
  ServiceItem('To Self Account', Icons.account_balance_wallet_rounded, Color(0xffdb8050)),
  ServiceItem('Check Balance', Icons.currency_rupee_rounded, Color(0xff318e76)),
];
const bills = [
  ServiceItem('Mobile Recharge', Icons.smartphone_rounded, Color(0xff7951bd)),
  ServiceItem('Electricity', Icons.bolt_rounded, Color(0xffe8a126)),
  ServiceItem('DTH', Icons.satellite_alt_rounded, Color(0xff4879c6)),
  ServiceItem('Gas', Icons.local_fire_department_rounded, Color(0xffe8754c)),
  ServiceItem('Credit Card', Icons.credit_card_rounded, Color(0xff5580ad)),
  ServiceItem('Broadband', Icons.wifi_rounded, Color(0xff508b79)),
];
class ServiceTile extends StatelessWidget {
  final ServiceItem item;
  final VoidCallback onTap;
  const ServiceTile({super.key, required this.item, required this.onTap});
  @override Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(14), onTap: onTap,
    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
      child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
        Container(width: 52, height: 52, decoration: BoxDecoration(
          color: item.color.withOpacity(.11), borderRadius: BorderRadius.circular(16)),
          child: Icon(item.icon, color: item.color, size: 29)),
        const SizedBox(height: 7),
        Text(item.name, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, height: 1.2, fontWeight: FontWeight.w500, color: ink)),
      ])));
}
class SectionCard extends StatelessWidget {
  final String title;
  final List<ServiceItem> items;
  final int columns;
  final ValueChanged<ServiceItem> onTap;
  const SectionCard({super.key, required this.title, required this.items, required this.columns, required this.onTap});
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(14, 16, 14, 10),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: ink)),
      const SizedBox(height: 12),
      GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: columns,
          childAspectRatio: .83, crossAxisSpacing: 4, mainAxisSpacing: 3),
        itemCount: items.length, itemBuilder: (context, i) => ServiceTile(item: items[i], onTap: () => onTap(items[i]))),
    ]));
}
class OfferBanner extends StatelessWidget {
  final VoidCallback onTap;
  const OfferBanner({super.key, required this.onTap});
  @override Widget build(BuildContext context) => InkWell(onTap: onTap,
    borderRadius: BorderRadius.circular(20), child: Container(
      padding: const EdgeInsets.all(20), decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(
          colors: [Color(0xff4d168a), Color(0xff8750c7)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: const Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('DEMO REWARDS', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.bold)),
        SizedBox(height: 6), Text('Explore sample offers', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
        SizedBox(height: 4), Text('No real cashback or payments', style: TextStyle(color: Colors.white70, fontSize: 12)),
      ])), SizedBox(width: 8), Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 48)])));
}
