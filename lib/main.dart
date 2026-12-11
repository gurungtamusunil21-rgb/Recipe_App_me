import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FintechApp());
}

class FintechApp extends StatelessWidget {
  const FintechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6558F5),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const FintechHome(),
    );
  }
}

class FintechHome extends StatefulWidget {
  const FintechHome({super.key});

  @override
  State<FintechHome> createState() => _FintechHomeState();
}

class _FintechHomeState extends State<FintechHome> {
  int _selectedIndex = 0;

  static const _transactions = [
    _Transaction(
      name: 'Spotify',
      category: 'Entertainment',
      amount: -12.99,
      icon: Icons.music_note_rounded,
      color: Color(0xFF1DB954),
    ),
    _Transaction(
      name: 'Salary',
      category: 'Income',
      amount: 4250,
      icon: Icons.account_balance_wallet_rounded,
      color: Color(0xFF6558F5),
    ),
    _Transaction(
      name: 'Whole Foods',
      category: 'Groceries',
      amount: -84.32,
      icon: Icons.shopping_basket_rounded,
      color: Color(0xFFFF9F43),
    ),
    _Transaction(
      name: 'Uber',
      category: 'Transport',
      amount: -24.80,
      icon: Icons.directions_car_rounded,
      color: Color(0xFF111111),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      _Dashboard(transactions: _transactions),
      const _StatsPage(),
      const _CardsPage(),
      const _ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline_rounded),
            selectedIcon: Icon(Icons.pie_chart_rounded),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(Icons.credit_card_outlined),
            selectedIcon: Icon(Icons.credit_card_rounded),
            label: 'Cards',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _Dashboard extends StatelessWidget {
  const _Dashboard({required this.transactions});

  final List<_Transaction> transactions;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 23,
              backgroundColor: Color(0xFFE5E1FF),
              child: Text(
                'AM',
                style: TextStyle(
                  color: Color(0xFF6558F5),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good morning',
                    style: TextStyle(color: Color(0xFF7A8090), fontSize: 13),
                  ),
                  Text(
                    'Alex Morgan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6558F5), Color(0xFF897DF7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6558F5).withValues(alpha: 0.25),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total balance',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              SizedBox(height: 8),
              Text(
                '\$12,486.50',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: _BalanceDetail(
                      label: 'Income',
                      amount: '\$5,240',
                      icon: Icons.arrow_downward_rounded,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _BalanceDetail(
                      label: 'Spending',
                      amount: '\$2,150',
                      icon: Icons.arrow_upward_rounded,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _QuickAction(icon: Icons.add_rounded, label: 'Add money'),
            _QuickAction(icon: Icons.swap_horiz_rounded, label: 'Transfer'),
            _QuickAction(icon: Icons.receipt_long_rounded, label: 'Pay bills'),
            _QuickAction(icon: Icons.more_horiz_rounded, label: 'More'),
          ],
        ),
        const SizedBox(height: 26),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            TextButton(onPressed: () {}, child: const Text('See all')),
          ],
        ),
        const SizedBox(height: 4),
        ...transactions.map((transaction) {
          final isIncome = transaction.amount > 0;
          final amount = transaction.amount.abs().toStringAsFixed(2);
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 5),
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: transaction.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(transaction.icon, color: transaction.color),
            ),
            title: Text(
              transaction.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              transaction.category,
              style: const TextStyle(color: Color(0xFF7A8090)),
            ),
            trailing: Text(
              '${isIncome ? '+' : '-'}\$$amount',
              style: TextStyle(
                color: isIncome
                    ? const Color(0xFF20A66A)
                    : const Color(0xFF171A21),
                fontWeight: FontWeight.w700,
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _BalanceDetail extends StatelessWidget {
  const _BalanceDetail({
    required this.label,
    required this.amount,
    required this.icon,
  });

  final String label;
  final String amount;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
                Text(
                  amount,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
              border: Border.all(color: const Color(0xFFE9EBF2)),
            ),
            child: Icon(icon, color: const Color(0xFF6558F5)),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _StatsPage extends StatelessWidget {
  const _StatsPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'Spending overview',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 18),
        _SimpleCard(
          title: 'Monthly spending',
          value: '\$2,150.40',
          subtitle: '14% less than last month',
        ),
      ],
    );
  }
}

class _CardsPage extends StatelessWidget {
  const _CardsPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'My cards',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 18),
        _SimpleCard(
          title: 'Finora debit card',
          value: '•••• 4821',
          subtitle: 'Active',
        ),
      ],
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'Profile',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 18),
        _SimpleCard(
          title: 'Alex Morgan',
          value: 'Demo account',
          subtitle: 'Personal finance',
        ),
      ],
    );
  }
}

class _SimpleCard extends StatelessWidget {
  const _SimpleCard({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFF7A8090))),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: Color(0xFF20A66A))),
        ],
      ),
    );
  }
}

class _Transaction {
  const _Transaction({
    required this.name,
    required this.category,
    required this.amount,
    required this.icon,
    required this.color,
  });

  final String name;
  final String category;
  final double amount;
  final IconData icon;
  final Color color;
}
