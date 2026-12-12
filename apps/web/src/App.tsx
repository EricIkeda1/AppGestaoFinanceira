import { useMemo, useState, type FormEvent } from 'react';
import {
  Activity, ArrowDownLeft, ArrowUpRight, Bell, CalendarDays, ChevronDown,
  CircleHelp, CreditCard, FileChartColumnIncreasing, LayoutDashboard, LogOut,
  Menu, Plus, Search, Settings, ShieldCheck, Sparkles, Target, Wallet, X,
} from 'lucide-react';
import {
  Area, AreaChart, CartesianGrid, ResponsiveContainer, Tooltip, XAxis, YAxis,
} from 'recharts';

type Page = 'Visão geral' | 'Transações' | 'Metas' | 'Relatórios' | 'Planejamento' | 'Configurações';
type Transaction = { title: string; category: string; date: string; amount: string; type: 'income' | 'expense'; icon: typeof ArrowDownLeft };

const monthlyFlow = [
  { month: 'Jan', income: 3200, expenses: 2100 }, { month: 'Fev', income: 3900, expenses: 2500 },
  { month: 'Mar', income: 3600, expenses: 2300 }, { month: 'Abr', income: 4500, expenses: 2800 },
  { month: 'Mai', income: 4200, expenses: 2600 }, { month: 'Jun', income: 5100, expenses: 3100 },
  { month: 'Jul', income: 4800, expenses: 2900 }, { month: 'Ago', income: 5700, expenses: 3400 },
  { month: 'Set', income: 5300, expenses: 3200 }, { month: 'Out', income: 6100, expenses: 3600 },
  { month: 'Nov', income: 5800, expenses: 3300 }, { month: 'Dez', income: 6050, expenses: 3500 },
];

const initialTransactions: Transaction[] = [
  { title: 'Salário', category: 'Renda mensal', date: 'Hoje, 09:30', amount: '+ R$ 5.200,00', type: 'income', icon: ArrowDownLeft },
  { title: 'Supermercado', category: 'Alimentação', date: 'Hoje, 08:15', amount: '- R$ 284,90', type: 'expense', icon: CreditCard },
  { title: 'Internet', category: 'Moradia', date: 'Ontem, 18:42', amount: '- R$ 119,90', type: 'expense', icon: Wallet },
  { title: 'Freelance', category: 'Renda extra', date: '10 Dez, 14:20', amount: '+ R$ 850,00', type: 'income', icon: ArrowDownLeft },
];

const navItems: { label: Page; icon: typeof LayoutDashboard }[] = [
  { label: 'Visão geral', icon: LayoutDashboard },
  { label: 'Transações', icon: Wallet },
  { label: 'Metas', icon: Target },
  { label: 'Relatórios', icon: FileChartColumnIncreasing },
  { label: 'Planejamento', icon: CalendarDays },
];

function Brand() {
  return <a className="brand" href="#" aria-label="CR3S1A início">
    <span className="brand-symbol"><Activity size={23} strokeWidth={2.7} /></span>
    <span className="brand-name">CR3S1A<small>GESTÃO FINANCEIRA INTELIGENTE</small></span>
  </a>;
}

