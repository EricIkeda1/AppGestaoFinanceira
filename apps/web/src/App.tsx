import { useEffect, useMemo, useState, type FormEvent } from 'react';
import {
  Activity, Bell, CalendarDays, Check, ChevronDown,
  CircleHelp, Cloud, CreditCard, Crown, FileChartColumnIncreasing, Home,
  LayoutDashboard, LockKeyhole, LogOut, Menu, MoreHorizontal, Plus, Search,
  Settings, ShieldCheck, Sparkles, Target, Wallet,
  X, Zap, Filter, Download,
} from 'lucide-react';
import type { LucideIcon } from 'lucide-react';
import {
  Area, AreaChart, CartesianGrid, Cell, Pie, PieChart, ResponsiveContainer,
  Tooltip, XAxis, YAxis,
} from 'recharts';

type Page = 'Dashboard' | 'Transações' | 'Metas' | 'Relatórios' | 'Planejamento' | 'Configurações' | 'Planos';
type Kind = 'Receita' | 'Despesa';
type Transaction = { id:number; title:string; category:string; date:string; amount:number; kind:Kind; icon:LucideIcon };
type GoalItem = { id:number; title:string; current:number; target:number; icon:LucideIcon; tone:string };

const navigation: {label:Page; icon:LucideIcon}[] = [
  {label:'Dashboard',icon:LayoutDashboard},{label:'Transações',icon:Wallet},
  {label:'Metas',icon:Target},{label:'Relatórios',icon:FileChartColumnIncreasing},
  {label:'Planejamento',icon:CalendarDays},
];
const preferences: {label:Page; icon:LucideIcon}[] = [
  {label:'Configurações',icon:Settings},
  {label:'Planos',icon:Crown},
];
const flow = [
  {month:'Jan',income:3200,expenses:2100},{month:'Fev',income:3900,expenses:2500},
  {month:'Mar',income:3600,expenses:2300},{month:'Abr',income:4500,expenses:2800},
  {month:'Mai',income:4200,expenses:2600},{month:'Jun',income:5100,expenses:3100},
  {month:'Jul',income:4800,expenses:2900},{month:'Ago',income:5700,expenses:3400},
  {month:'Set',income:5300,expenses:3200},{month:'Out',income:6100,expenses:3600},
  {month:'Nov',income:5800,expenses:3300},{month:'Dez',income:6050,expenses:3500},
];
const categoryData = [
  {name:'Alimentação',value:29,fill:'#7543E8'},{name:'Transporte',value:20,fill:'#A98AF7'},
  {name:'Lazer',value:16,fill:'#D1BFFF'},{name:'Moradia',value:35,fill:'#F0A16B'},
];
const initialTransactions:Transaction[] = [
  {id:1,title:'Restaurante',category:'Alimentação',date:'Hoje, 12:45',amount:89.90,kind:'Despesa',icon:CreditCard},
  {id:2,title:'Compras',category:'Mercado',date:'Hoje, 10:30',amount:129.90,kind:'Despesa',icon:Wallet},
  {id:3,title:'Salário',category:'Renda mensal',date:'Ontem, 09:15',amount:7200,kind:'Receita',icon:Wallet},
  {id:4,title:'Conta de luz',category:'Moradia',date:'Dia 10, 12:10',amount:210,kind:'Despesa',icon:Zap},
  {id:5,title:'Academia',category:'Saúde',date:'Dia 09, 08:12',amount:89.90,kind:'Despesa',icon:Activity},
];
const initialGoals:GoalItem[] = [
  {id:1,title:'Viagem de férias',current:3500,target:5000,icon:Target,tone:'green'},
  {id:2,title:'Novo notebook',current:1200,target:3000,icon:Wallet,tone:'violet'},
  {id:3,title:'Reserva de emergência',current:2400,target:10000,icon:Home,tone:'orange'},
];
const money = (n:number) => n.toLocaleString('pt-BR',{style:'currency',currency:'BRL'});
const API_BASE_URL = (import.meta.env.VITE_API_URL ?? 'http://localhost:3000/api').replace(/\\/$/, '');

type PlanDto = {
  id: string;
  code: string;
  name: string;
  description: string;
  monthlyPrice: number;
  annualPrice: number;
  currency: string;
  features: string[];
  limits: Record<string, unknown>;
};

const planMoney = (value:number, currency:string) =>
  new Intl.NumberFormat('pt-BR',{style:'currency',currency}).format(value);

