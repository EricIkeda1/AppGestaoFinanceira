import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';

void main() => runApp(const Cr3s1aApp());

const purple = Color(0xFF7041DC);
const ink = Color(0xFF251A43);
const muted = Color(0xFF9189A6);
const lavender = Color(0xFFF3EEFF);

class Cr3s1aApp extends StatelessWidget {
  const Cr3s1aApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'CR3S1A',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.light),
      scaffoldBackgroundColor: const Color(0xFFF7F4FF),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0xFFECE6F7)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFEDE5FF),
        height: 72,
        labelTextStyle: WidgetStateProperty.all(const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      ),
    ),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.12)),
      child: child!,
    ),
    home: const WelcomeFlow(),
  );
}

class WelcomeFlow extends StatefulWidget {
  const WelcomeFlow({super.key});

  @override
  State<WelcomeFlow> createState() => _WelcomeFlowState();
}

class _WelcomeFlowState extends State<WelcomeFlow> {
  bool showForm = false;
  bool createAccount = false;
  bool entered = false;
  bool obscurePassword = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void continueDemo() {
    if (emailController.text.trim().isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha e-mail e senha para continuar.')),
      );
      return;
    }
    setState(() => entered = true);
  }

  @override
  Widget build(BuildContext context) {
    if (entered) return const HomeShell();

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6F1FF), Color(0xFFEDE4FF), Color(0xFFF9F6FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -85,
              right: -90,
              child: _glowCircle(250, const Color(0xFFD8C5FF)),
            ),
            Positioned(
              bottom: -100,
              left: -105,
              child: _glowCircle(270, const Color(0xFFE2D5FF)),
            ),
            SafeArea(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 240),
                child: showForm ? _buildForm() : _buildWelcome(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glowCircle(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: .48),
      shape: BoxShape.circle,
    ),
  );

  Widget _buildWelcome() => SingleChildScrollView(
    key: const ValueKey('welcome'),
    padding: const EdgeInsets.fromLTRB(28, 30, 28, 32),
    child: ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height - 95,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [Color(0xFFA783FF), Color(0xFF6738DF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: purple.withValues(alpha: .25),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: const Icon(
              Icons.auto_graph_rounded,
              size: 52,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'CR3S1A',
            style: TextStyle(
              color: ink,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.2,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Sua vida financeira\nno controle.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF655780),
              fontSize: 17,
              height: 1.35,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Organize suas finanças, acompanhe suas metas e evolua com mais tranquilidade.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 11, height: 1.6),
          ),
          const SizedBox(height: 34),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => setState(() {
                showForm = true;
                createAccount = false;
              }),
              child: const Text('Entrar'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => setState(() {
                showForm = true;
                createAccount = true;
              }),
              child: const Text('Criar conta'),
            ),
          ),
          const SizedBox(height: 25),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline_rounded, size: 13, color: muted),
              SizedBox(width: 6),
              Text(
                'Uma experiência financeira mais organizada',
                style: TextStyle(color: muted, fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _buildForm() => SingleChildScrollView(
    key: const ValueKey('access-form'),
    padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          onPressed: () => setState(() => showForm = false),
          icon: const Icon(Icons.close_rounded),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: purple,
          ),
        ),
        const SizedBox(height: 23),
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            gradient: const LinearGradient(
              colors: [Color(0xFFA783FF), Color(0xFF6738DF)],
            ),
          ),
          child: const Icon(
            Icons.auto_graph_rounded,
            color: Colors.white,
            size: 29,
          ),
        ),
        const SizedBox(height: 22),
        Text(
          createAccount ? 'Crie sua conta!' : 'Bem-vindo de volta!',
          style: const TextStyle(
            color: ink,
            fontSize: 25,
            fontWeight: FontWeight.w900,
            letterSpacing: -.7,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          createAccount
              ? 'Comece a organizar sua vida financeira.'
              : 'Faça login para continuar sua jornada financeira.',
          style: const TextStyle(color: muted, fontSize: 11),
        ),
        const SizedBox(height: 27),
        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'E-mail',
            hintText: 'seuemail@exemplo.com',
            prefixIcon: Icon(Icons.mail_outline_rounded),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 13),
        TextField(
          controller: passwordController,
          obscureText: obscurePassword,
          decoration: InputDecoration(
            labelText: 'Senha',
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            suffixIcon: IconButton(
              onPressed: () => setState(() => obscurePassword = !obscurePassword),
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
            ),
            border: const OutlineInputBorder(),
          ),
        ),
        if (!createAccount)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('A recuperação de senha será conectada à API.'),
                ),
              ),
              child: const Text('Esqueci minha senha'),
            ),
          )
        else
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(
              'Ao criar sua conta, você concorda com os termos e a política de privacidade.',
              style: TextStyle(color: muted, fontSize: 9, height: 1.5),
            ),
          ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: continueDemo,
            child: Text(createAccount ? 'Criar conta' : 'Entrar'),
          ),
        ),
        const SizedBox(height: 18),
        const Row(
          children: [
            Expanded(child: Divider(color: Color(0xFFE6DFF0))),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text('ou continue com', style: TextStyle(color: muted, fontSize: 9)),
            ),
            Expanded(child: Divider(color: Color(0xFFE6DFF0))),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Google será conectado futuramente.')),
                ),
                icon: const Icon(Icons.g_mobiledata_rounded, size: 22),
                label: const Text('Google'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('GitHub será conectado futuramente.')),
                ),
                icon: const Icon(Icons.code_rounded, size: 18),
                label: const Text('GitHub'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Center(
          child: TextButton(
            onPressed: () => setState(() => createAccount = !createAccount),
            child: Text(
              createAccount
                  ? 'Já tem uma conta? Entrar'
                  : 'Ainda não tem conta? Criar conta',
            ),
          ),
        ),
        const SizedBox(height: 5),
        const Center(
          child: Text(
            'Modo demonstração · A autenticação ainda não está conectada.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 8),
          ),
        ),
      ],
    ),
  );
}