function App() {
  const [activePage, setActivePage] = useState<Page>('Visão geral');
  const [transactions, setTransactions] = useState(initialTransactions);
  const [modalOpen, setModalOpen] = useState(false);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [description, setDescription] = useState('');
  const [amount, setAmount] = useState('');
  const [kind, setKind] = useState<'income' | 'expense'>('expense');
  const [query, setQuery] = useState('');

  const filteredTransactions = useMemo(
    () => transactions.filter((item) => `${item.title} ${item.category}`.toLowerCase().includes(query.toLowerCase())),
    [transactions, query],
  );

  function addTransaction(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (!description.trim() || !amount.trim()) return;
    const numericAmount = Number(amount.replace(',', '.'));
    if (!Number.isFinite(numericAmount) || numericAmount <= 0) return;
    const formatted = numericAmount.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' });
    const record: Transaction = {
      title: description.trim(),
      category: kind === 'income' ? 'Receita adicionada' : 'Despesa adicionada',
      date: 'Agora',
      amount: `${kind === 'income' ? '+' : '-'} ${formatted}`,
      type: kind,
      icon: kind === 'income' ? ArrowDownLeft : CreditCard,
    };
    setTransactions((current) => [record, ...current]);
    setDescription('');
    setAmount('');
    setModalOpen(false);
    setActivePage('Transações');
  }

  const pageIntro: Record<Page, string> = {
    'Visão geral': 'Sua vida financeira em um só lugar. Planeje, acompanhe e evolua.',
    'Transações': 'Acompanhe suas entradas e saídas com clareza.',
    'Metas': 'Transforme seus planos em objetivos alcançáveis.',
    'Relatórios': 'Entenda seus hábitos e acompanhe sua evolução.',
    'Planejamento': 'Organize o mês de acordo com suas prioridades.',
    'Configurações': 'Gerencie suas preferências e sua experiência.',
  };

  return (
    <main className="app-shell">
      <aside className={`sidebar ${mobileMenuOpen ? 'sidebar-open' : ''}`}>
        <Brand />
        <div className="workspace-label">MENU PRINCIPAL</div>
        <nav className="side-nav" aria-label="Navegação principal">
          {navItems.map(({ label, icon: Icon }) => <button key={label} className={`nav-item ${activePage === label ? 'active' : ''}`} onClick={() => { setActivePage(label); setMobileMenuOpen(false); }}>
            <Icon size={18} strokeWidth={1.9} /><span>{label}</span>{label === 'Transações' && <span className="nav-count">{transactions.length}</span>}
          </button>)}
        </nav>
        <div className="workspace-label secondary-label">PREFERÊNCIAS</div>
        <nav className="side-nav">
          <button className={`nav-item ${activePage === 'Configurações' ? 'active' : ''}`} onClick={() => { setActivePage('Configurações'); setMobileMenuOpen(false); }}><Settings size={18}/><span>Configurações</span></button>
          <button className="nav-item"><CircleHelp size={18}/><span>Central de ajuda</span></button>
        </nav>
        <div className="sidebar-bottom">
          <div className="upgrade-card">
            <div className="upgrade-spark"><Sparkles size={17}/><span>CR3S1A PRO</span></div>
            <strong>Seu próximo nível começa aqui.</strong>
            <p>Mais clareza, relatórios e ferramentas para sua evolução financeira.</p>
            <button onClick={() => setActivePage('Configurações')}>Conhecer planos <ArrowUpRight size={14}/></button>
          </div>
          <button className="nav-item logout"><LogOut size={18}/><span>Sair da conta</span></button>
        </div>
      </aside>

      {mobileMenuOpen && <button className="mobile-scrim" aria-label="Fechar menu" onClick={() => setMobileMenuOpen(false)} />}
      <section className="main-area">
        <header className="topbar">
          <div className="topbar-left"><button className="mobile-menu-button" aria-label="Abrir menu" onClick={() => setMobileMenuOpen(true)}><Menu size={20}/></button><div className="breadcrumb">Workspace <span>/</span> {activePage}</div></div>
          <div className="top-actions">
            <span className="secure-label"><ShieldCheck size={14}/> Dados protegidos</span>
            <button className="icon-button" aria-label="Notificações"><Bell size={18}/><i/></button>
            <button className="profile" aria-label="Abrir perfil"><span className="avatar">EY</span><span className="profile-copy"><strong>Eric Yuji</strong><small>Plano gratuito</small></span><ChevronDown size={15}/></button>
          </div>
        </header>

        <div className="content">
          <div className="welcome-row">
            <div><p className="eyebrow">SEU ESPAÇO FINANCEIRO</p><h1>Olá, Eric <span>✦</span></h1><p className="muted">{pageIntro[activePage]}</p></div>
            <button className="primary-button" onClick={() => setModalOpen(true)}><Plus size={17}/> Nova transação</button>
          </div>

          {activePage === 'Visão geral' && <>
            <section className="summary-grid">
              <article className="summary-card balance-card">
                <div className="card-heading"><span>Saldo total</span><span className="mini-icon"><Wallet size={17}/></span></div>
                <strong className="big-number">R$ 4.850,75</strong>
                <span className="positive"><ArrowUpRight size={14}/> 12,8% <span className="muted">em relação ao mês passado</span></span>
                <div className="balance-decoration">R$</div>
              </article>
              <article className="summary-card">
                <div className="card-heading"><span>Meta do mês</span><span className="mini-icon violet"><Target size={17}/></span></div>
                <div className="metric-with-ring"><strong className="metric-number">70%</strong><div className="small-ring"><span/></div></div>
                <span className="muted">Você está no caminho certo!</span><div className="progress-track"><span className="progress-goal"/></div>
              </article>
              <article className="summary-card">
                <div className="card-heading"><span>Despesas hoje</span><span className="mini-icon orange"><ArrowUpRight size={17}/></span></div>
                <strong className="metric-number">R$ 129,90</strong><span className="muted">Despesas registradas hoje</span><div className="progress-track"><span className="progress-expense"/></div>
              </article>
            </section>

            <section className="lower-grid">
              <article className="panel chart-panel">
                <div className="panel-heading"><div><h2>Fluxo financeiro</h2><p className="muted">Receitas e despesas ao longo do ano.</p></div><button className="period-button"><CalendarDays size={14}/> Este ano <ChevronDown size={13}/></button></div>
                <div className="chart-legend"><span><i className="legend-income"/> Receitas</span><span><i className="legend-expense"/> Despesas</span></div>
                <div className="chart-wrap"><ResponsiveContainer width="100%" height="100%">
                  <AreaChart data={monthlyFlow} margin={{ top: 12, right: 8, left: -18, bottom: 0 }}>
                    <defs>
                      <linearGradient id="incomeFill" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stopColor="#8053e8" stopOpacity={0.22}/><stop offset="100%" stopColor="#8053e8" stopOpacity={0.01}/></linearGradient>
                      <linearGradient id="expenseFill" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stopColor="#e6a06c" stopOpacity={0.17}/><stop offset="100%" stopColor="#e6a06c" stopOpacity={0.01}/></linearGradient>
                    </defs>
                    <CartesianGrid stroke="#f0edf5" strokeDasharray="3 5" vertical={false}/>
                    <XAxis dataKey="month" axisLine={false} tickLine={false} tick={{ fill: '#a29bad', fontSize: 10 }}/>
                    <YAxis axisLine={false} tickLine={false} tick={{ fill: '#a29bad', fontSize: 9 }} tickFormatter={(value) => `R$ ${value / 1000}k`}/>
                    <Tooltip formatter={(value) => `R$ ${Number(value).toLocaleString('pt-BR')}`} contentStyle={{ border: '1px solid #eee9f5', borderRadius: 10, fontSize: 11 }}/>
                    <Area type="monotone" dataKey="income" name="Receitas" stroke="#8053e8" strokeWidth={2.5} fill="url(#incomeFill)"/>
                    <Area type="monotone" dataKey="expenses" name="Despesas" stroke="#e6a06c" strokeWidth={2.5} fill="url(#expenseFill)"/>
                  </AreaChart>
                </ResponsiveContainer></div>
              </article>
              <GoalsPanel />
            </section>
            <TransactionsPanel transactions={transactions.slice(0, 3)} onViewAll={() => setActivePage('Transações')} />
          </>}

          {activePage === 'Transações' && <section className="panel page-panel">
            <div className="panel-heading"><div><h2>Todas as transações</h2><p className="muted">Movimentações recentes da sua conta.</p></div><span className="soft-pill">{filteredTransactions.length} registros</span></div>
            <div className="search-field"><Search size={16}/><input value={query} onChange={(event) => setQuery(event.target.value)} placeholder="Buscar por descrição ou categoria..."/></div>
            <TransactionsPanel transactions={filteredTransactions} compact={false}/>
          </section>}

          {activePage === 'Metas' && <section className="page-cards"><GoalsPanel /><article className="panel goal-create-card"><span className="empty-icon"><Target size={24}/></span><h2>Um objetivo de cada vez.</h2><p className="muted">Crie metas, defina valores e acompanhe seu progresso ao longo do tempo.</p><button className="primary-button" onClick={() => setModalOpen(true)}><Plus size={16}/> Criar nova meta</button></article></section>}

          {activePage === 'Relatórios' && <section className="panel chart-panel report-panel"><div className="panel-heading"><div><h2>Relatório anual</h2><p className="muted">Uma visão consolidada das suas movimentações.</p></div><span className="soft-pill">2026</span></div><div className="chart-legend"><span><i className="legend-income"/> Receitas</span><span><i className="legend-expense"/> Despesas</span></div><div className="chart-wrap report-chart"><ResponsiveContainer width="100%" height="100%"><AreaChart data={monthlyFlow}><CartesianGrid stroke="#f0edf5" strokeDasharray="3 5" vertical={false}/><XAxis dataKey="month" axisLine={false} tickLine={false}/><YAxis axisLine={false} tickLine={false}/><Tooltip/><Area dataKey="income" name="Receitas" stroke="#8053e8" fill="#8053e8" fillOpacity={0.12}/><Area dataKey="expenses" name="Despesas" stroke="#e6a06c" fill="#e6a06c" fillOpacity={0.1}/></AreaChart></ResponsiveContainer></div></section>}

          {activePage === 'Planejamento' && <section className="panel page-panel planning-panel"><span className="empty-icon"><CalendarDays size={25}/></span><h2>Seu planejamento começa com clareza.</h2><p className="muted">Organize receitas, despesas previstas e prioridades do mês em um só lugar.</p><div className="planning-preview"><span>Receitas previstas <strong>R$ 5.200,00</strong></span><span>Despesas planejadas <strong>R$ 3.100,00</strong></span><span>Disponível <strong className="positive-text">R$ 2.100,00</strong></span></div></section>}

          {activePage === 'Configurações' && <section className="settings-grid"><article className="panel settings-card"><span className="settings-icon"><Settings size={20}/></span><h2>Preferências</h2><p className="muted">Personalize sua experiência no CR3S1A.</p><button className="outline-button">Preferências de exibição <ArrowUpRight size={14}/></button></article><article className="panel settings-card"><span className="settings-icon"><ShieldCheck size={20}/></span><h2>Privacidade e segurança</h2><p className="muted">Configurações de proteção e acesso à conta.</p><button className="outline-button">Gerenciar segurança <ArrowUpRight size={14}/></button></article><article className="panel settings-card"><span className="settings-icon"><CreditCard size={20}/></span><h2>Plano e assinatura</h2><p className="muted">Você está usando o plano gratuito.</p><button className="outline-button">Ver planos <ArrowUpRight size={14}/></button></article></section>}

          <footer className="footer">© 2026 CR3S1A <span>Planeje. Controle. Conquiste.</span><a href="#">Privacidade</a></footer>
        </div>
      </section>

      {modalOpen && <div className="modal-backdrop" role="presentation" onMouseDown={(event) => { if (event.target === event.currentTarget) setModalOpen(false); }}>
        <form className="transaction-modal" onSubmit={addTransaction}>
          <div className="modal-heading"><div><p className="eyebrow">MOVIMENTAÇÃO FINANCEIRA</p><h2>Nova transação</h2></div><button type="button" className="modal-close" onClick={() => setModalOpen(false)} aria-label="Fechar"><X size={19}/></button></div>
          <div className="type-switch"><button type="button" className={kind === 'income' ? 'selected income-choice' : ''} onClick={() => setKind('income')}>Receita</button><button type="button" className={kind === 'expense' ? 'selected expense-choice' : ''} onClick={() => setKind('expense')}>Despesa</button></div>
          <label className="form-label">Descrição<input required value={description} onChange={(event) => setDescription(event.target.value)} placeholder="Ex.: Mercado, salário..."/></label>
          <label className="form-label">Valor (R$)<input required inputMode="decimal" value={amount} onChange={(event) => setAmount(event.target.value)} placeholder="0,00"/></label>
          <p className="demo-note">Esta versão registra a movimentação apenas nesta sessão de demonstração.</p>
          <button className="primary-button modal-submit" type="submit">Salvar transação <ArrowUpRight size={15}/></button>
        </form>
      </div>}
    </main>
  );
}

