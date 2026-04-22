import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import '../ticket/ticket_list_screen.dart';
import '../notification/notification_screen.dart';
import '../../data/dummy_data.dart'; // Pastikan path ini benar ke file dummy abang

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  
  // Fungsi untuk refresh tampilan saat balik dari halaman lain
  void _refreshData() {
    if (mounted) {
      setState(() {
        // Build ulang widget untuk menghitung data dummy terbaru
      });
    }
  }

  void handleLogout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Menghitung ulang jumlah tiket dari file dummy_data setiap kali build dipanggil
    final totalTickets = dummyTickets.length;
    final openCount = dummyTickets.where((t) => t.status == "Open").length;
    final inProgressCount =
        dummyTickets.where((t) => t.status == "In Progress").length;
    final closedCount = dummyTickets.where((t) => t.status == "Closed").length;

    return Scaffold(
      backgroundColor: const Color(0xFF0F1621),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── HEADER ──────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: _Header(onLogout: () => handleLogout(context)),
            ),

            // ── HERO TOTAL CARD ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: _HeroCard(total: totalTickets),
              ),
            ),

            // ── SECTION LABEL ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 14),
                child: Text(
                  "STATUS TIKET",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.5,
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
              ),
            ),

            // ── STATUS GRID ──────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                delegate: SliverChildListDelegate([
                  _StatusCard(
                    label: "Open",
                    count: openCount,
                    icon: Icons.radio_button_unchecked_rounded,
                    gradientColors: [
                      const Color(0xFFFF4D6D),
                      const Color(0xFFFF8FA3),
                    ],
                    bgColor: const Color(0xFF2A1520),
                  ),
                  _StatusCard(
                    label: "In Progress",
                    count: inProgressCount,
                    icon: Icons.autorenew_rounded,
                    gradientColors: [
                      const Color(0xFFFF9500),
                      const Color(0xFFFFCC02),
                    ],
                    bgColor: const Color(0xFF241C0F),
                  ),
                  _StatusCard(
                    label: "Closed",
                    count: closedCount,
                    icon: Icons.check_circle_outline_rounded,
                    gradientColors: [
                      const Color(0xFF00C896),
                      const Color(0xFF00E5B0),
                    ],
                    bgColor: const Color(0xFF0E2420),
                  ),
                ]),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
              ),
            ),

            // ── QUICK ACTIONS ────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 14),
                child: Text(
                  "AKSI CEPAT",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.5,
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _ActionTile(
                      icon: Icons.confirmation_number_outlined,
                      title: "Lihat Semua Tiket",
                      subtitle: "$totalTickets tiket aktif dalam sistem",
                      accent: const Color(0xFF3D8EFF),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TicketListScreen(),
                          ),
                        );
                        _refreshData();
                      },
                    ),
                    const SizedBox(height: 12),
                    _ActionTile(
                      icon: Icons.notifications_outlined,
                      title: "Notifikasi",
                      subtitle: "Lihat pemberitahuan terbaru",
                      accent: const Color(0xFFAA6FF0),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotificationScreen(),
                          ),
                        );
                        _refreshData();
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }
}

// ── SUB-WIDGETS ─────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final VoidCallback onLogout;
  const _Header({required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 12, 0),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF3D8EFF), Color(0xFF7B5EFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Selamat datang 👋",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.5),
                ),
              ),
              const Text(
                "Dashboard",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: onLogout,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.logout_rounded,
                    size: 15,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "Keluar",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  final int total;
  const _HeroCard({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A3A6B), Color(0xFF0A1F3F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: const Color(0xFF3D8EFF).withValues(alpha: 0.25),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3D8EFF).withValues(alpha: 0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total Tiket",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.55),
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "$total",
                  style: const TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1,
                    letterSpacing: -2,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3D8EFF).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Semua status",
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF7BB3FF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF3D8EFF).withValues(alpha: 0.12),
              border: Border.all(
                color: const Color(0xFF3D8EFF).withValues(alpha: 0.3),
              ),
            ),
            child: const Icon(
              Icons.confirmation_number_rounded,
              color: Color(0xFF3D8EFF),
              size: 34,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final String label;
  final int count;
  final IconData icon;
  final List<Color> gradientColors;
  final Color bgColor;

  const _StatusCard({
    required this.label,
    required this.count,
    required this.icon,
    required this.gradientColors,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: gradientColors.first.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors.map((c) => c.withValues(alpha: 0.2)).toList(),
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: gradientColors,
              ).createShader(bounds),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(height: 12),
          ShaderMask(
            shaderCallback: (bounds) =>
                LinearGradient(colors: gradientColors).createShader(bounds),
            child: Text(
              "$count",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF161F2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.07),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Colors.white.withValues(alpha: 0.2),
            ),
          ],
        ),
      ),
    );
  }
}