class FinanceTransaction {
  const FinanceTransaction(this.title, this.category, this.amount, this.income, this.icon);
  final String title;
  final String category;
  final double amount;
  final bool income;
  final IconData icon;
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selected = 0;
  int transactionFilter = 0;
  final List<FinanceTransaction> transactions = [
    const FinanceTransaction('Salário', 'Renda mensal · Hoje, 09:30', 5200, true, Icons.add_card_rounded),
    const FinanceTransaction('Supermercado', 'Alimentação · Hoje, 08:15', 284.90, false, Icons.shopping_basket_outlined),
    const FinanceTransaction('Internet', 'Moradia · Ontem, 18:42', 119.90, false, Icons.wifi_rounded),
  ];

  Future<void> addTransaction() async {
    final title = TextEditingController();
    final value = TextEditingController();
    bool income = false;
    final item = await showModalBottomSheet<FinanceTransaction>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
            decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(child: Container(width: 38, height: 4, decoration: BoxDecoration(color: const Color(0xFFE6E0F0), borderRadius: BorderRadius.circular(8)))),
              const SizedBox(height: 20),
              const Text('Nova transação', style: TextStyle(color: ink, fontSize: 21, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Despesa'), icon: Icon(Icons.receipt_long_rounded)),
                  ButtonSegment(value: true, label: Text('Receita'), icon: Icon(Icons.add_card_rounded)),
                ],
                selected: {income},
                onSelectionChanged: (v) => setSheetState(() => income = v.first),
              ),
              const SizedBox(height: 14),
              TextField(controller: title, decoration: const InputDecoration(labelText: 'Descrição', hintText: 'Ex.: Mercado, salário...', border: OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: value, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Valor', prefixText: 'R\$ ', border: OutlineInputBorder())),
              const SizedBox(height: 18),
              SizedBox(width: double.infinity, child: FilledButton(
                onPressed: () {
                  final amount = double.tryParse(value.text.replaceAll(',', '.'));
                  if (title.text.trim().isEmpty || amount == null || amount <= 0) return;
                  Navigator.pop(context, FinanceTransaction(
                    title.text.trim(), 'Adicionada agora', amount, income,
                    income ? Icons.add_card_rounded : Icons.receipt_long_rounded,
                  ));
                },
                child: const Text('Salvar transação'),
              )),
            ]),
          ),
        ),
      ),
    );
    title.dispose();
    value.dispose();
    if (item != null && mounted) {
      setState(() { transactions.insert(0, item); selected = 1; });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      _topBar(),
      Expanded(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            final slide = Tween<Offset>(
              begin: const Offset(.025, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(position: slide, child: child),
            );
          },
          child: _content(),
        ),
      ),
    ])),
    floatingActionButton: selected < 4 ? FloatingActionButton(
      onPressed: addTransaction,
      backgroundColor: purple,
      foregroundColor: Colors.white,
      tooltip: 'Nova transação',
      child: const Icon(Icons.add_rounded, size: 25),
    ) : null,
    bottomNavigationBar: NavigationBar(
      selectedIndex: selected,
      onDestinationSelected: (index) => setState(() => selected = index),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Início'),
        NavigationDestination(icon: Icon(Icons.receipt_long_rounded), label: 'Transações'),
        NavigationDestination(icon: Icon(Icons.track_changes_outlined), selectedIcon: Icon(Icons.track_changes_rounded), label: 'Metas'),
        NavigationDestination(icon: Icon(Icons.insert_chart_outlined_rounded), selectedIcon: Icon(Icons.insert_chart_rounded), label: 'Relatórios'),
        NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Perfil'),
      ],
    ),
  );

  Widget _topBar() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 13, 20, 10),
    child: Row(children: [
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Olá, Eric 👋', style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 19, letterSpacing: -.5)),
        SizedBox(height: 3),
        Text('Que bom te ver de volta!', style: TextStyle(color: Color(0xFF716584), fontSize: 9, fontWeight: FontWeight.w500)),
      ])),
      IconButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Você está em dia.'))),
        style: IconButton.styleFrom(backgroundColor: Colors.white, foregroundColor: ink, side: const BorderSide(color: Color(0xFFECE6F7))),
        icon: const Icon(Icons.notifications_none_rounded, size: 19),
      ),
      const SizedBox(width: 5),
      const CircleAvatar(radius: 17, backgroundColor: Color(0xFFE9DEFF), child: Text('EY', style: TextStyle(color: purple, fontWeight: FontWeight.w800, fontSize: 10))),
    ]),
  );

  Widget _content() {
    switch (selected) {
      case 1: return _transactionsPage();
      case 2: return _goalsPage();
      case 3: return _reportsPage();
      case 4: return _profilePage();
      default: return _dashboardPage();
    }
  }

  Widget _heading(String kicker, String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(kicker, style: const TextStyle(color: muted, fontSize: 9, letterSpacing: 1.2, fontWeight: FontWeight.w800)),
      const SizedBox(height: 7),
      Text(title, style: const TextStyle(color: ink, fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: -.7)),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(color: muted, fontSize: 11)),
    ],
  );

  Widget _dashboardPage() => ListView(
    key: const ValueKey('dashboard'),
    padding: const EdgeInsets.fromLTRB(18, 8, 18, 100),
    children: [
      _balanceCard(),
      const SizedBox(height: 11),
      _quickAccessTabs(),
      const SizedBox(height: 14),
      _flowCard(),
      const SizedBox(height: 14),
      _recentCard(),
    ],
  );

  Widget _quickAccessTabs() => DefaultTabController(
    length: 3,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 9, 10, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TabBar(
              isScrollable: false,
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
              indicator: BoxDecoration(
                color: lavender,
                borderRadius: BorderRadius.circular(13),
              ),
              labelColor: purple,
              unselectedLabelColor: muted,
              labelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
              unselectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
              tabs: const [
                Tab(icon: Icon(Icons.receipt_long_rounded, size: 17), text: 'Transações'),
                Tab(icon: Icon(Icons.track_changes_rounded, size: 17), text: 'Metas'),
                Tab(icon: Icon(Icons.bar_chart_rounded, size: 17), text: 'Relatórios'),
              ],
            ),
            const SizedBox(height: 7),
            SizedBox(
              height: 68,
              child: TabBarView(
                children: [
                  _quickTabContent(
                    Icons.receipt_long_rounded,
                    'Suas movimentações',
                    'Consulte entradas e despesas.',
                    'Abrir transações',
                    () => setState(() => selected = 1),
                  ),
                  _quickTabContent(
                    Icons.track_changes_rounded,
                    'Metas financeiras',
                    'Acompanhe seu progresso.',
                    'Ver minhas metas',
                    () => setState(() => selected = 2),
                  ),
                  _quickTabContent(
                    Icons.bar_chart_rounded,
                    'Relatórios',
                    'Veja sua evolução financeira.',
                    'Abrir relatórios',
                    () => setState(() => selected = 3),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _quickTabContent(
    IconData icon,
    String title,
    String detail,
    String action,
    VoidCallback onTap,
  ) => Row(
    children: [
      Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: lavender,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: purple, size: 20),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.w800)),
            const SizedBox(height: 3),
            Text(detail, style: const TextStyle(color: muted, fontSize: 9)),
          ],
        ),
      ),
      const SizedBox(width: 5),
      TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: purple,
          textStyle: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800),
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
          visualDensity: VisualDensity.compact,
        ),
        child: Text(action),
      ),
    ],
  );

  Widget _balanceCard() => Card(
    child: Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(colors: [Colors.white, Color(0xFFF5F0FF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 33, height: 33, decoration: BoxDecoration(color: lavender, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.account_balance_wallet_outlined, color: purple, size: 18)),
          const SizedBox(width: 9),
          const Expanded(child: Text('Saldo total', style: TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.w700))),
          IconButton(onPressed: () {}, visualDensity: VisualDensity.compact, icon: const Icon(Icons.visibility_outlined, size: 17, color: muted)),
        ]),
        const SizedBox(height: 5),
        const Text('R\$ 4.850,75', style: TextStyle(color: ink, fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: -.8)),
        const SizedBox(height: 5),
        const Row(children: [
          Icon(Icons.percent_rounded, color: Color(0xFF259B74), size: 14),
          SizedBox(width: 3),
          Text('+ 12,4%', style: TextStyle(color: Color(0xFF259B74), fontSize: 9, fontWeight: FontWeight.w800)),
          SizedBox(width: 4),
          Text('em relação ao mês passado', style: TextStyle(color: muted, fontSize: 8)),
        ]),
      ]),
    ),
  );

  Widget _flowCard() {
    const months = ['Jan','Fev','Mar','Abr','Mai','Jun'];
    return Card(child: Padding(
      padding: const EdgeInsets.all(15),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Expanded(child: Text('Evolução financeira', style: TextStyle(color: ink, fontSize: 13, fontWeight: FontWeight.w800))),
          TextButton(onPressed: () => setState(() => selected = 3), child: const Text('Ver relatório', style: TextStyle(fontSize: 9))),
        ]),
        const SizedBox(height: 4),
        const Text('Acompanhe seu crescimento mês a mês.', style: TextStyle(color: muted, fontSize: 9)),
        const SizedBox(height: 13),
        SizedBox(height: 112, width: double.infinity, child: CustomPaint(painter: _MiniLineChartPainter())),
        const SizedBox(height: 4),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: months.map((month) => Text(month, style: const TextStyle(color: muted, fontSize: 8))).toList()),
      ]),
    ));
  }

  Widget _recentCard() => Card(child: Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 5),
    child: Column(children: [
      Row(children: [
        const Expanded(child: Text('Transações recentes', style: TextStyle(color: ink, fontSize: 14, fontWeight: FontWeight.w800))),
        TextButton(onPressed: () => setState(() => selected = 1), child: const Text('Ver todas')),
      ]),
      ...transactions.take(3).map(_transactionTile),
    ]),
  ));

  Widget _transactionTile(FinanceTransaction item) {
    final color = item.income ? const Color(0xFF259B74) : const Color(0xFF7850D4);
    return Padding(padding: const EdgeInsets.symmetric(vertical: 11), child: Row(children: [
      Container(width: 38, height: 38, decoration: BoxDecoration(color: color.withValues(alpha: .1), borderRadius: BorderRadius.circular(12)), child: Icon(item.icon, color: color, size: 18)),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(item.title, style: const TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(item.category, style: const TextStyle(color: muted, fontSize: 9)),
      ])),
      Text((item.income ? '+ ' : '- ') + _money(item.amount), style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800)),
    ]));
  }

  Widget _transactionsPage() {
    final visibleTransactions = transactions.where((item) => transactionFilter == 0 || (transactionFilter == 1 ? item.income : !item.income)).toList();
    return ListView(
    key: const ValueKey('transactions'),
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 100),
    children: [
      _heading('MOVIMENTAÇÕES', 'Transações', 'Tudo o que entra e sai, em um só lugar.'),
      const SizedBox(height: 17),
      Row(children: [
        Expanded(child: _miniSummary('Receitas', 'R\$ 5.200,00', true)),
        const SizedBox(width: 10),
        Expanded(child: _miniSummary('Despesas', 'R\$ 404,80', false)),
      ]),
      const SizedBox(height: 17),
      Card(child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 5),
        child: Column(children: [
          const Row(children: [Expanded(child: Text('Todas as movimentações', style: TextStyle(color: ink, fontSize: 13, fontWeight: FontWeight.w800))), Icon(Icons.tune_rounded, color: muted, size: 19)]),
          const SizedBox(height: 8),
          Row(children: [
            _transactionFilterChip('Todas', 0),
            const SizedBox(width: 6),
            _transactionFilterChip('Receitas', 1),
            const SizedBox(width: 6),
            _transactionFilterChip('Despesas', 2),
          ]),
          const SizedBox(height: 7),
          ...visibleTransactions.map(_transactionTile),
        ]),
      )),
      const SizedBox(height: 12),
      const Text('Dados demonstrativos nesta versão.', style: TextStyle(color: muted, fontSize: 10)),
    ],
  );
  }

  Widget _transactionFilterChip(String label, int index) => ChoiceChip(
    label: Text(label),
    selected: transactionFilter == index,
    onSelected: (_) => setState(() => transactionFilter = index),
    labelStyle: TextStyle(color: transactionFilter == index ? Colors.white : muted, fontSize: 9, fontWeight: FontWeight.w700),
    selectedColor: purple,
    backgroundColor: const Color(0xFFF6F2FC),
    side: BorderSide.none,
    visualDensity: VisualDensity.compact,
  );

  Widget _miniSummary(String title, String amount, bool good) => Card(child: Padding(
    padding: const EdgeInsets.all(14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(color: muted, fontSize: 10)),
      const SizedBox(height: 8),
      Text(amount, style: TextStyle(color: good ? const Color(0xFF259B74) : ink, fontSize: 15, fontWeight: FontWeight.w800)),
    ]),
  ));

  Widget _goalsPage() => ListView(
    key: const ValueKey('goals'),
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 100),
    children: [
      _heading('SEUS OBJETIVOS', 'Metas financeiras', 'Pequenos passos constroem grandes conquistas.'),
      const SizedBox(height: 17),
      Card(child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          SizedBox(width: 70, height: 70, child: Stack(alignment: Alignment.center, children: [
            const CircularProgressIndicator(value: .70, strokeWidth: 7, backgroundColor: Color(0xFFECE5F8), color: purple),
            const Text('70%', style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 16)),
          ])),
          const SizedBox(width: 13),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Viagem de férias', style: TextStyle(color: ink, fontSize: 12, fontWeight: FontWeight.w800)),
            SizedBox(height: 5),
            Text('R\$ 3.500 de R\$ 5.000', style: TextStyle(color: muted, fontSize: 9)),
            SizedBox(height: 6),
            Text('Você está quase lá!', style: TextStyle(color: Color(0xFF259B74), fontSize: 9, fontWeight: FontWeight.w700)),
          ])),
        ]),
      )),
      const SizedBox(height: 14),
      const Text('Minhas metas', style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 13)),
      const SizedBox(height: 8),
      _goal('Novo notebook', 'R\$ 1.200 de R\$ 3.000', .40, Icons.laptop_mac_rounded),
      const SizedBox(height: 12),
      _goal('Reserva de emergência', 'R\$ 2.400 de R\$ 10.000', .24, Icons.shield_outlined),
      const SizedBox(height: 14),
      OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.add_rounded), label: const Text('Criar nova meta')),
    ],
  );

  Widget _goal(String title, String detail, double progress, IconData icon) => Card(child: Padding(
    padding: const EdgeInsets.all(17),
    child: Column(children: [
      Row(children: [
        Container(width: 42, height: 42, decoration: BoxDecoration(color: lavender, borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: purple)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: ink, fontWeight: FontWeight.w800, fontSize: 12)),
          const SizedBox(height: 4),
          Text(detail, style: const TextStyle(color: muted, fontSize: 10)),
        ])),
        Text((progress * 100).round().toString() + '%', style: const TextStyle(color: purple, fontWeight: FontWeight.w900)),
      ]),
      const SizedBox(height: 16),
      ClipRRect(borderRadius: BorderRadius.circular(9), child: LinearProgressIndicator(value: progress, minHeight: 7, backgroundColor: const Color(0xFFF0ECF6), color: purple)),
    ]),
  ));

  Widget _reportsPage() => ListView(
    key: const ValueKey('reports'),
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 100),
    children: [
      _heading('SUA EVOLUÇÃO', 'Relatórios', 'Visualize seus hábitos financeiros.'),
      const SizedBox(height: 18),
      _flowCard(),
      const SizedBox(height: 13),
      Row(children: [
        Expanded(child: _miniSummary('Saldo acumulado', 'R\$ 4.850,75', true)),
        const SizedBox(width: 10),
        Expanded(child: _miniSummary('Meta concluída', '70%', true)),
      ]),
      const SizedBox(height: 13),
      const Text('Indicadores demonstrativos nesta versão.', style: TextStyle(color: muted, fontSize: 10)),
    ],
  );

  Widget _profilePage() => ListView(
    key: const ValueKey('profile'),
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 100),
    children: [
      _heading('SUA CONTA', 'Perfil', 'Suas informações e preferências.'),
      const SizedBox(height: 18),
      Card(child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(children: [
          const CircleAvatar(radius: 38, backgroundColor: Color(0xFFE9DEFF), child: Text('EY', style: TextStyle(color: purple, fontSize: 21, fontWeight: FontWeight.w900))),
          const SizedBox(height: 12),
          const Text('Eric Yuji Ikeda', style: TextStyle(color: ink, fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          const Text('Plano gratuito · Conta demonstrativa', style: TextStyle(color: muted, fontSize: 10)),
          const SizedBox(height: 18),
          const Divider(color: Color(0xFFF0ECF6)),
          _profileOption(Icons.person_outline_rounded, 'Editar perfil'),
          _profileOption(Icons.lock_outline_rounded, 'Segurança'),
          _profileOption(Icons.notifications_none_rounded, 'Notificações'),
          _profileOption(Icons.workspace_premium_outlined, 'Planos e assinatura', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MobilePlansPage()))),
          _profileOption(Icons.help_outline_rounded, 'Ajuda e suporte'),
        ]),
      )),
      const SizedBox(height: 14),
      const Center(child: Text('CR3S1A · Planeje. Controle. Conquiste.', style: TextStyle(color: muted, fontSize: 9))),
    ],
  );

  Widget _profileOption(IconData icon, String title, {VoidCallback? onTap}) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: purple, size: 20),
    title: Text(title, style: const TextStyle(color: ink, fontSize: 11, fontWeight: FontWeight.w600)),
    trailing: null,
    onTap: onTap ?? () {},
  );
}

