import 'package:flutter/material.dart';

void main() {
  runApp(const MyMobileBankingApp());
}

class MyMobileBankingApp extends StatelessWidget {
  const MyMobileBankingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BCA Mobile Replica',
      theme: ThemeData(
        primaryColor: const Color(0xFF0066CC), // Warna tema BCA biru
        fontFamily: 'Roboto',
      ),
      home: const HalamanUtamaBanking(),
    );
  }
}

class HalamanUtamaBanking extends StatelessWidget {
  const HalamanUtamaBanking({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- APPBAR ---
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Row(
          children: [
            Icon(Icons.account_balance, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'BCA Mobile',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.notifications, color: Colors.white),
          SizedBox(width: 16),
          Icon(Icons.settings, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),

      // --- BAGIAN UTAMA ---
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- KARTU SALDO ---
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0066CC),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'REKENING TABUNGAN',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '**** 1234',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Icon(Icons.visibility_off, color: Colors.white),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'SALDO SAAT INI',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Rp 200.500.000',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            // --- TOMBOL FITUR UTAMA ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _TombolFitur(icon: Icons.send, label: 'Transfer'),
                  _TombolFitur(icon: Icons.history, label: 'Riwayat'),
                  _TombolFitur(icon: Icons.payment, label: 'Bayar'),
                  _TombolFitur(icon: Icons.add_circle, label: 'Top Up'),
                  _TombolFitur(icon: Icons.qr_code, label: 'QRIS'),
                  _TombolFitur(icon: Icons.card_giftcard, label: 'Voucher'),
                  _TombolFitur(icon: Icons.money, label: 'Investasi'),
                  _TombolFitur(icon: Icons.more_horiz, label: 'Lainnya'),
                ],
              ),
            ),

            // --- BAGIAN INFORMASI ---
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Promo Terbaru',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  ListTile(
                    leading: Icon(Icons.discount, color: Color(0xFF0066CC)),
                    title: Text('Cashback 15% untuk Transfer Antar Bank'),
                    subtitle: Text('Berlaku hingga 30 April 2027'),
                  ),
                  ListTile(
                    leading: Icon(Icons.flight, color: Color(0xFF0066CC)),
                    title: Text('Diskon Tiket Pesawat hingga 50%'),
                    subtitle: Text('Beli melalui BCA Mobile'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- WIDGET TOMBOL FITUR ---
class _TombolFitur extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TombolFitur({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF0066CC).withOpacity(0.1),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Icon(icon, color: const Color(0xFF0066CC), size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}