function Brand() {
  return <a className="brand" href="#" aria-label="CR3S1A"><img src="/assets/cr3s1a-mark.svg" alt=""/><span><b>CR3S1A</b><small>GESTÃO FINANCEIRA INTELIGENTE</small></span></a>;
}

function App() {
  const [page,setPage]=useState<Page>('Dashboard');
  const [transactions,setTransactions]=useState(initialTransactions);
  const [goals,setGoals]=useState(initialGoals);
  const [menuOpen,setMenuOpen]=useState(false);
  const [transactionOpen,setTransactionOpen]=useState(false);
  const [goalOpen,setGoalOpen]=useState(false);
  const [query,setQuery]=useState('');
  const [filter,setFilter]=useState<'Todas'|Kind>('Todas');
  const [description,setDescription]=useState('');
  const [amount,setAmount]=useState('');
  const [kind,setKind]=useState<Kind>('Despesa');
  const [goalName,setGoalName]=useState('');
  const [goalAmount,setGoalAmount]=useState('');
  const [privacy,setPrivacy]=useState(false);
  const [toast,setToast]=useState('');

  const totals=useMemo(()=>transactions.reduce((sum,item)=>{sum[item.kind]+=item.amount;return sum;},{Receita:0,Despesa:0}),[transactions]);
  const filtered=useMemo(()=>transactions.filter(t=>(t.title+' '+t.category).toLowerCase().includes(query.toLowerCase())&&(filter==='Todas'||t.kind===filter)),[transactions,query,filter]);
  const notify=(msg:string)=>{setToast(msg);window.setTimeout(()=>setToast(''),2600);};
  const navigate=(next:Page)=>{setPage(next);setMenuOpen(false);};

  function saveTransaction(e:FormEvent<HTMLFormElement>){
    e.preventDefault();const value=Number(amount.replace(',','.'));
    if(!description.trim()||!Number.isFinite(value)||value<=0)return;
    setTransactions(current=>[{id:Date.now(),title:description.trim(),category:kind==='Receita'?'Receita adicionada':'Despesa adicionada',date:'Agora',amount:value,kind,icon:kind==='Receita'?Wallet:CreditCard},...current]);
    setDescription('');setAmount('');setTransactionOpen(false);setPage('Transações');notify('Transação adicionada nesta demonstração.');
  }
  function saveGoal(e:FormEvent<HTMLFormElement>){
    e.preventDefault();const value=Number(goalAmount.replace(',','.'));
    if(!goalName.trim()||!Number.isFinite(value)||value<=0)return;
    setGoals(current=>[...current,{id:Date.now(),title:goalName.trim(),current:0,target:value,icon:Target,tone:'violet'}]);
    setGoalName('');setGoalAmount('');setGoalOpen(false);notify('Meta criada nesta demonstração.');
  }

  return <main className="cr3-app">
    <aside className={`cr3-sidebar ${menuOpen?'open':''}`}>
      <div className="brand-wrap"><Brand/></div>
      <div className="side-label">MENU PRINCIPAL</div>
      <nav>{navigation.map(({label,icon:Icon})=><button key={label} className={`side-link ${(page===label || (label==='Dashboard' && page==='Dashboard'))?'active':''}`} onClick={()=>navigate(label)}><Icon size={17}/><span>{label==='Dashboard'?'Início':label}</span></button>)}</nav>
      <div className="side-label pref-label">PREFERÊNCIAS</div>
      <nav>{preferences.map(({label,icon:Icon})=><button key={label} className={`side-link ${page===label?'active':''}`} onClick={()=>navigate(label)}><Icon size={17}/><span>{label}</span></button>)}</nav>
      <div className="sidebar-bottom">
        <button className="sidebar-profile" onClick={()=>navigate('Configurações')}><span className="sidebar-avatar">EY</span><span><b>Eric Ikeda</b><small>Plano Pro</small></span><ChevronDown size={16}/></button>
        <div className="sidebar-secure"><i/> Seus dados protegidos</div>
      </div>
    </aside>
    {menuOpen&&<button className="nav-scrim" aria-label="Fechar menu" onClick={()=>setMenuOpen(false)}/>}
    <section className="cr3-main">
      <header className="topbar">
        <div className="topbar-start"><button className="menu-trigger" onClick={()=>setMenuOpen(true)} aria-label="Abrir menu"><Menu size={20}/></button></div>
        <div className="topbar-end"><button className="date-chip" onClick={()=>notify('Período atual: dezembro de 2026.')}><CalendarDays size={15}/> Dez/2026</button><button className="notification-button" onClick={()=>notify('Você está em dia.')} aria-label="Notificações"><Bell size={17}/><i/></button><button className="account-chip" onClick={()=>navigate('Configurações')}><span className="account-avatar">EY</span></button></div>
      </header>
      <div className="cr3-content">
        <div className="page-titlebar"><div><span className="eyebrow">{page==='Dashboard'?'SEU ESPAÇO FINANCEIRO':'CR3S1A · GESTÃO INTELIGENTE'}</span><h1>{page==='Dashboard'?<>Olá, Eric <span>👋</span></>:page}</h1><p>{pageDescription(page)}</p></div><div className="title-actions">
          {page==='Transações'&&<button className="button-outline" onClick={()=>notify('Exportação disponível após integração com o backend.')}><Download size={15}/> Exportar</button>}
          {page==='Metas'&&<button className="button-primary" onClick={()=>setGoalOpen(true)}><Plus size={16}/> Nova meta</button>}
          {(page==='Dashboard'||page==='Transações')&&<button className="button-primary" onClick={()=>setTransactionOpen(true)}><Plus size={16}/> Nova transação</button>}
        </div></div>

        <div key={page} className="page-transition">
        {page==='Dashboard'&&<Dashboard transactions={transactions} goals={goals} totals={totals} privacy={privacy} setPrivacy={setPrivacy} goTransactions={()=>navigate('Transações')} goGoals={()=>navigate('Metas')} goPage={navigate}/>}
        {page==='Transações'&&<TransactionsPage transactions={filtered} query={query} setQuery={setQuery} filter={filter} setFilter={setFilter}/>}
        {page==='Metas'&&<GoalsPage goals={goals} onNew={()=>setGoalOpen(true)}/>}
        {page==='Relatórios'&&<ReportsPage totals={totals}/>}
        {page==='Planejamento'&&<PlanningPage totals={totals}/>}
        {page==='Configurações'&&<SettingsPage notify={notify}/>}
        {page==='Planos'&&<PlansPage onChoose={()=>notify('Assinaturas serão ativadas na etapa de billing.')}/>}
        </div>

        <footer className="cr3-footer"><div className="footer-logo"><img src="/assets/cr3s1a-mark.svg" alt=""/><b>CR3S1A</b></div><span>Planeje. Controle. Conquiste.</span><div className="footer-right"><span>Feito com <b>♥</b> por EYI</span><i/><span>Sua evolução financeira começa aqui.</span></div></footer>
      </div>
    </section>

    {transactionOpen&&<div className="modal-backdrop" onMouseDown={e=>{if(e.target===e.currentTarget)setTransactionOpen(false);}}><form className="cr3-modal" onSubmit={saveTransaction}><div className="modal-head"><div><span className="eyebrow">MOVIMENTAÇÃO FINANCEIRA</span><h2>Nova transação</h2></div><button type="button" className="modal-x" onClick={()=>setTransactionOpen(false)}><X size={18}/></button></div><div className="kind-switch"><button type="button" className={kind==='Despesa'?'selected expense':''} onClick={()=>setKind('Despesa')}><CreditCard size={15}/> Despesa</button><button type="button" className={kind==='Receita'?'selected income':''} onClick={()=>setKind('Receita')}><Plus size={15}/> Receita</button></div><label className="form-field">Descrição<input autoFocus required value={description} onChange={e=>setDescription(e.target.value)} placeholder="Ex.: mercado, salário..."/></label><label className="form-field">Valor<input required inputMode="decimal" value={amount} onChange={e=>setAmount(e.target.value)} placeholder="0,00"/></label><p className="demo-warning">Demonstração: o registro fica nesta sessão e ainda não é enviado ao banco.</p><button className="button-primary modal-save" type="submit">Salvar transação</button></form></div>}
    {goalOpen&&<div className="modal-backdrop" onMouseDown={e=>{if(e.target===e.currentTarget)setGoalOpen(false);}}><form className="cr3-modal" onSubmit={saveGoal}><div className="modal-head"><div><span className="eyebrow">SEU PRÓXIMO OBJETIVO</span><h2>Criar nova meta</h2></div><button type="button" className="modal-x" onClick={()=>setGoalOpen(false)}><X size={18}/></button></div><label className="form-field">Nome da meta<input autoFocus required value={goalName} onChange={e=>setGoalName(e.target.value)} placeholder="Ex.: Reserva de emergência"/></label><label className="form-field">Valor desejado<input required inputMode="decimal" value={goalAmount} onChange={e=>setGoalAmount(e.target.value)} placeholder="0,00"/></label><p className="demo-warning">Meta demonstrativa, ainda sem persistência no banco de dados.</p><button className="button-primary modal-save" type="submit">Criar meta <Target size={15}/></button></form></div>}
    {toast&&<div className="cr3-toast"><Check size={16}/>{toast}</div>}
  </main>;
}