const String _plansApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:3001/api',
);

class _MobilePlan {
  const _MobilePlan({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.monthlyPrice,
    required this.annualPrice,
    required this.currency,
    required this.features,
  });

  final String id;
  final String code;
  final String name;
  final String description;
  final double monthlyPrice;
  final double annualPrice;
  final String currency;
  final List<String> features;

  factory _MobilePlan.fromJson(Map<String, dynamic> json) => _MobilePlan(
    id: json['id'] as String,
    code: json['code'] as String,
    name: json['name'] as String,
    description: json['description'] as String,
    monthlyPrice: (json['monthlyPrice'] as num).toDouble(),
    annualPrice: (json['annualPrice'] as num).toDouble(),
    currency: (json['currency'] as String? ?? 'BRL').trim(),
    features: (json['features'] as List<dynamic>? ?? const [])
        .whereType<String>()
        .toList(),
  );
}

class MobilePlansPage extends StatefulWidget {
  const MobilePlansPage({super.key});

  @override
  State<MobilePlansPage> createState() => _MobilePlansPageState();
}

class _MobilePlansPageState extends State<MobilePlansPage> {
  List<_MobilePlan> plans = [];
  bool isLoading = true;
  bool isAnnual = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final client = HttpClient();
    try {
      final baseUrl = _plansApiBaseUrl.replaceFirst(RegExp(r'/+$'), '');
      final request = await client.getUrl(Uri.parse('$baseUrl/plans'));
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final response = await request.close();
      final responseText = await utf8.decoder.bind(response).join();

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException(
          'A API respondeu com o código ${response.statusCode}.',
        );
      }

