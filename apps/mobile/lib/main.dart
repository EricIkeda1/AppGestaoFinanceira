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
        labelTextStyle: WidgetStateProperty.all(const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
      ),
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
          icon: const Icon(Icons.arrow_back_rounded),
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
  final List<FinanceTransaction> transactions = [
    const FinanceTransaction('Salário', 'Renda mensal · Hoje, 09:30', 5200, true, Icons.south_west_rounded),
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
                  ButtonSegment(value: false, label: Text('Despesa'), icon: Icon(Icons.north_east_rounded)),
                  ButtonSegment(value: true, label: Text('Receita'), icon: Icon(Icons.south_west_rounded)),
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
                    income ? Icons.south_west_rounded : Icons.receipt_long_rounded,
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
      Expanded(child: AnimatedSwitcher(duration: const Duration(milliseconds: 220), child: _content())),
    ])),
    floatingActionButton: selected < 2 ? FloatingActionButton.extended(
      onPressed: addTransaction,
      backgroundColor: purple,
      foregroundColor: Colors.white,
      icon: const Icon(Icons.add_rounded),
      label: const Text('Adicionar', style: TextStyle(fontWeight: FontWeight.w700)),
    ) : null,
    bottomNavigationBar: NavigationBar(
      selectedIndex: selected,
      onDestinationSelected: (index) => setState(() => selected = index),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Início'),
        NavigationDestination(icon: Icon(Icons.swap_horiz_rounded), label: 'Transações'),
        NavigationDestination(icon: Icon(Icons.track_changes_outlined), selectedIcon: Icon(Icons.track_changes_rounded), label: 'Metas'),
        NavigationDestination(icon: Icon(Icons.insert_chart_outlined_rounded), selectedIcon: Icon(Icons.insert_chart_rounded), label: 'Relatórios'),
        NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Perfil'),
      ],
    ),
  );

  Widget _topBar() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
    child: Row(children: [
      Container(
        width: 38, height: 38,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFFA783FF), Color(0xFF6738DF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(13),
        ),
        child: const Icon(Icons.auto_graph_rounded, color: Colors.white, size: 22),
      ),
      const SizedBox(width: 10),
      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('CR3S1A', style: TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 17, letterSpacing: -.5)),
        Text('GESTÃO FINANCEIRA', style: TextStyle(color: muted, fontWeight: FontWeight.w700, letterSpacing: 1, fontSize: 7)),
      ]),
      const Spacer(),
      IconButton(
        onPressed: () {},
        style: IconButton.styleFrom(backgroundColor: Colors.white, foregroundColor: muted, side: const BorderSide(color: Color(0xFFECE6F7))),
        icon: const Icon(Icons.notifications_none_rounded, size: 20),
      ),
      const SizedBox(width: 6),
      const CircleAvatar(radius: 18, backgroundColor: Color(0xFFE9DEFF), child: Text('EY', style: TextStyle(color: purple, fontWeight: FontWeight.w800, fontSize: 11))),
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
      _heading('SEU RESUMO FINANCEIRO', 'Olá, Eric ✦', 'Sua vida financeira em um só lugar.'),
      const SizedBox(height: 19),
      _balanceCard(),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _metric('Meta do mês', '70%', Icons.track_changes_rounded, purple)),
        const SizedBox(width: 11),
        Expanded(child: _metric('Despesas hoje', 'R\$ 129,90', Icons.north_east_rounded, const Color(0xFFE49A67))),
      ]),
      const SizedBox(height: 15),
      _flowCard(),
      const SizedBox(height: 15),
      _recentCard(),
    ],
  );

  Widget _balanceCard() => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      gradient: const LinearGradient(colors: [Color(0xFF9166F1), Color(0xFF6034C8), Color(0xFF3B1C82)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      boxShadow: [BoxShadow(color: purple.withValues(alpha: .22), blurRadius: 22, offset: const Offset(0, 10))],
    ),
    child: Stack(children: [
      Positioned(right: -35, bottom: -50, child: Icon(Icons.auto_graph_rounded, size: 170, color: Colors.white.withValues(alpha: .08))),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Text('Saldo total', style: TextStyle(color: Color(0xFFE8DFFF), fontSize: 12, fontWeight: FontWeight.w600)),
          const Spacer(),
          Icon(Icons.visibility_outlined, color: Colors.white.withValues(alpha: .8), size: 18),
        ]),
        const SizedBox(height: 13),
        const Text('R\$ 4.850,75', style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.w900, letterSpacing: -1)),
        const SizedBox(height: 9),
        Row(children: [
          const Icon(Icons.trending_up_rounded, color: Color(0xFFB5F2D5), size: 16),
          const SizedBox(width: 4),
          const Text('12,8%', style: TextStyle(color: Color(0xFFB5F2D5), fontSize: 10, fontWeight: FontWeight.w800)),
          const SizedBox(width: 5),
          Text('em relação ao mês passado', style: TextStyle(color: Colors.white.withValues(alpha: .72), fontSize: 9)),
        ]),
        const SizedBox(height: 20),
        const Row(children: [
          _BalanceDetail('RECEITAS', 'R\$ 5.200,00'),
          SizedBox(width: 24),
          _BalanceDetail('DESPESAS', 'R\$ 349,80'),
        ]),
      ]),
    ]),
  );

  Widget _metric(String title, String value, IconData icon, Color color) => Card(child: Padding(
    padding: const EdgeInsets.all(14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Expanded(child: Text(title, style: const TextStyle(color: muted, fontSize: 10))), Icon(icon, color: color, size: 17)]),
      const SizedBox(height: 11),
      Text(value, style: const TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 19)),
      const SizedBox(height: 10),
      ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: .7, minHeight: 5, backgroundColor: const Color(0xFFF0ECF6), color: color)),
    ]),
  ));

  Widget _flowCard() {
    const heights = [35.0,48.0,42.0,58.0,50.0,70.0,62.0,82.0,76.0,90.0,80.0,96.0];
    const months = ['J','F','M','A','M','J','J','A','S','O','N','D'];
    return Card(child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Fluxo financeiro', style: TextStyle(color: ink, fontSize: 14, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        const Text('Sua evolução ao longo do ano', style: TextStyle(color: muted, fontSize: 10)),
        const SizedBox(height: 19),
        SizedBox(height: 115, child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: List.generate(heights.length, (index) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
              Expanded(child: Align(alignment: Alignment.bottomCenter, child: Container(
                height: heights[index],
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  gradient: const LinearGradient(colors: [Color(0xFFB18EFF), Color(0xFF7446D8)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                ),
              ))),
              const SizedBox(height: 7),
              Text(months[index], style: const TextStyle(color: muted, fontSize: 8)),
            ]),
          ),
        )))),
        const SizedBox(height: 13),
        const Row(children: [_LegendDot(color: purple, label: 'Receitas'), SizedBox(width: 16), _LegendDot(color: Color(0xFFE6A06C), label: 'Despesas')]),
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

  Widget _transactionsPage() => ListView(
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
          ...transactions.map(_transactionTile),
        ]),
      )),
      const SizedBox(height: 12),
      const Text('Dados demonstrativos nesta versão.', style: TextStyle(color: muted, fontSize: 10)),
    ],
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
      const SizedBox(height: 18),
      _goal('Viagem dos sonhos', 'R\$ 3.500 de R\$ 5.000', .70, Icons.flight_takeoff_rounded),
      const SizedBox(height: 12),
      _goal('Comprar um carro', 'R\$ 8.000 de R\$ 20.000', .40, Icons.directions_car_filled_outlined),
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
    trailing: const Icon(Icons.chevron_right_rounded, color: muted, size: 19),
    onTap: onTap ?? () {},
  );
}