function pageDescription(page:Page){
  const values:Record<Page,string>={Dashboard:'Que bom te ver de volta!',Transações:'Acompanhe suas receitas e despesas com clareza.',Metas:'Defina objetivos e acompanhe cada conquista.',Relatórios:'Transforme seus dados em decisões mais conscientes.',Planejamento:'Organize seu orçamento e dê direção ao seu dinheiro.',Configurações:'Gerencie seu perfil, preferências e segurança.',Planos:'Escolha a experiência que acompanha sua evolução financeira.'};
  return values[page];
}

function Dashboard({transactions,goals,totals,privacy,setPrivacy,goTransactions,goGoals,goPage}:{transactions:Transaction[];goals:GoalItem[];totals:Record<Kind,number>;privacy:boolean;setPrivacy:(v:boolean)=>void;goTransactions:()=>void;goGoals:()=>void;goPage:(page:Page)=>void}){
  const [kindFilter,setKindFilter]=useState<'Todas'|Kind>('Todas');
  const visibleTransactions=transactions.filter(item=>kindFilter==='Todas'||item.kind===kindFilter);
  return <div className="reference-dashboard">
    <section className="reference-overview">
      <div className="reference-summary-grid">
        <article className="reference-metric">
          <span className="reference-metric-icon wallet-tone"><Wallet size={22}/></span>
          <div><small>Saldo total</small><strong>{privacy?'••••••••':'R$ 4.850,75'}</strong><em>+12,4%</em></div>
        </article>
        <article className="reference-metric">
          <span className="reference-metric-icon goal-tone"><Target size={22}/></span>
          <div><small>Metas</small><strong>70%</strong><em className="neutral-meta">3 de 4 metas</em></div>
        </article>
        <article className="reference-metric">
          <span className="reference-metric-icon expense-tone"><CreditCard size={22}/></span>
          <div><small>Despesas</small><strong>{privacy?'••••••':'R$ 1.120,90'}</strong><em className="negative-meta">+8,3%</em></div>
        </article>
      </div>
      <article className="surface-card reference-chart-card">
        <div className="reference-card-heading"><div><h2>Eficiência financeira</h2><p>Seu histórico ao longo do ano</p></div><span className="chart-balance">R$ 4.850,75</span></div>
        <div className="reference-chart"><ResponsiveContainer width="100%" height="100%"><AreaChart data={flow} margin={{top:10,right:12,left:-19,bottom:0}}><defs><linearGradient id="referenceLineFill" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stopColor="#7D43F0" stopOpacity={.22}/><stop offset="100%" stopColor="#7D43F0" stopOpacity={0}/></linearGradient></defs><CartesianGrid stroke="#EEE8F8" strokeDasharray="3 5" vertical={false}/><XAxis dataKey="month" axisLine={false} tickLine={false} tick={{fill:'#6E6485',fontSize:9}}/><YAxis axisLine={false} tickLine={false} tick={{fill:'#6E6485',fontSize:9}} tickFormatter={v=>`R$ ${(v/1000).toFixed(0)}.000`}/><Tooltip formatter={v=>money(Number(v))} contentStyle={{border:'1px solid #E9E0F7',borderRadius:10,fontSize:10}}/><Area type="monotone" dataKey="income" name="Saldo" stroke="#7138E7" strokeWidth={2.5} fill="url(#referenceLineFill)" activeDot={{r:4,fill:'#7138E7'}}/></AreaChart></ResponsiveContainer></div>
      </article>
    </section>

    <section className="surface-card reference-transactions">
      <div className="reference-card-heading"><div><h2>Transações</h2><p>Movimentações recentes</p></div><button className="reference-add" onClick={()=>goPage('Transações')}><Plus size={13}/> Nova transação</button></div>
      <div className="reference-filters">{(['Todas','Receita','Despesa'] as const).map(item=><button key={item} className={kindFilter===item?'active':''} onClick={()=>setKindFilter(item==='Receita'?'Receita':item==='Despesa'?'Despesa':'Todas')}>{item==='Receita'?'Receitas':item==='Despesa'?'Despesas':item}</button>)}</div>
      <div className="reference-transaction-list">{visibleTransactions.slice(0,4).map(item=><TransactionRow key={item.id} item={item}/>)}</div>
      <button className="reference-see-all" onClick={goTransactions}>Ver todas as transações</button>
    </section>

    <section className="surface-card reference-goals">
      <div className="reference-card-heading"><div><h2>Metas Financeiras</h2><p>Seus objetivos em andamento</p></div><button className="reference-text-link" onClick={goGoals}>Ver todas</button></div>
      <div className="featured-goal reference-featured-goal"><div className="large-ring"><div><b>70%</b></div></div><div><strong>Viagem de férias</strong><span>R$ 3.500,00 / R$ 5.000,00</span></div><div className="trip-thumbnail"><span>✦</span></div></div>
      <h3 className="reference-subheading">Minhas Metas</h3>
      <div className="reference-mini-goals">{goals.slice(1,3).map(goal=><MiniGoal key={goal.id} goal={goal}/>)}</div>
      <button className="reference-see-all" onClick={goGoals}>Gerenciar metas</button>
    </section>

    <section className="reference-bottom-panels">
      <article className="surface-card reference-bottom-card reports-mini">
        <div className="reference-card-heading"><div className="bottom-panel-title"><FileChartColumnIncreasing size={18}/><h2>Relatórios</h2></div><button className="reference-text-link" onClick={()=>goPage('Relatórios')}>Ver todos</button></div>
        <div className="reports-mini-content"><div className="mini-bars">{[28,48,78,53,88].map((h,i)=><span key={i} style={{height:`${h}%`}}/> )}</div><div className="reports-mini-values"><div><small>Receitas</small><strong>R$ 18.720,00</strong></div><div><small>Despesas</small><strong>R$ 13.320,00</strong></div><div><small>Saldo do período</small><strong className="highlight-value">R$ 5.400,00</strong></div></div></div>
      </article>

      <article className="surface-card reference-bottom-card planning-mini">
        <div className="reference-card-heading"><div className="bottom-panel-title"><CalendarDays size={18}/><h2>Planejamento Financeiro</h2></div></div>
        <p>Organize seus gastos por categoria.</p>
        <div className="budget-mini-list">{[{label:'Alimentação',value:30},{label:'Moradia',value:25},{label:'Transporte',value:15},{label:'Lazer',value:10}].map((item,i)=><div key={item.label}><span className={`budget-category-icon tone-${i}`}>{['●','⌂','↗','◆'][i]}</span><b>{item.label}</b><div className="budget-mini-track"><i style={{width:`${item.value*2.5}%`}}/></div><strong>{item.value}%</strong></div>)}</div>
        <button className="reference-see-all" onClick={()=>goPage('Planejamento')}>Ver planejamento</button>
      </article>

      <article className="surface-card reference-bottom-card settings-mini">
        <div className="reference-card-heading"><div className="bottom-panel-title"><Settings size={18}/><h2>Configurações</h2></div></div>
        <p>Personalize sua experiência no CR3S1A.</p>
        <button onClick={()=>goPage('Configurações')}><Bell size={15}/><span>Notificações</span><i className="setting-switch on"/></button>
        <button onClick={()=>goPage('Configurações')}><Sparkles size={15}/><span>Personalização</span><i className="setting-switch"/></button>
        <button onClick={()=>goPage('Configurações')}><ShieldCheck size={15}/><span>Segurança</span><ChevronDown size={14}/></button>
        <button className="reference-see-all" onClick={()=>goPage('Configurações')}>Abrir configurações</button>
      </article>


    </section>
  </div>;
}