      final decoded = jsonDecode(responseText) as Map<String, dynamic>;
      final rows = decoded['plans'] as List<dynamic>? ?? const [];
      final loadedPlans = rows
          .whereType<Map<String, dynamic>>()
          .map(_MobilePlan.fromJson)
          .toList();

      if (!mounted) return;
      setState(() {
        plans = loadedPlans;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        errorMessage = error.toString();
        isLoading = false;
      });
    } finally {
      client.close(force: true);
    }
  }

  String _price(double value, String currency) {
    if (value == 0) return 'Grátis';
    return '$currency ${value.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  void _showBillingMessage(String planName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'O plano $planName está no catálogo. A contratação será liberada após a integração de login e pagamento.',
        ),
      ),
    );
  }

  Widget _planCard(_MobilePlan plan) {
    final isPremium = plan.code == 'PREMIUM';
    final isPro = plan.code == 'PRO';
    final color = isPremium
        ? const Color(0xFFD89A3C)
        : isPro
            ? purple
            : const Color(0xFF259B74);
    final icon = isPremium
        ? Icons.workspace_premium_rounded
        : isPro
            ? Icons.bolt_rounded
            : Icons.wallet_outlined;
    final selectedPrice = isAnnual ? plan.annualPrice : plan.monthlyPrice;
    final period = plan.monthlyPrice == 0
        ? 'para sempre'
        : isAnnual
            ? '/ano'
            : '/mês';

    return Card(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: isPro
              ? const LinearGradient(
                  colors: [Color(0xFFF8F3FF), Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          border: isPro
              ? Border.all(color: const Color(0xFFBBA1F6))
              : null,
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 41,
                  height: 41,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: .11),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.name,
                        style: const TextStyle(
                          color: ink,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        plan.description,
                        style: const TextStyle(color: muted, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                if (isPro)
                  const Text(
                    'POPULAR',
                    style: TextStyle(
                      color: purple,
                      fontSize: 8,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .8,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _price(selectedPrice, plan.currency),
                  style: const TextStyle(
                    color: ink,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(width: 5),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    period,
                    style: const TextStyle(color: muted, fontSize: 10),
                  ),
                ),
              ],
            ),
            if (isAnnual && plan.monthlyPrice > 0)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  '${_price(selectedPrice / 12, plan.currency)} por mês no plano anual',
                  style: const TextStyle(
                    color: Color(0xFF269B74),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: plan.code == 'FREE'
                  ? OutlinedButton(
                      onPressed: null,
                      child: const Text('Plano gratuito'),
                    )
                  : FilledButton(
                      onPressed: () => _showBillingMessage(plan.name),
                      child: Text('Escolher ${plan.name}'),
                    ),
            ),
            const SizedBox(height: 13),
            const Divider(color: Color(0xFFF0ECF6)),
            const SizedBox(height: 8),
            const Text(
              'O QUE ESTÁ INCLUÍDO',
              style: TextStyle(
                color: muted,
                fontSize: 8,
                letterSpacing: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            ...plan.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      color: Color(0xFF269B74),
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(
                          color: Color(0xFF6F6682),
                          fontSize: 10,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Planos', style: TextStyle(fontWeight: FontWeight.w800)),
      backgroundColor: const Color(0xFFF7F4FF),
    ),
    body: isLoading
        ? const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 13),
                Text('Carregando planos do Neon...', style: TextStyle(color: muted, fontSize: 11)),
              ],
            ),
          )
        : errorMessage != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.cloud_off_rounded, color: muted, size: 38),
                      const SizedBox(height: 12),
                      const Text(
                        'Não foi possível carregar os planos',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: ink, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: muted, fontSize: 10),
                      ),
                      const SizedBox(height: 14),
                      FilledButton.icon(
                        onPressed: _loadPlans,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Tentar novamente'),
                      ),
                    ],
                  ),
                ),
              )
            : plans.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhum plano ativo foi encontrado.',
                      style: TextStyle(color: muted),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
                    children: [
                      const Text(
                        'Escolha como quer evoluir.',
                        style: TextStyle(
                          color: ink,
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -.7,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Planos atualizados diretamente do catálogo do CR3S1A.',
                        style: TextStyle(color: muted, fontSize: 10, height: 1.5),
                      ),
                      const SizedBox(height: 16),
                      SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: false, label: Text('Mensal')),
                          ButtonSegment(value: true, label: Text('Anual · 20% OFF')),
                        ],
                        selected: {isAnnual},
                        onSelectionChanged: (selection) {
                          setState(() => isAnnual = selection.first);
                        },
                      ),
                      const SizedBox(height: 17),
                      ...plans.map(
                        (plan) => Padding(
                          padding: const EdgeInsets.only(bottom: 13),
                          child: _planCard(plan),
                        ),
                      ),
                      const Text(
                        'Os preços e benefícios são consultados no Neon. A cobrança ainda depende da integração de autenticação e gateway.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: muted, fontSize: 9, height: 1.5),
                      ),
                    ],
                  ),
  );
}

