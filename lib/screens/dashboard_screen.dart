import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'welcome_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildBalanceCard(),
                  const SizedBox(height: 28),
                  _buildQuickActions(),
                  const SizedBox(height: 28),
                  _buildSectionTitle('Tu Portafolio'),
                  const SizedBox(height: 14),
                  _buildPortfolioList(),
                  const SizedBox(height: 28),
                  _buildSectionTitle('Actividad Reciente'),
                  const SizedBox(height: 14),
                  _buildRecentActivity(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, _, _) => const WelcomeScreen(),
                  transitionsBuilder: (_, animation, _, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  transitionDuration: const Duration(milliseconds: 400),
                ),
              );
            },
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white60,
                size: 18,
              ),
            ),
          ),
          // Title center
          Column(
            children: [
              Text(
                'Mi Billetera',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  color: Colors.white38,
                  letterSpacing: 0.3,
                ),
              ),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Colors.white, Color(0xFFFF8C00)],
                ).createShader(bounds),
                child: Text(
                  'Niels',
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFFFF8C00), Color(0xFFFF4500)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF6B00).withOpacity(0.5),
                  blurRadius: 14,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: const Icon(
              Icons.currency_bitcoin,
              color: Colors.white,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A1A), Color(0xFF141414)],
          ),
          border: Border.all(
            color: const Color(0xFFFF6B00).withOpacity(0.4),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF6B00).withOpacity(0.18),
              blurRadius: 30,
              spreadRadius: 0,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Saldo Total',
                  style: GoogleFonts.outfit(
                    color: Colors.white38,
                    fontSize: 14,
                    letterSpacing: 0.3,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '▲ En vivo',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF4CAF50),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              '\$12,450.00',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '≈ 0.2038 BTC',
              style: GoogleFonts.outfit(color: Colors.white38, fontSize: 14),
            ),
            const SizedBox(height: 20),
            Container(height: 1, color: Colors.white10),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildBalanceStat(
                  Icons.trending_up,
                  '+\$648.20',
                  '+5.4%',
                  Colors.green,
                ),
                const SizedBox(width: 24),
                _buildBalanceStat(
                  Icons.calendar_today_outlined,
                  'Esta semana',
                  null,
                  Colors.white38,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceStat(
    IconData icon,
    String primary,
    String? secondary,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              primary,
              style: GoogleFonts.outfit(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (secondary != null)
              Text(
                secondary,
                style: GoogleFonts.outfit(
                  color: const Color(0xFF4CAF50),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildActionBtn(
            Icons.arrow_upward_rounded,
            'Enviar',
            const Color(0xFFFF6B00),
          ),
          _buildActionBtn(
            Icons.arrow_downward_rounded,
            'Recibir',
            const Color(0xFF00BCD4),
          ),
          _buildActionBtn(
            Icons.swap_horiz_rounded,
            'Swap',
            const Color(0xFF9C27B0),
          ),
          _buildActionBtn(Icons.more_horiz_rounded, 'Más', Colors.white30),
        ],
      ),
    );
  }

  Widget _buildActionBtn(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withOpacity(0.3), width: 1),
          ),
          child: Icon(icon, color: color, size: 26),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.outfit(
            color: Colors.white60,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          Text(
            'Ver todo',
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: const Color(0xFFFF6B00),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioList() {
    final cryptos = [
      {
        'name': 'Bitcoin',
        'symbol': 'BTC',
        'price': '\$61,240',
        'amount': '0.1208 BTC',
        'change': '+2.4%',
        'up': true,
        'color': const Color(0xFFFF8C00),
        'icon': Icons.currency_bitcoin,
      },
      {
        'name': 'Ethereum',
        'symbol': 'ETH',
        'price': '\$3,820',
        'amount': '0.8 ETH',
        'change': '+1.1%',
        'up': true,
        'color': const Color(0xFF627EEA),
        'icon': Icons.diamond_outlined,
      },
      {
        'name': 'Solana',
        'symbol': 'SOL',
        'price': '\$142.5',
        'amount': '12.5 SOL',
        'change': '+4.8%',
        'up': true,
        'color': const Color(0xFF9945FF),
        'icon': Icons.auto_awesome,
      },
    ];

    return Column(children: cryptos.map((c) => _buildCryptoRow(c)).toList());
  }

  Widget _buildCryptoRow(Map<String, dynamic> crypto) {
    final bool isUp = crypto['up'] as bool;
    final Color changeColor = isUp ? const Color(0xFF4CAF50) : Colors.red;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white10, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: (crypto['color'] as Color).withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                crypto['icon'] as IconData,
                color: crypto['color'] as Color,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    crypto['name'] as String,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    crypto['amount'] as String,
                    style: GoogleFonts.outfit(
                      color: Colors.white38,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  crypto['price'] as String,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: changeColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    crypto['change'] as String,
                    style: GoogleFonts.outfit(
                      color: changeColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    final transactions = [
      {
        'title': 'Compra Bitcoin',
        'subtitle': 'Hace 2 horas',
        'amount': '+0.008 BTC',
        'isIncome': true,
        'icon': Icons.arrow_downward_rounded,
        'color': const Color(0xFF4CAF50),
      },
      {
        'title': 'Envío Ethereum',
        'subtitle': 'Ayer, 8:42 PM',
        'amount': '-0.12 ETH',
        'isIncome': false,
        'icon': Icons.arrow_upward_rounded,
        'color': const Color(0xFFFF5252),
      },
      {
        'title': 'Swap SOL → BTC',
        'subtitle': 'Hace 3 días',
        'amount': '5 SOL → 0.012 BTC',
        'isIncome': true,
        'icon': Icons.swap_horiz_rounded,
        'color': const Color(0xFF9C27B0),
      },
    ];

    return Column(
      children: transactions.map((tx) => _buildTransactionRow(tx)).toList(),
    );
  }

  Widget _buildTransactionRow(Map<String, dynamic> tx) {
    final Color color = tx['color'] as Color;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white10, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(tx['icon'] as IconData, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tx['title'] as String,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    tx['subtitle'] as String,
                    style: GoogleFonts.outfit(
                      color: Colors.white38,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              tx['amount'] as String,
              style: GoogleFonts.outfit(
                color: (tx['isIncome'] as bool)
                    ? const Color(0xFF4CAF50)
                    : const Color(0xFFFF5252),
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