function MiniGoal({goal}:{goal:GoalItem}){
  const Icon=goal.icon;const progress=Math.min(goal.current/goal.target,1);
  return <div className="mini-goal-row"><span className={`mini-goal-icon ${goal.tone}`}><Icon size={15}/></span><div><strong>{goal.title}</strong><small>{money(goal.current)} de {money(goal.target)}</small><div className="mini-goal-track"><i style={{width:`${progress*100}%`}}/></div></div><b>{Math.round(progress*100)}%</b></div>;
}

function TransactionRow({item}:{item:Transaction}){
  const Icon=item.icon;const income=item.kind==='Receita';
  return <div className="transaction-row"><span className={`transaction-icon ${income?'income':'expense'}`}><Icon size={17}/></span><div className="transaction-description"><b>{item.title}</b><small>{item.category}</small></div><span className="transaction-date">{item.date}</span><strong className={`transaction-value ${income?'income':'expense'}`}>{income?'+':'−'} {money(item.amount)}</strong></div>;
}

function TransactionsPage({transactions,query,setQuery,filter,setFilter}:{transactions:Transaction[];query:string;setQuery:(v:string)=>void;filter:'Todas'|Kind;setFilter:(v:'Todas'|Kind)=>void}){
  const income=transactions.filter(t=>t.kind==='Receita').reduce((s,t)=>s+t.amount,0);const expense=transactions.filter(t=>t.kind==='Despesa').reduce((s,t)=>s+t.amount,0);
  return <div className="page-stack"><div className="mini-kpis"><MetricCard title="Receitas no período" value={money(income)} icon={Wallet} tone="green"/><MetricCard title="Despesas no período" value={money(expense)} icon={CreditCard} tone="peach"/><MetricCard title="Movimentações" value={String(transactions.length).padStart(2,'0')} icon={Activity} tone="violet"/></div><section className="surface-card page-table"><div className="table-heading"><div><h2>Histórico de transações</h2><p>Pesquise e filtre suas movimentações.</p></div><div className="table-tools"><label className="search-box"><Search size={15}/><input value={query} onChange={e=>setQuery(e.target.value)} placeholder="Buscar transação"/></label><button className="filter-action"><Filter size={15}/> Filtros</button></div></div><div className="filter-pills">{(['Todas','Receita','Despesa'] as const).map(v=><button key={v} className={filter===v?'selected':''} onClick={()=>setFilter(v)}>{v}</button>)}</div><div className="transaction-list full-list">{transactions.map(item=><TransactionRow key={item.id} item={item}/>) }{transactions.length===0&&<div className="empty-table"><img src="/assets/empty-wallet.svg" alt=""/><b>Nenhuma transação encontrada</b><span>Experimente mudar os filtros da busca.</span></div>}</div><div className="table-footer">Mostrando {transactions.length} movimentações <span>Dados demonstrativos</span></div></section></div>;
}

