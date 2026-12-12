# Identidade visual — CR3S1A

## Conceito

O CR3S1A combina clareza financeira com uma linguagem visual contemporânea. A marca deve transmitir organização, confiança e evolução sem parecer um sistema bancário pesado.

A direção visual usa roxo e lavanda, superfícies claras, gradientes discretos, cartões de cantos arredondados e ilustrações financeiras leves.

## Paleta

| Token | Cor | Uso |
| --- | --- | --- |
| Primary | `#6A3DFF` | Ações principais, links e destaques |
| Secondary | `#8B5CF6` | Gradientes, elementos secundários |
| Accent | `#A78BFA` | Ícones, estados suaves e ilustrações |
| Background | `#EDE9FE` | Fundos lavanda e áreas de apoio |
| Surface | `#F8FAFC` | Cartões e superfícies claras |
| Text | `#0F172A` | Texto de alto contraste |
| Success | `#259B74` | Receitas e resultados positivos |
| Warning | `#E49A67` | Despesas e avisos moderados |

## Regras de interface

### Web

- React + TypeScript.
- Fundo claro com detalhes lavanda e áreas de brilho suave.
- Sidebar lateral em desktop e menu recolhível em telas menores.
- Cartões com cantos arredondados, bordas finas e sombras discretas.
- Gráficos com roxo para receitas e tom quente para despesas.
- Tipografia Manrope nos títulos e DM Sans nos textos de interface.

### Mobile

- Flutter com Material 3.
- Navegação inferior para Início, Transações, Metas, Relatórios e Perfil.
- Superfícies claras e componentes com toque confortável.
- Card de saldo em gradiente roxo.
- Formulário de nova transação em bottom sheet.

## Assets disponíveis

Arquivos SVG mantidos em `apps/web/public/assets/`:

- `cr3s1a-mark.svg` — símbolo da marca.
- `dashboard-glow.svg` — fundo abstrato suave para telas web.
- `mobile-glow.svg` — fundo abstrato para composições mobile e onboarding.
- `texture-grid.svg` — textura sutil.
- `empty-wallet.svg` — ilustração de carteira para estados vazios.

## Direção de uso

Evite aplicar todos os gradientes em uma mesma tela. Use a cor primária em ações prioritárias e mantenha grandes áreas de leitura em superfícies claras. Receitas e despesas precisam de sinais visuais diferentes, sem depender somente da cor: mantenha rótulos e sinais de +/−.

Os dados que aparecem nas telas atuais são fictícios e servem apenas para demonstração visual. A identidade visual não implica que autenticação, pagamentos ou persistência já estejam ativos.
