import {
  ArrowDownLeft, ArrowUpRight, Bell, ChevronDown, CircleHelp,
  CreditCard, LayoutDashboard, LogOut, Plus, Settings, Target, Wallet,
  CalendarDays, TrendingUp, BarChart3, CalendarRange, SlidersHorizontal, Crown, Cloud, ShieldCheck, RefreshCw,
} from 'lucide-react';
import {
  Area, AreaChart, CartesianGrid, ResponsiveContainer, Tooltip, XAxis, YAxis,
} from 'recharts';

const monthlyFlow = [
  { month: 'Jan', income: 3200, expenses: 2100 },
  { month: 'Fev', income: 3900, expenses: 2500 },
  { month: 'Mar', income: 3600, expenses: 2300 },
  { month: 'Abr', income: 4500, expenses: 2800 },
  { month: 'Mai', income: 4200, expenses: 2600 },
  { month: 'Jun', income: 5100, expenses: 3100 },
  { month: 'Jul', income: 4800, expenses: 2900 },
  { month: 'Ago', income: 5700, expenses: 3400 },
  { month: 'Set', income: 5300, expenses: 3200 },
  { month: 'Out', income: 6100, expenses: 3600 },
  { month: 'Nov', income: 5800, expenses: 3300 },
  { month: 'Dez', income: 6050, expenses: 3500 },
];

const transactions = [
  { title: 'Salário', category: 'Renda mensal', date: 'Hoje, 09:30', amount: '+ R$ 5.200,00', type: 'income', icon: ArrowDownLeft },
  { title: 'Supermercado', category: 'Alimentação', date: 'Hoje, 08:15', amount: '- R$ 284,90', type: 'expense', icon: CreditCard },
  { title: 'Internet', category: 'Moradia', date: 'Ontem, 18:42', amount: '- R$ 119,90', type: 'expense', icon: Wallet },
];