function MetricCard({title,value,icon:Icon,tone}:{title:string;value:string;icon:LucideIcon;tone:string}){
  return <article className="surface-card metric-card"><div><span>{title}</span><i className={tone}><Icon size={17}/></i></div><strong>{value}</strong><small>Resumo demonstrativo</small></article>;
}

function GoalsPage({goals,onNew}:{goals:GoalItem[];onNew:()=>void}){
  const saved=goals.reduce((s,g)=>s+g.current,0);const target=goals.reduce((s,g)=>s+g.target,0);
  return <div className="page-stack"><section className="goals-hero"><div><span>SEU PRÓXIMO PASSO</span><h2>Todo grande sonho começa com um plano.</h2><p>Acompanhe cada conquista e mantenha o foco no que importa.</p><button onClick={onNew}><Plus size={15}/> Criar nova meta</button></div><div className="goals-total"><div><b>{target?Math.round(saved/target*100):0}%</b></div><small>do total planejado</small></div><i className="hero-orb orb-a"/><i className="hero-orb orb-b"/></section><div className="section-title"><div><h2>Minhas metas</h2><p>Você tem {goals.length} objetivos em andamento.</p></div><span>Acompanhamento pessoal</span></div><section className="goal-cards">{goals.map(goal=><GoalCard key={goal.id} goal={goal}/>)}<button className="add-goal-card" onClick={onNew}><i><Plus size={20}/></i><b>Adicionar nova meta</b><small>Defina o próximo objetivo da sua jornada.</small></button></section></div>;
}