class MobilePlansPage extends StatelessWidget {
  const MobilePlansPage({super.key});

  Widget _planCard(BuildContext context, String name, String price, String period, String description, List<String> features, {bool highlighted = false, bool current = false}) {
    final color = name == 'Premium' ? const Color(0xFFD89A3C) : purple;
    return Card(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: highlighted ? const LinearGradient(colors: [Color(0xFFF8F3FF), Colors.white], begin: Alignment.topLeft, end: Alignment.bottomRight) : null,
          border: highlighted ? Border.all(color: const Color(0xFFBBA1F6)) : null,
        ),
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(width: 39, height: 39, decoration: BoxDecoration(color: color.withValues(alpha: .11), borderRadius: BorderRadius.circular(12)), child: Icon(name == 'Free' ? Icons.wallet_outlined : name == 'Pro' ? Icons.bolt_rounded : Icons.workspace_premium_rounded, color: color)),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: const TextStyle(color: ink, fontSize: 15, fontWeight: FontWeight.w900)),
              Text(description, style: const TextStyle(color: muted, fontSize: 9)),
            ])),
            if (highlighted) const Text('POPULAR', style: TextStyle(color: purple, fontSize: 8, fontWeight: FontWeight.w900, letterSpacing: .8)),
          ]),
          const SizedBox(height: 17),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(price, style: const TextStyle(color: ink, fontSize: 23, fontWeight: FontWeight.w900)),
            const SizedBox(width: 5),
            Padding(padding: const EdgeInsets.only(bottom: 3), child: Text(period, style: const TextStyle(color: muted, fontSize: 9))),
          ]),
          const SizedBox(height: 14),
          SizedBox(width: double.infinity, child: current
            ? OutlinedButton(onPressed: null, child: const Text('Plano atual'))
            : FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('A assinatura $name será ativada quando o billing for integrado.'))), child: Text('Assinar $name'))),
          const SizedBox(height: 13),
          const Divider(color: Color(0xFFF0ECF6)),
          const SizedBox(height: 7),
          const Text('O QUE ESTÁ INCLUÍDO', style: TextStyle(color: muted, fontSize: 8, letterSpacing: 1, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Row(children: [const Icon(Icons.check_circle_rounded, color: Color(0xFF269B74), size: 15), const SizedBox(width: 8), Expanded(child: Text(feature, style: const TextStyle(color: Color(0xFF6F6682), fontSize: 10))) ]),
          )),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Planos', style: TextStyle(fontWeight: FontWeight.w800)), backgroundColor: const Color(0xFFF7F4FF)),
    body: ListView(padding: const EdgeInsets.fromLTRB(18, 8, 18, 28), children: [
      const Text('Escolha como quer evoluir.', style: TextStyle(color: ink, fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: -.7)),
      const SizedBox(height: 6),
      const Text('Planos pensados para cada momento da sua organização financeira.', style: TextStyle(color: muted, fontSize: 10, height: 1.5)),
      const SizedBox(height: 18),
      _planCard(context, 'Free', 'Grátis', 'para sempre', 'Para começar a se organizar.', ['Controle de receitas e despesas', 'Até 3 metas financeiras', 'Resumo mensal', 'Acesso em um dispositivo'], current: true),
      const SizedBox(height: 12),
      _planCard(context, 'Pro', 'R\\$ 19,90', '/mês', 'Mais clareza para evoluir.', ['Tudo do plano Free', 'Metas ilimitadas', 'Relatórios avançados', 'Sincronização entre dispositivos', 'Exportação de dados'], highlighted: true),
      const SizedBox(height: 12),
      _planCard(context, 'Premium', 'R\\$ 29,90', '/mês', 'Sua vida financeira em outro nível.', ['Tudo do plano Pro', 'Insights inteligentes', 'Planejamento avançado', 'Suporte prioritário', 'Novos recursos primeiro']),
      const SizedBox(height: 12),
      const Text('Valores demonstrativos. A cobrança ainda não está integrada.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 9)),
    ]),
  );
}

class _BalanceDetail extends StatelessWidget {
  const _BalanceDetail(this.title, this.value);
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(color: Color(0xFFCFC0F5), fontSize: 8, fontWeight: FontWeight.w700, letterSpacing: 1)),
    const SizedBox(height: 4),
    Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11)),
  ]);
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) => Row(children: [
    Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    const SizedBox(width: 5),
    Text(label, style: const TextStyle(color: muted, fontSize: 9)),
  ]);
}

String _money(double value) => 'R\$ ' + value.toStringAsFixed(2).replaceAll('.', ',');
