import { ArrowDownLeft, ArrowUpRight, Bell, ChevronDown, CircleHelp, CreditCard, LayoutDashboard, LogOut, Plus, Settings, Target, Wallet } from 'lucide-react';

const transactions = [
  { title: 'Salário', category: 'Renda mensal', date: 'Hoje, 09:30', amount: '+ R$ 5.200,00', type: 'income', icon: ArrowDownLeft },
  { title: 'Supermercado', category: 'Alimentação', date: 'Hoje, 08:15', amount: '- R$ 284,90', type: 'expense', icon: CreditCard },
  { title: 'Internet', category: 'Moradia', date: 'Ontem, 18:42', amount: '- R$ 119,90', type: 'expense', icon: Wallet },
  { title: 'Freelance', category: 'Renda extra', date: '10 dez, 14:20', amount: '+ R$ 850,00', type: 'income', icon: ArrowDownLeft },
];

function App() {
  return (
    <main className="app-shell">
      <aside className="sidebar">
        <a className="brand" href="#"><span className="brand-mark">↗</span><span>CR3S1A<small>GESTÃO INTELIGENTE</small></span></a>
        <div className="workspace-label">MENU PRINCIPAL</div>
        <nav>
          <a className="nav-item active" href="#"><LayoutDashboard size={18}/> Visão geral</a>
          <a className="nav-item" href="#"><Wallet size={18}/> Transações</a>
          <a className="nav-item" href="#"><Target size={18}/> Metas financeiras</a>
          <a className="nav-item" href="#"><CreditCard size={18}/> Contas</a>
        </nav>
        <div className="workspace-label secondary-label">PREFERÊNCIAS</div>
        <nav>
          <a className="nav-item" href="#"><Settings size={18}/> Configurações</a>
          <a className="nav-item" href="#"><CircleHelp size={18}/> Central de ajuda</a>
        </nav>
        <div className="sidebar-bottom"><div className="upgrade-card"><span className="sparkle">✦</span><strong>Faça seu dinheiro evoluir.</strong><p>Conheça os recursos do CR3S1A Pro.</p><button>Conhecer planos <ArrowUpRight size={14}/></button></div><a className="nav-item" href="#"><LogOut size={18}/> Sair da conta</a></div>
      </aside>
      <section className="main-area">
        <header className="topbar"><div className="breadcrumb">Workspace <span>/</span> Visão geral</div><div className="top-actions"><button className="icon-button" aria-label="Notificações"><Bell size={18}/><i/></button><div className="profile"><div className="avatar">EY</div><span><strong>Eric Yuji</strong><small>Plano gratuito</small></span><ChevronDown size={15}/></div></div></header>
        <div className="content">
          <div className="welcome-row"><div><p className="eyebrow">QUINTA-FEIRA, 12 DE DEZEMBRO</p><h1>Olá, Eric <span>✦</span></h1><p className="muted">Aqui está o resumo da sua vida financeira.</p></div><button className="primary-button"><Plus size={17}/> Nova transação</button></div>
          <section className="summary-grid">
            <article className="summary-card balance-card"><div className="card-heading"><span>Saldo total</span><span className="mini-icon"><Wallet size={17}/></span></div><strong className="big-number">R$ 4.850,75</strong><span className="positive"><ArrowUpRight size={14}/> 12,8% <span className="muted">em relação ao mês passado</span></span><div className="balance-decoration">R$</div></article>
            <article className="summary-card"><div className="card-heading"><span>Receitas do mês</span><span className="mini-icon green"><ArrowDownLeft size={17}/></span></div><strong className="metric-number">R$ 6.050,00</strong><span className="positive">↗ Entradas registradas</span><div className="progress-track"><span className="progress-income"/></div></article>
            <article className="summary-card"><div className="card-heading"><span>Despesas do mês</span><span className="mini-icon orange"><ArrowUpRight size={17}/></span></div><strong className="metric-number">R$ 1.199,25</strong><span className="muted">Despesas registradas</span><div className="progress-track"><span className="progress-expense"/></div></article>
          </section>
          <section className="lower-grid">
            <article className="panel transactions-panel"><div className="panel-heading"><div><h2>Transações recentes</h2><p className="muted">Acompanhe suas últimas movimentações.</p></div><button className="text-button">Ver todas</button></div><div className="transaction-list">{transactions.map((item) => { const Icon = item.icon; return <div className="transaction" key={item.title}><div className={`transaction-icon ${item.type}`}><Icon size={18}/></div><div className="transaction-info"><strong>{item.title}</strong><small>{item.category} · {item.date}</small></div><strong className={item.type === 'income' ? 'amount income' : 'amount'}>{item.amount}</strong></div>; })}</div></article>
            <article className="panel goal-panel"><div className="panel-heading"><div><h2>Meta em destaque</h2><p className="muted">Continue no caminho dos seus objetivos.</p></div><Target size={19} className="goal-icon"/></div><div className="goal-visual"><div className="goal-ring"><strong>70%</strong></div><div><strong>Viagem dos sonhos</strong><small>R$ 3.500 de R$ 5.000</small></div></div><div className="progress-track goal-progress"><span/></div><div className="goal-footer"><span>Faltam R$ 1.500,00</span><span>Meta pessoal</span></div></article>
          </section>
          <footer className="footer">© 2026 CR3S1A <span>Planeje. Controle. Conquiste.</span><a href="#">Privacidade</a></footer>
        </div>
      </section>
    </main>
  );
}

export default App;