function GoalCard({goal}:{goal:GoalItem}){
  const Icon=goal.icon;const progress=Math.min(goal.current/goal.target,1);
  return <article className="surface-card goal-card"><div className="goal-card-heading"><i className={goal.tone}><Icon size={19}/></i><button className="quiet-icon"><MoreHorizontal size={18}/></button></div><h3>{goal.title}</h3><p>Meta financeira</p><div className="goal-card-amount"><b>{money(goal.current)}</b><span>de {money(goal.target)}</span></div><div className="goal-card-progress"><i style={{width:`${progress*100}%`}}/></div><div className="goal-card-footer"><span>{Math.round(progress*100)}% concluído</span><small>Faltam {money(Math.max(goal.target-goal.current,0))}</small></div></article>;
}

function ReportsPage({totals}:{totals:Record<Kind,number>}){
  return <div className="page-stack"><div className="mini-kpis"><MetricCard title="Receitas totais" value={money(totals.Receita)} icon={Activity} tone="green"/><MetricCard title="Despesas totais" value={money(totals.Despesa)} icon={CreditCard} tone="peach"/><MetricCard title="Saldo líquido" value={money(totals.Receita-totals.Despesa)} icon={Wallet} tone="violet"/></div><div className="reports-layout"><article className="surface-card report-chart-panel"><div className="panel-heading"><div><h2>Visão financeira</h2><p>Comparativo anual de receitas e despesas.</p></div><button className="period-select">2026 <ChevronDown size={13}/></button></div><div className="report-chart"><ResponsiveContainer width="100%" height="100%"><AreaChart data={flow} margin={{top:15,right:12,left:-15,bottom:0}}><defs><linearGradient id="rIncome" x1="0" y1="0" x2="0" y2="1"><stop offset="0%" stopColor="#7543E8" stopOpacity={.25}/><stop offset="100%" stopColor="#7543E8" stopOpacity={0}/></linearGradient></defs><CartesianGrid stroke="#F0EBF7" strokeDasharray="3 5" vertical={false}/><XAxis dataKey="month" axisLine={false} tickLine={false}/><YAxis axisLine={false} tickLine={false}/><Tooltip formatter={v=>money(Number(v))}/><Area dataKey="income" name="Receitas" type="monotone" stroke="#7543E8" fill="url(#rIncome)"/><Area dataKey="expenses" name="Despesas" type="monotone" stroke="#EF9D78" fill="#EF9D7820"/></AreaChart></ResponsiveContainer></div></article><article className="surface-card category-card"><div className="panel-heading"><div><h2>Despesas por categoria</h2><p>Distribuição dos seus gastos.</p></div></div><div className="donut-wrap"><ResponsiveContainer width="100%" height="100%"><PieChart><Pie data={categoryData} dataKey="value" nameKey="name" innerRadius={54} outerRadius={76} paddingAngle={4} stroke="none">{categoryData.map(d=><Cell key={d.name} fill={d.fill}/>)}</Pie><Tooltip formatter={v=>`${v}%`}/></PieChart></ResponsiveContainer><div className="donut-label"><b>100%</b><small>Total</small></div></div><div className="category-legend">{categoryData.map(d=><div key={d.name}><span><i style={{background:d.fill}}/>{d.name}</span><b>{d.value}%</b></div>)}</div></article></div></div>;
}