function GoalsPanel() {
  return <article className="panel goal-panel">
    <div className="panel-heading"><div><h2>Suas metas</h2><p className="muted">Cada passo aproxima você dos seus sonhos.</p></div><Target size={19} className="goal-icon"/></div>
    <div className="goal-feature"><div className="goal-ring"><strong>70%</strong></div><div><strong>Viagem dos sonhos</strong><small>R$ 3.500 de R$ 5.000</small></div></div>
    <div className="progress-track goal-progress"><span/></div><div className="goal-footer"><span>Faltam R$ 1.500,00</span><span>Meta pessoal</span></div><div className="goal-divider"/>
    <div className="mini-goal"><span className="mini-goal-icon"><Target size={15}/></span><div><strong>Comprar um carro</strong><small>R$ 8.000 de R$ 20.000</small></div><b>40%</b></div>
    <div className="mini-goal"><span className="mini-goal-icon home"><Wallet size={15}/></span><div><strong>Reserva de emergência</strong><small>R$ 2.400 de R$ 10.000</small></div><b>24%</b></div>
  </article>;
}

function TransactionsPanel({ transactions, onViewAll, compact = true }: { transactions: Transaction[]; onViewAll?: () => void; compact?: boolean }) {
  return <section className={`panel recent-panel ${compact ? '' : 'transactions-embedded'}`}>
    <div className="panel-heading"><div><h2>{compact ? 'Transações recentes' : 'Movimentações'}</h2><p className="muted">{compact ? 'Suas últimas movimentações financeiras.' : 'Entradas e saídas registradas.'}</p></div>{compact && <button className="text-button" onClick={onViewAll}>Ver todas <ArrowUpRight size={13}/></button>}</div>
    <div className="transaction-list">{transactions.length ? transactions.map((item, index) => { const Icon = item.icon; return <div className="transaction" key={`${item.title}-${index}`}><div className={`transaction-icon ${item.type}`}><Icon size={18}/></div><div className="transaction-info"><strong>{item.title}</strong><small>{item.category} · {item.date}</small></div><strong className={`amount ${item.type}`}>{item.amount}</strong></div>; }) : <div className="empty-results">Nenhuma movimentação encontrada.</div>}</div>
  </section>;
}

export default App;