class _MiniLineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const values = [0.30, 0.42, 0.51, 0.47, 0.62, 0.61, 0.69, 0.82, 0.78, 0.94];
    final left = 4.0;
    final right = size.width - 5;
    final top = 8.0;
    final bottom = size.height - 8;
    final width = right - left;
    final height = bottom - top;

    final gridPaint = Paint()
      ..color = const Color(0xFFEFEAF6)
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final y = top + (height / 3) * i;
      canvas.drawLine(Offset(left, y), Offset(right, y), gridPaint);
    }

    final points = <Offset>[];
    for (var i = 0; i < values.length; i++) {
      points.add(Offset(left + width * i / (values.length - 1), bottom - height * values[i]));
    }

    final line = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];
      final middle = (previous.dx + current.dx) / 2;
      line.cubicTo(middle, previous.dy, middle, current.dy, current.dx, current.dy);
    }

    final fill = Path.from(line)
      ..lineTo(points.last.dx, bottom)
      ..lineTo(points.first.dx, bottom)
      ..close();
    final fillPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0x557E43E8), Color(0x007E43E8)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, top, size.width, height));
    canvas.drawPath(fill, fillPaint);

    final linePaint = Paint()
      ..color = purple
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(line, linePaint);

    final dotPaint = Paint()..color = purple;
    for (final point in points) {
      canvas.drawCircle(point, 2.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

String _money(double value) => 'R\$ ' + value.toStringAsFixed(2).replaceAll('.', ',');