function PlanningPage({totals}:{totals:Record<Kind,number>}){
  const budget=5000;const spent=totals.Despesa;const pct=Math.min(spent/budget,1);
  return <div className="page-stack"><section className="planning-hero"><div><span>PLANEJAMENTO DE DEZEMBRO</span><h2>Seu dinheiro com direção.</h2><p>Um bom planejamento deixa seus objetivos mais próximos.</p></div><button><CalendarDays size={16}/> Dezembro 2026 <ChevronDown size={13}/></button></section><div className="planning-grid"><article className="surface-card budget-card"><div className="panel-heading"><div><h2>Orçamento mensal</h2><p>Acompanhe seu limite de gastos.</p></div><span className="budget-tag">Dentro do planejado</span></div><div className="budget-total"><b>{money(spent)}</b><span>de {money(budget)}</span></div><div className="budget-bar"><i style={{width:`${pct*100}%`}}/></div><div className="budget-foot"><span>{Math.round(pct*100)}% utilizado</span><b>{money(Math.max(budget-spent,0))} disponíveis</b></div><div className="goal-separator"/><div className="budget-categories">{categoryData.map(d=><div key={d.name}><span><i style={{background:d.fill}}/>{d.name}</span><div><i style={{background:d.fill,width:`${d.value}%`}}/></div><b>{d.value}%</b></div>)}</div></article><article className="surface-card planning-tip"><i><Sparkles size={20}/></i><span>DICA CR3S1A</span><h2>Pequenas escolhas fazem diferença.</h2><p>Revise suas categorias semanalmente e ajuste o orçamento conforme suas prioridades.</p><div><ShieldCheck size={15}/> Planejamento consciente</div></article></div></div>;
}

function SettingsPage({notify}:{notify:(s:string)=>void}){
  return <div className="settings-layout"><section className="surface-card profile-card"><div className="profile-photo">EY</div><h2>Eric Yuji Ikeda</h2><p>eric.yuji@email.com</p><span>PLANO FREE</span><button onClick={()=>notify('Edição de perfil será conectada à API.')}>Editar perfil</button></section><section className="settings-list"><SettingsRow icon={LockKeyhole} title="Segurança e privacidade" subtitle="Proteção da conta e dados pessoais" onClick={()=>notify('Segurança será integrada à autenticação.')}/><SettingsRow icon={Bell} title="Notificações" subtitle="Alertas de movimentações e metas" onClick={()=>notify('Preferências de notificação em breve.')}/><SettingsRow icon={CreditCard} title="Plano e assinatura" subtitle="Gerencie seu plano CR3S1A" onClick={()=>notify('Billing ainda não está conectado.')}/><SettingsRow icon={CircleHelp} title="Ajuda e suporte" subtitle="Encontre respostas e fale com a equipe" onClick={()=>notify('Central de ajuda em preparação.')}/></section></div>;
}