function App() {
  return (
    <main className="app-shell">
      <aside className="sidebar">
        <a className="brand" href="#"><span className="brand-mark"><TrendingUp size={23}/></span><span>CR3S1A<small>GESTÃO INTELIGENTE</small></span></a>
        <div className="workspace-label">MENU PRINCIPAL</div>
        <nav>
          <a className="nav-item active" href="#"><LayoutDashboard size={18}/> Visão geral</a>
          <a className="nav-item" href="#transacoes"><Wallet size={18}/> Transações</a>
          <a className="nav-item" href="#metas"><Target size={18}/> Metas financeiras</a>
          <a className="nav-item" href="#relatorios"><BarChart3 size={18}/> Relatórios</a>
          <a className="nav-item" href="#planejamento"><CalendarRange size={18}/> Planejamento</a>
          <a className="nav-item" href="#orcamento"><TrendingUp size={18}/> Orçamento mensal</a>
        </nav>
        <div className="workspace-label secondary-label">PREFERÊNCIAS</div>
        <nav>
          <a className="nav-item" href="#configuracoes"><Settings size={18}/> Configurações</a>
          <a className="nav-item" href="#planos"><Crown size={18}/> Planos e assinatura</a>
          <a className="nav-item" href="#"><CircleHelp size={18}/> Central de ajuda</a>
        </nav>
        <div className="sidebar-bottom">
          <div className="upgrade-card"><span className="sparkle">✦</span><strong>Faça seu dinheiro evoluir.</strong><p>Conheça os recursos do CR3S1A Pro.</p><button>Conhecer planos <ArrowUpRight size={14}/></button></div>
          <a className="nav-item" href="#"><LogOut size={18}/> Sair da conta</a>
        </div>
      </aside>

      <section className="main-area">
        <header className="topbar">
          <div className="breadcrumb">Workspace <span>/</span> Visão geral</div>
          <div className="top-actions">
            <div className="system-status"><span><Cloud size={13}/> Dados na nuvem</span><span><ShieldCheck size={13}/> Dados protegidos</span><span><RefreshCw size={12}/> Sincronizado</span></div>
            <button className="icon-button" aria-label="Notificações"><Bell size={18}/><i/></button>
            <div className="profile"><div className="avatar">EY</div><span><strong>Eric Yuji</strong><small>Plano gratuito</small></span><ChevronDown size={15}/></div>
          </div>
        </header>

        <div className="content">
          <div className="welcome-row">
            <div><p className="eyebrow">SEU RESUMO FINANCEIRO</p><h1>Olá, Eric <span>✦</span></h1><p className="muted">Sua vida financeira em um só lugar. Planeje, acompanhe e evolua.</p></div>
            <button className="primary-button"><Plus size={17}/> Nova transação</button>
          </div>

          <section className="summary-grid">
            <article className="summary-card balance-card">
              <div className="card-heading"><span>Saldo atual</span><span className="mini-icon"><Wallet size={17}/></span></div>
              <strong className="big-number">R$ 4.850,75</strong>
              <span className="positive"><ArrowUpRight size={14}/> 12,8% <span className="muted">em relação ao mês passado</span></span>
              <div className="balance-decoration">R$</div>
            </article>
            <article className="summary-card">
              <div className="card-heading"><span>Meta do mês</span><span className="mini-icon violet"><Target size={17}/></span></div>
              <div className="metric-with-ring"><strong className="metric-number">70%</strong><div className="small-ring"><span/></div></div>
              <span className="muted">Você está no caminho certo!</span>
              <div className="progress-track"><span className="progress-goal"/></div>
            </article>
            <article className="summary-card">
              <div className="card-heading"><span>Despesas hoje</span><span className="mini-icon orange"><ArrowUpRight size={17}/></span></div>
              <strong className="metric-number">R$ 129,90</strong>
              <span className="muted">Despesas registradas hoje</span>
              <div className="progress-track"><span className="progress-expense"/></div>
            </article>
          </section>

          <section className="lower-grid">
            <article className="panel chart-panel" id="relatorios">
              <div className="panel-heading">
                <div><h2>Fluxo financeiro</h2><p className="muted">Acompanhe suas receitas e despesas ao longo do ano.</p></div>
                <button className="period-button"><CalendarDays size={14}/> Este ano <ChevronDown size={13}/></button>
              </div>
              <div className="chart-legend"><span><i className="legend-income"/> Receitas</span><span><i className="legend-expense"/> Despesas</span></div>
              <div className="chart-wrap">
                <ResponsiveContainer width="100%" height="100%">
                  <AreaChart data={monthlyFlow} margin={{ top: 12, right: 8, left: -18, bottom: 0 }}>
                    <defs>
                      <linearGradient id="incomeFill" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stopColor="#8053e8" stopOpacity={0.2}/><stop offset="100%" stopColor="#8053e8" stopOpacity={0.01}/></linearGradient>
                      <linearGradient id="expenseFill" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stopColor="#e6a06c" stopOpacity={0.16}/><stop offset="100%" stopColor="#e6a06c" stopOpacity={0.01}/></linearGradient>
                    </defs>
                    <CartesianGrid stroke="#f0edf5" strokeDasharray="3 5" vertical={false}/>
                    <XAxis dataKey="month" axisLine={false} tickLine={false} tick={{ fill: '#a29bad', fontSize: 10 }}/>
                    <YAxis axisLine={false} tickLine={false} tick={{ fill: '#a29bad', fontSize: 9 }} tickFormatter={(value) => `R$ ${value / 1000}k`}/>
                    <Tooltip formatter={(value) => `R$ ${Number(value).toLocaleString('pt-BR')}`} contentStyle={{ border: '1px solid #eee9f5', borderRadius: 10, fontSize: 11 }}/>
                    <Area type="monotone" dataKey="income" name="Receitas" stroke="#8053e8" strokeWidth={2.5} fill="url(#incomeFill)" activeDot={{ r: 4 }}/>
                    <Area type="monotone" dataKey="expenses" name="Despesas" stroke="#e6a06c" strokeWidth={2.5} fill="url(#expenseFill)" activeDot={{ r: 4 }}/>
                  </AreaChart>
                </ResponsiveContainer>
              </div>
            </article>

            <article className="panel goal-panel" id="metas">
              <div className="panel-heading"><div><h2>Suas metas</h2><p className="muted">Cada passo aproxima você dos seus sonhos.</p></div><Target size={19} className="goal-icon"/></div>
              <div className="goal-feature">
                <div className="goal-ring"><strong>70%</strong></div>
                <div><strong>Viagem dos sonhos</strong><small>R$ 3.500 de R$ 5.000</small></div>
              </div>
              <div className="progress-track goal-progress"><span/></div>
              <div className="goal-footer"><span>Faltam R$ 1.500,00</span><span>Meta pessoal</span></div>
              <div className="goal-divider"/>
              <div className="mini-goal"><span className="mini-goal-icon"><Target size={15}/></span><div><strong>Comprar um carro</strong><small>R$ 8.000 de R$ 20.000</small></div><b>40%</b></div>
              <div className="mini-goal"><span className="mini-goal-icon home"><Wallet size={15}/></span><div><strong>Reserva de emergência</strong><small>R$ 2.400 de R$ 10.000</small></div><b>24%</b></div>
            </article>
          </section>

          <section className="panel recent-panel" id="transacoes">
            <div className="panel-heading"><div><h2>Transações recentes</h2><p className="muted">Suas últimas movimentações financeiras.</p></div><button className="text-button">Ver todas <ArrowUpRight size={13}/></button></div>
            <div className="transaction-list">{transactions.map((item) => { const Icon = item.icon; return <div className="transaction" key={item.title}><div className={`transaction-icon ${item.type}`}><Icon size={18}/></div><div className="transaction-info"><strong>{item.title}</strong><small>{item.category} · {item.date}</small></div><strong className={item.type === 'income' ? 'amount income' : 'amount'}>{item.amount}</strong></div>; })}</div>
          </section>
          <section className="quick-settings" id="configuracoes"><div><span className="quick-settings-icon"><SlidersHorizontal size={17}/></span><div><strong>Seu espaço financeiro</strong><small>Personalize categorias, notificações e preferências da sua conta.</small></div></div><a href="#planos" id="planos"><Crown size={15}/> Conhecer planos</a></section>
          <section className="extra-sections-grid">
            <article className="panel planning-panel" id="planejamento">
              <div className="panel-heading"><div><h2>Planejamento financeiro</h2><p className="muted">Organize o próximo mês com antecedência.</p></div><CalendarRange size={19} className="goal-icon"/></div>
              <div className="planning-total"><span>Orçamento mensal planejado</span><strong>R$ 5.000,00</strong></div>
              <div className="budget-line"><div><span>Alimentação</span><b>R$ 850,00</b></div><i><span style={{width:'68%'}}/></i></div>
              <div className="budget-line"><div><span>Moradia</span><b>R$ 1.500,00</b></div><i><span style={{width:'82%'}}/></i></div>
              <div className="budget-line"><div><span>Transporte</span><b>R$ 420,00</b></div><i><span style={{width:'42%'}}/></i></div>
              <div className="budget-line"><div><span>Lazer</span><b>R$ 300,00</b></div><i><span style={{width:'30%'}}/></i></div>
            </article>
            <article className="panel budget-panel" id="orcamento">
              <div className="panel-heading"><div><h2>Orçamento mensal</h2><p className="muted">Acompanhe seus limites de gastos.</p></div><Wallet size={19} className="goal-icon"/></div>
              <div className="budget-highlight"><small>Disponível para gastar</small><strong>R$ 1.930,10</strong><span>38,6% do orçamento ainda disponível</span></div>
              <div className="progress-track"><span className="progress-goal" style={{width:'61.4%'}}/></div>
              <div className="budget-summary"><span>Utilizado <b>R$ 3.069,90</b></span><span>Limite <b>R$ 5.000,00</b></span></div>
              <p className="budget-tip">✦ Dica: revise as categorias que estão próximas do limite para manter seu planejamento em dia.</p>
            </article>
          </section>
          <section className="panel settings-panel" id="configuracoes">
            <div className="panel-heading"><div><h2>Configurações da conta</h2><p className="muted">Gerencie suas preferências e a segurança do seu espaço.</p></div><Settings size={19} className="goal-icon"/></div>
            <div className="settings-options">
              <div><span className="settings-symbol"><Settings size={17}/></span><span><strong>Perfil de usuário</strong><small>Nome, e-mail e foto do perfil</small></span><b>Editar perfil ↗</b></div>
              <div><span className="settings-symbol"><Bell size={17}/></span><span><strong>Notificações</strong><small>Alertas de movimentações e metas</small></span><b>Gerenciar ↗</b></div>
              <div><span className="settings-symbol"><ShieldCheck size={17}/></span><span><strong>Privacidade e segurança</strong><small>Proteção e acesso à sua conta</small></span><b>Configurar ↗</b></div>
            </div>
          </section>
          <section className="plans-section" id="planos">
            <div className="plans-heading"><div><p className="eyebrow">ESCOLHA SEU PRÓXIMO NÍVEL</p><h2>Planos CR3S1A</h2><p>Mais clareza, controle e inteligência para sua vida financeira.</p></div></div>
            <div className="plans-grid">
              <article className="plan-card"><span>ESSENCIAL</span><h3>Gratuito</h3><strong>R$ 0<small>/mês</small></strong><p>Para começar a organizar sua vida financeira.</p><ul><li>Controle de receitas e despesas</li><li>Metas financeiras</li><li>Resumo mensal</li></ul><button>Plano atual</button></article>
              <article className="plan-card featured"><span>MAIS POPULAR</span><h3>Pro</h3><strong>R$ 19,90<small>/mês</small></strong><p>Mais ferramentas para evoluir com planejamento.</p><ul><li>Relatórios detalhados</li><li>Planejamento avançado</li><li>Personalização e categorias</li></ul><button>Conhecer o Pro</button></article>
              <article className="plan-card"><span>COMPLETO</span><h3>Premium</h3><strong>R$ 29,90<small>/mês</small></strong><p>Uma visão completa para suas decisões.</p><ul><li>Todos os recursos Pro</li><li>Mais de um planejamento</li><li>Recursos exclusivos</li></ul><button>Conhecer Premium</button></article>
            </div>
          </section>
          <footer className="footer">© 2026 CR3S1A <span>Planeje. Controle. Conquiste.</span><a href="#">Privacidade</a></footer>
        </div>
      </section>
      <nav className="mobile-nav" aria-label="Navegação principal"><a className="selected" href="#"><LayoutDashboard size={19}/><span>Início</span></a><a href="#transacoes"><Wallet size={19}/><span>Transações</span></a><a href="#metas"><Target size={19}/><span>Metas</span></a><a href="#relatorios"><BarChart3 size={19}/><span>Relatórios</span></a><a href="#configuracoes"><Settings size={19}/><span>Perfil</span></a></nav>
    </main>
  );
}

export default App;