function SettingsRow({icon:Icon,title,subtitle,onClick}:{icon:LucideIcon;title:string;subtitle:string;onClick:()=>void}){
  return <button className="surface-card settings-row" onClick={onClick}><i><Icon size={19}/></i><span><b>{title}</b><small>{subtitle}</small></span></button>;
}

function PlansPage({onChoose}:{onChoose:()=>void}){
  const [plans,setPlans]=useState<PlanDto[]>([]);
  const [loading,setLoading]=useState(true);
  const [error,setError]=useState<string|null>(null);
  const [annual,setAnnual]=useState(false);
  const [reload,setReload]=useState(0);

  useEffect(()=>{
    const controller=new AbortController();
    setLoading(true);
    setError(null);
    fetch(`${API_BASE_URL}/plans`,{signal:controller.signal})
      .then(async response=>{
        if(!response.ok) throw new Error(`Não foi possível carregar os planos (HTTP ${response.status}).`);
        return response.json() as Promise<{plans:PlanDto[]}>;
      })
      .then(payload=>{
        if(!Array.isArray(payload.plans)) throw new Error('A API retornou uma resposta inesperada.');
        setPlans(payload.plans);
      })
      .catch(reason=>{
        if(reason instanceof Error && reason.name==='AbortError') return;
        setError(reason instanceof Error ? reason.message : 'Não foi possível carregar os planos.');
      })
      .finally(()=>{
        if(!controller.signal.aborted) setLoading(false);
      });
    return ()=>controller.abort();
  },[reload]);

  if(loading) return <section className="plans-state"><span className="plans-spinner"/><strong>Carregando planos...</strong><p>Consultando o catálogo no Neon.</p></section>;
  if(error) return <section className="plans-state plans-error"><strong>Não foi possível carregar o catálogo</strong><p>{error}</p><button className="button-primary" onClick={()=>setReload(value=>value+1)}>Tentar novamente</button></section>;
  if(plans.length===0) return <section className="plans-state"><strong>Nenhum plano disponível</strong><p>Não há planos ativos cadastrados no momento.</p></section>;

  return <div className="plans-page">
    <div className="plans-billing-switch" role="group" aria-label="Periodicidade de cobrança">
      <button className={!annual?'selected':''} onClick={()=>setAnnual(false)}>Mensal</button>
      <button className={annual?'selected':''} onClick={()=>setAnnual(true)}>Anual <span>20% OFF</span></button>
    </div>
    <section className="plans-grid">{plans.map(plan=>{
      const Icon=plan.code==='PREMIUM'?Crown:plan.code==='PRO'?Zap:Wallet;
      const price=annual?plan.annualPrice:plan.monthlyPrice;
      const period=plan.monthlyPrice===0?'para sempre':annual?'/ano':'/mês';
      const buttonLabel=plan.code==='FREE'?'Plano gratuito':`Escolher ${plan.name}`;
      const features=Array.isArray(plan.features)?plan.features:[];
      return <article key={plan.id} className={`plan-card ${plan.code==='PRO'?'popular':''}`}>
        {plan.code==='PRO'&&<span className="popular-label">MAIS POPULAR</span>}
        <i className={plan.code.toLowerCase()}><Icon size={22}/></i>
        <h2>{plan.name}</h2>
        <p>{plan.description}</p>
        <div className="plan-price"><b>{price===0?'Grátis':planMoney(price,plan.currency)}</b><span>{period}</span></div>
        {annual&&plan.monthlyPrice>0&&<small className="annual-equivalent">{planMoney(price/12,plan.currency)} por mês no plano anual</small>}
        <button className={plan.code==='FREE'?'current-plan':'button-primary'} onClick={onChoose}>{buttonLabel}</button>
        <div className="goal-separator"/>
        <small>O QUE ESTÁ INCLUÍDO</small>
        <ul>{features.map(feature=><li key={feature}><Check size={14}/>{feature}</li>)}</ul>
      </article>;
    })}</section>
    <p className="plans-billing-note">Os valores e benefícios vêm do catálogo do Neon. A contratação será liberada quando login e gateway de pagamento estiverem integrados.</p>
  </div>;
}

export default App;
