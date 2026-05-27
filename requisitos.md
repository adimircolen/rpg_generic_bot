# Levantamento de Requisitos — API Backend para Organização de One-shots de D&D em Comunidades Discord

**Versão:** 1.0  
**Produto:** API backend para gestão de comunidade RPG, personagens, sessões, recompensas e progressão  
**Sistema de jogo-alvo:** Dungeons & Dragons 5E / compatível com quinta edição  
**Canal principal de operação:** Discord  
**Público-alvo:** comunidades de RPG que organizam one-shots, guildas de aventureiros, servidores com múltiplos mestres e jogadores

---

## 1. Visão Geral

A API tem como objetivo centralizar a organização de jogos de RPG de mesa em servidores Discord de comunidade, especialmente no formato de **one-shots** de Dungeons & Dragons.

O sistema deve permitir que jogadores cadastrem seus personagens, participem de sessões, recebam recompensas de XP e ouro, acompanhem a evolução de nível e consultem o histórico de participação do personagem dentro da comunidade.

A comunidade deve conseguir configurar regras próprias de progressão, faixas de recompensa por nível, permissões administrativas, regras de inscrição em sessões e critérios para concessão de recompensas.

---

## 2. Objetivos do Produto

### 2.1 Objetivo Principal

Criar uma API backend que sirva como núcleo de dados e regras de negócio para uma aplicação integrada ao Discord, permitindo organizar sessões de RPG, controlar personagens, registrar recompensas e manter histórico confiável de evolução dos personagens.

### 2.2 Objetivos Secundários

- Reduzir controle manual de XP, ouro e participação em sessões.
- Evitar perda de histórico de personagens, recompensas e missões.
- Permitir que diferentes comunidades configurem suas próprias regras.
- Facilitar a atuação de mestres, moderadores e administradores.
- Permitir evolução futura para bot Discord, painel web, relatórios, auditoria e consulta por IA/RAG.
- Garantir rastreabilidade das recompensas concedidas aos personagens.
- Evitar inconsistências como personagem recebendo recompensa duplicada pela mesma sessão.

---

## 3. Escopo do Sistema

### 3.1 Dentro do Escopo

A primeira versão da API deve contemplar:

- Gestão de comunidades Discord.
- Gestão de usuários vinculados ao Discord.
- Gestão de personagens de D&D.
- Cadastro de espécie, classe, subclasse e background.
- Cadastro e configuração de sessões de jogo.
- Inscrição de personagens em sessões.
- Registro de participação.
- Registro de recompensas de XP e ouro.
- Cálculo de nível do personagem baseado em XP.
- Configuração de faixas de recompensa por nível.
- Configuração de progressão de XP por comunidade.
- Histórico de eventos do personagem.
- Perfis de permissão: jogador, mestre, moderador e administrador.
- Auditoria mínima de alterações sensíveis.

### 3.2 Fora do Escopo Inicial

A primeira versão não deve tentar implementar uma ficha completa de D&D com todas as regras oficiais. Também não deve automatizar combate, magias, inventário detalhado ou criação completa de personagem com todas as escolhas mecânicas.

Ficam como evolução futura:

- Ficha completa de personagem.
- Inventário de itens mágicos e mundanos.
- Mercado interno entre personagens.
- Controle de downtime.
- Relatórios narrativos de sessão.
- Espólio formalizado por missão.
- Consulta semântica com IA sobre histórico da comunidade.
- Integração com Foundry VTT.
- Integração com D&D Beyond.
- Geração automática de convites e embeds avançados no Discord.
- Sistema de aprovação/revisão de personagens.
- Sistema de ranks de guilda.
- Sistema de reputação/facções.
- Controle de morte, aposentadoria e legado de personagens.

---

## 4. Premissas de Negócio

1. Uma comunidade representa um servidor Discord.
2. Um usuário Discord pode participar de uma ou mais comunidades.
3. Cada usuário deve possuir pelo menos um personagem para participar das sessões.
4. Um usuário pode ter múltiplos personagens.
5. Um personagem pertence a um único usuário.
6. Uma sessão de jogo representa uma one-shot, aventura curta ou missão organizada pela comunidade.
7. Uma sessão pode ter um mestre principal e, opcionalmente, auxiliares.
8. Um personagem pode participar de várias sessões ao longo do tempo.
9. Uma sessão pode conceder recompensas em XP e ouro.
10. Cada personagem participante pode receber recompensas diferentes, se a comunidade permitir.
11. A progressão de nível deve ser configurável por comunidade.
12. O nível máximo padrão é 20.
13. A comunidade pode definir faixas de recompensa diferentes por nível.
14. A comunidade pode definir regras próprias de recompensa, bonus de XP e ou ouro por sessão.
15. A comunidade pode definir que sessões acima de uma duração padrão concedem bônus em ouro, não necessariamente XP.
16. Toda concessão de XP ou ouro deve gerar um registro histórico.
17. Um personagem não deve receber recompensa duplicada pela mesma sessão sem ação administrativa explícita.
18. A API deve permitir auditoria de quem concedeu, editou ou removeu uma recompensa.
19. O resitro de relatorio de sessão é opcional sendo possivel configurar pela comunidade.

---

## 5. Perfis de Usuário

### 5.1 Jogador

Pessoa que participa das sessões com um ou mais personagens.

Responsabilidades:

- Cadastrar personagem.
- Consultar seus personagens.
- Inscrever personagem em sessões.
- Acompanhar XP, ouro e nível.
- Consultar histórico de recompensas.
- Solicitar correção ao mestre/moderação, quando necessário.

### 5.2 Mestre

Pessoa que conduz uma sessão de jogo.

Responsabilidades:

- Criar sessões.
- Definir data, horário, vagas e nível recomendado.
- Aprovar ou confirmar participantes.
- Registrar presença.
- Conceder recompensas ao final da sessão.
- Encerrar sessão.

### 5.3 Moderador

Pessoa responsável por apoiar a operação da comunidade.

Responsabilidades:

- Revisar personagens.
- Corrigir dados de sessão.
- Ajustar recompensas com justificativa.
- Resolver conflitos.
- Aplicar regras da comunidade.

### 5.4 Administrador da Comunidade

Pessoa responsável por configurar regras globais da comunidade.

Responsabilidades:

- Configurar progressão de XP.
- Configurar faixas de recompensa.
- Configurar permissões.
- Gerenciar mestres e moderadores.
- Definir regras de inscrição.
- Definir política de evolução de personagem.

### 5.5 Sistema/Bot

Aplicação automatizada que consome a API.

Responsabilidades:

- Receber comandos do Discord.
- Enviar dados para a API.
- Exibir respostas em canais.
- Notificar jogadores.
- Publicar sessões.
- Informar recompensas e evolução.

---

## 6. Glossário de Domínio

| Termo | Definição |
|---|---|
| Comunidade | Representa um servidor Discord com regras próprias. |
| Usuário Discord | Conta de uma pessoa no Discord. |
| Jogador | Usuário que possui personagens e participa de sessões. |
| Personagem | Entidade jogável de D&D pertencente a um usuário. |
| Mestre | Usuário responsável por conduzir uma sessão. |
| Sessão | Evento de jogo, normalmente uma one-shot. |
| Missão | Nome narrativo ou operacional de uma sessão/aventura. |
| XP | Pontos de experiência usados para progressão de nível. |
| Ouro | Recompensa monetária do personagem. |
| Nível | Grau de evolução do personagem, de 1 a 20 por padrão. |
| Espécie | Escolha de origem do personagem, como humano, elfo, anão etc. |
| Classe | Arquétipo principal do personagem, como guerreiro, mago, ladino etc. |
| Subclasse | Especialização de uma classe. |
| Background | Histórico/origem narrativa e mecânica do personagem. |
| Recompensa | Concessão de XP, ouro ou outros benefícios após sessão. |
| Faixa de recompensa | Configuração de XP/ouro esperado por nível ou tier. |
| Progressão | Tabela que define XP necessário para cada nível. |
| Auditoria | Registro de alterações relevantes no sistema. |
| Inscrição | Demonstração de interesse de um personagem em participar de uma sessão. |
| Participação | Confirmação de que o personagem efetivamente jogou a sessão. |

---

## 7. Modelo de Domínio — Entidades Principais

### 7.1 Community

Representa um servidor Discord.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| discord_guild_id | String | Sim | ID do servidor Discord. Deve ser único. |
| name | String | Sim | Nome da comunidade. |
| default_timezone | String | Sim | Exemplo: America/Sao_Paulo. |
| max_character_level | Integer | Sim | Padrão: 20. |
| xp_policy | Enum | Sim | Exemplo: `standard`, `custom`, `milestone`. |
| reward_policy | Enum | Sim | Exemplo: `fixed_by_level`, `manual`, `hybrid`. |
| is_active | Boolean | Sim | Indica se a comunidade está ativa. |
| created_at | DateTime | Sim | Data de criação. |
| updated_at | DateTime | Sim | Última alteração. |

---

### 7.2 User

Representa uma pessoa usuária da aplicação.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| discord_user_id | String | Sim | ID global do usuário no Discord. |
| username | String | Não | Nome atual no Discord. |
| display_name | String | Não | Apelido na comunidade. |
| email | String | Não | Opcional, se houver painel web. |
| created_at | DateTime | Sim | Data de criação. |
| updated_at | DateTime | Sim | Última alteração. |

---

### 7.3 CommunityMember

Representa o vínculo entre usuário e comunidade.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Sim | Comunidade. |
| user_id | UUID | Sim | Usuário. |
| role | Enum | Sim | `player`, `dm`, `moderator`, `admin`. |
| is_active | Boolean | Sim | Participação ativa na comunidade. |
| joined_at | DateTime | Não | Data de entrada. |
| created_at | DateTime | Sim | Data de criação. |
| updated_at | DateTime | Sim | Última alteração. |

Regras:

- O mesmo usuário pode ter papéis diferentes em comunidades diferentes.
- Um usuário pode ser jogador e mestre na mesma comunidade, se a política permitir.
- A API pode evoluir para permitir múltiplos papéis por membro.

---

### 7.4 Character

Representa um personagem jogável.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Sim | Comunidade onde o personagem existe. |
| user_id | UUID | Sim | Dono do personagem. |
| name | String | Sim | Nome do personagem. |
| species_id | UUID | Sim | Espécie escolhida. |
| background_id | UUID | Sim | Background escolhido. |
| current_level | Integer | Sim | Pode ser calculado a partir do XP, mas armazenado para performance/auditoria. |
| current_xp | Integer | Sim | XP total atual. |
| current_gold | Decimal | Sim | Ouro atual. |
| status | Enum | Sim | `draft`, `pending_review`, `active`, `inactive`, `dead`, `retired`, `blocked`. |
| notes | Text | Não | Observações públicas ou administrativas. |
| created_at | DateTime | Sim | Data de criação. |
| updated_at | DateTime | Sim | Última alteração. |

Regras:

- O personagem deve iniciar no nível configurado pela comunidade, normalmente nível 1.
- O personagem não pode ultrapassar o nível máximo definido pela comunidade.
- O nível pode ser recalculado sempre que o XP mudar.
- A comunidade pode exigir aprovação antes de permitir participação em sessões.
- O personagem pode ser marcado como morto, aposentado ou inativo.

---

### 7.5 CharacterClassProgression

Representa a progressão de classes de um personagem, permitindo multiclasse.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| character_id | UUID | Sim | Personagem. |
| class_id | UUID | Sim | Classe. |
| subclass_id | UUID | Não | Subclasse, quando aplicável. |
| level | Integer | Sim | Nível naquela classe. |
| created_at | DateTime | Sim | Data de criação. |
| updated_at | DateTime | Sim | Última alteração. |

Regras:

- A soma dos níveis de classe deve ser igual ao nível total do personagem.
- A API deve permitir personagem monoc classe ou multiclasse.
- A validação detalhada de pré-requisitos de multiclasse pode ficar fora do MVP.
- O nome técnico recomendado para a entidade de classe é `GameClass`, evitando conflito com palavras reservadas em linguagens como Ruby, Python, JavaScript/TypeScript e outras.

---

### 7.6 Species

Representa uma espécie jogável.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Não | Nulo para catálogo global; preenchido para customizações locais. |
| name | String | Sim | Nome da espécie. |
| source | String | Não | SRD, livro autorizado, homebrew etc. |
| is_playable | Boolean | Sim | Indica se pode ser usada. |
| is_active | Boolean | Sim | Indica se está disponível. |

---

### 7.7 GameClass

Representa uma classe jogável.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Não | Nulo para catálogo global; preenchido para customizações locais. |
| name | String | Sim | Nome da classe. |
| source | String | Não | SRD, livro autorizado, homebrew etc. |
| is_playable | Boolean | Sim | Indica se pode ser usada. |
| is_active | Boolean | Sim | Indica se está disponível. |

---

### 7.8 Subclass

Representa uma subclasse.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| class_id | UUID | Sim | Classe associada. |
| name | String | Sim | Nome da subclasse. |
| source | String | Não | Origem da regra. |
| is_active | Boolean | Sim | Disponibilidade. |

---

### 7.9 Background

Representa o background do personagem.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Não | Nulo para catálogo global; preenchido para customizações locais. |
| name | String | Sim | Nome do background. |
| source | String | Não | Origem da regra. |
| is_active | Boolean | Sim | Disponibilidade. |

---

### 7.10 GameSession

Representa uma sessão de jogo, one-shot ou missão.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Sim | Comunidade. |
| title | String | Sim | Título da sessão. |
| code | String | Não | Código curto da missão/sessão. |
| description | Text | Não | Descrição narrativa ou operacional. |
| dm_user_id | UUID | Sim | Mestre responsável. |
| scheduled_start_at | DateTime | Sim | Data e horário planejados. |
| scheduled_end_at | DateTime | Não | Término previsto. |
| actual_start_at | DateTime | Não | Início real. |
| actual_end_at | DateTime | Não | Fim real. |
| min_level | Integer | Não | Nível mínimo recomendado/permitido. |
| max_level | Integer | Não | Nível máximo recomendado/permitido. |
| min_players | Integer | Não | Mínimo de jogadores. |
| max_players | Integer | Sim | Máximo de jogadores. |
| status | Enum | Sim | Ver lista de status abaixo. |
| reward_status | Enum | Sim | `not_defined`, `draft`, `granted`, `cancelled`. |
| location | String | Não | Canal, Foundry, mesa física etc. |
| created_at | DateTime | Sim | Data de criação. |
| updated_at | DateTime | Sim | Última alteração. |

Status sugeridos:

| Status | Significado |
|---|---|
| draft | Sessão criada, mas ainda não publicada. |
| published | Sessão aberta para inscrição. |
| recruiting | Sessão recebendo interessados. |
| confirmed | Participantes confirmados. |
| in_progress | Sessão em andamento. |
| completed | Sessão concluída. |
| cancelled | Sessão cancelada. |
| archived | Sessão arquivada. |

Regras:

- Somente mestre, moderador ou administrador pode criar sessão.
- Uma sessão concluída não deve ser alterada livremente.
- Alterações em sessão concluída devem gerar auditoria.
- Uma sessão cancelada não deve conceder recompensa, salvo ação administrativa explícita.

---

### 7.11 SessionApplication

Representa a inscrição ou interesse de um personagem em uma sessão.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| session_id | UUID | Sim | Sessão. |
| character_id | UUID | Sim | Personagem inscrito. |
| user_id | UUID | Sim | Dono do personagem, redundante para consulta e auditoria. |
| status | Enum | Sim | `interested`, `invited`, `confirmed`, `waitlisted`, `declined`, `cancelled`, `removed`. |
| applied_at | DateTime | Sim | Data de inscrição. |
| confirmed_at | DateTime | Não | Data de confirmação. |
| notes | Text | Não | Observações. |

Regras:

- Um mesmo usuário não pode participar da mesma sessão com mais de um personagem, salvo configuração explícita da comunidade.
- Um mesmo personagem não pode ter duas inscrições ativas na mesma sessão.
- A comunidade pode permitir lista de espera.
- A comunidade pode priorizar jogadores há mais tempo sem jogar.
- O status de inscrição deve ser separado do status de participação real.

---

### 7.12 SessionParticipant

Representa o personagem que efetivamente participou da sessão.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| session_id | UUID | Sim | Sessão. |
| character_id | UUID | Sim | Personagem. |
| user_id | UUID | Sim | Dono do personagem. |
| attendance_status | Enum | Sim | `present`, `absent`, `partial`, `excused`. |
| joined_at | DateTime | Não | Horário de entrada, se controlado. |
| left_at | DateTime | Não | Horário de saída, se controlado. |
| notes | Text | Não | Observação do mestre. |

Regras:

- Somente participantes com presença elegível devem receber recompensa automática.
- O mestre pode marcar presença parcial.
- A comunidade deve configurar se presença parcial recebe recompensa integral, parcial ou nenhuma recompensa.
- O participante deve ser derivado de uma inscrição confirmada ou adicionado manualmente por mestre/moderação.

---

### 7.13 Reward

Representa uma recompensa concedida por sessão a um personagem.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Sim | Comunidade. |
| session_id | UUID | Sim | Sessão que originou a recompensa. |
| character_id | UUID | Sim | Personagem recompensado. |
| xp_amount | Integer | Sim | XP concedido. |
| gold_amount | Decimal | Sim | Ouro concedido. |
| reason | String | Não | Motivo resumido. |
| notes | Text | Não | Detalhes. |
| granted_by_user_id | UUID | Sim | Usuário que concedeu. |
| granted_at | DateTime | Sim | Data da concessão. |
| status | Enum | Sim | `draft`, `granted`, `reversed`, `adjusted`. |

Regras:

- Um personagem não deve receber mais de uma recompensa ativa para a mesma sessão.
- Ajustes devem gerar nova entrada de auditoria ou evento de correção.
- Reversão não deve apagar histórico.
- XP e ouro não devem ser negativos em concessão normal.
- Correções negativas devem ser registradas como ajuste administrativo.

---

### 7.14 CharacterLedger

Representa o livro-razão do personagem.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| character_id | UUID | Sim | Personagem. |
| community_id | UUID | Sim | Comunidade. |
| event_type | Enum | Sim | `xp_granted`, `gold_granted`, `level_up`, `reward_adjusted`, `reward_reversed`, `manual_adjustment`. |
| xp_delta | Integer | Não | Variação de XP. |
| gold_delta | Decimal | Não | Variação de ouro. |
| level_before | Integer | Não | Nível anterior. |
| level_after | Integer | Não | Nível posterior. |
| related_session_id | UUID | Não | Sessão relacionada. |
| related_reward_id | UUID | Não | Recompensa relacionada. |
| created_by_user_id | UUID | Sim | Usuário ou sistema responsável. |
| created_at | DateTime | Sim | Data do evento. |
| reason | Text | Não | Justificativa. |

Regras:

- Toda alteração de XP, ouro ou nível deve gerar ledger.
- O saldo atual do personagem pode ser derivado do ledger ou mantido em cache no personagem.
- O ledger não deve ser alterado; correções devem ser novos lançamentos.

---

### 7.15 XPProgressionRule

Define a tabela de XP necessária para cada nível.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Sim | Comunidade. |
| level | Integer | Sim | Nível alvo. |
| required_total_xp | Integer | Sim | XP total necessário para atingir o nível. |
| is_active | Boolean | Sim | Regra ativa. |

Regras:

- Deve haver uma regra para cada nível de 1 até o máximo configurado.
- O XP do nível 1 normalmente é 0.
- A tabela deve ser crescente.
- Não pode haver dois registros ativos para o mesmo nível na mesma comunidade.
- Alterações na tabela devem indicar se recalculam personagens existentes ou se valem apenas para progressões futuras.

---

### 7.16 RewardBand

Define recompensas padrão por faixa de nível.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Sim | Comunidade. |
| min_level | Integer | Sim | Nível mínimo da faixa. |
| max_level | Integer | Sim | Nível máximo da faixa. |
| base_xp | Integer | Sim | XP padrão por sessão. |
| base_gold | Decimal | Sim | Ouro padrão por sessão. |
| extra_gold_per_hour | Decimal | Não | Bônus por tempo excedente, se usado. |
| difficulty_multiplier | Decimal | Não | Multiplicador opcional. |
| is_active | Boolean | Sim | Regra ativa. |

Regras:

- Faixas ativas não devem se sobrepor.
- A faixa deve cobrir todos os níveis elegíveis da comunidade, caso a política seja `fixed_by_level`.
- O mestre pode usar a faixa como sugestão ou como regra obrigatória, conforme configuração da comunidade.
- A comunidade pode adotar XP fixo por sessão baseada em duração padrão, concedendo bônus de ouro para sessões mais longas.

---

### 7.17 AuditLog

Registra ações sensíveis.

Campos sugeridos:

| Campo | Tipo | Obrigatório | Observação |
|---|---:|:---:|---|
| id | UUID | Sim | Identificador interno. |
| community_id | UUID | Sim | Comunidade. |
| actor_user_id | UUID | Sim | Quem realizou a ação. |
| action | String | Sim | Exemplo: `reward.grant`, `character.update`, `session.cancel`. |
| entity_type | String | Sim | Tipo da entidade. |
| entity_id | UUID | Sim | ID da entidade. |
| before | JSON | Não | Estado anterior. |
| after | JSON | Não | Estado posterior. |
| reason | Text | Não | Justificativa. |
| created_at | DateTime | Sim | Data do evento. |

---

## 8. Requisitos Funcionais

### 8.1 Comunidades

| ID | Requisito | Prioridade |
|---|---|---|
| RF-COM-001 | A API deve permitir cadastrar uma comunidade vinculada a um servidor Discord. | Alta |
| RF-COM-002 | A API deve garantir que `discord_guild_id` seja único. | Alta |
| RF-COM-003 | A API deve permitir configurar timezone padrão da comunidade. | Alta |
| RF-COM-004 | A API deve permitir ativar ou desativar uma comunidade. | Média |
| RF-COM-005 | A API deve permitir configurar nível máximo de personagem, com padrão 20. | Alta |
| RF-COM-006 | A API deve permitir configurar política de XP da comunidade. | Alta |
| RF-COM-007 | A API deve permitir configurar política de recompensas da comunidade. | Alta |

---

### 8.2 Usuários e Membros

| ID | Requisito | Prioridade |
|---|---|---|
| RF-USR-001 | A API deve permitir registrar usuário por `discord_user_id`. | Alta |
| RF-USR-002 | A API deve permitir vincular usuário a uma comunidade. | Alta |
| RF-USR-003 | A API deve permitir atribuir papel ao membro da comunidade. | Alta |
| RF-USR-004 | A API deve permitir consultar membros por comunidade. | Média |
| RF-USR-005 | A API deve permitir inativar um membro em uma comunidade sem apagar histórico. | Alta |
| RF-USR-006 | A API deve permitir atualizar nome de exibição do usuário. | Baixa |

---

### 8.3 Personagens

| ID | Requisito | Prioridade |
|---|---|---|
| RF-CHA-001 | A API deve permitir cadastrar personagem para um usuário em uma comunidade. | Alta |
| RF-CHA-002 | A API deve exigir nome, espécie, classe e background para ativação do personagem. | Alta |
| RF-CHA-003 | A API deve permitir personagem em rascunho antes da conclusão do cadastro. | Média |
| RF-CHA-004 | A API deve permitir consultar todos os personagens de um usuário. | Alta |
| RF-CHA-005 | A API deve permitir consultar personagens ativos da comunidade. | Alta |
| RF-CHA-006 | A API deve permitir atualizar dados básicos do personagem enquanto em rascunho. | Alta |
| RF-CHA-007 | A API deve impedir edição livre de XP, ouro e nível sem permissão administrativa. | Alta |
| RF-CHA-008 | A API deve permitir marcar personagem como ativo, inativo, morto, aposentado ou bloqueado. | Alta |
| RF-CHA-009 | A API deve calcular o nível do personagem com base na tabela de XP da comunidade. | Alta |
| RF-CHA-010 | A API deve permitir multiclasse por meio de progressões de classe. | Média |
| RF-CHA-011 | A API deve validar que a soma dos níveis das classes corresponde ao nível total do personagem. | Média |
| RF-CHA-012 | A API deve registrar histórico quando o personagem subir de nível. | Alta |

---

### 8.4 Catálogos de Regras

| ID | Requisito | Prioridade |
|---|---|---|
| RF-CAT-001 | A API deve permitir manter catálogo de espécies. | Alta |
| RF-CAT-002 | A API deve permitir manter catálogo de classes. | Alta |
| RF-CAT-003 | A API deve permitir manter catálogo de subclasses. | Média |
| RF-CAT-004 | A API deve permitir manter catálogo de backgrounds. | Alta |
| RF-CAT-005 | A API deve permitir marcar itens de catálogo como ativos/inativos. | Alta |
| RF-CAT-006 | A API deve permitir catálogos globais e customizações por comunidade. | Média |
| RF-CAT-007 | A API deve registrar a fonte de cada item de catálogo, como SRD, livro permitido ou homebrew. | Média |

---

### 8.5 Sessões de Jogo

| ID | Requisito | Prioridade |
|---|---|---|
| RF-SES-001 | A API deve permitir criar sessão de jogo vinculada a uma comunidade. | Alta |
| RF-SES-002 | A API deve permitir definir mestre responsável pela sessão. | Alta |
| RF-SES-003 | A API deve permitir definir título, descrição, data, hora, vagas e faixa de nível. | Alta |
| RF-SES-004 | A API deve permitir publicar sessão para inscrições. | Alta |
| RF-SES-005 | A API deve permitir cancelar sessão. | Alta |
| RF-SES-006 | A API deve permitir iniciar sessão. | Média |
| RF-SES-007 | A API deve permitir concluir sessão. | Alta |
| RF-SES-008 | A API deve permitir arquivar sessão concluída ou cancelada. | Baixa |
| RF-SES-009 | A API deve impedir concessão automática de recompensa antes da conclusão da sessão. | Alta |
| RF-SES-010 | A API deve permitir consultar sessões futuras. | Alta |
| RF-SES-011 | A API deve permitir consultar histórico de sessões. | Média |
| RF-SES-012 | A API deve permitir filtrar sessões por mestre, nível, status e data. | Média |

---

### 8.6 Inscrições e Participantes

| ID | Requisito | Prioridade |
|---|---|---|
| RF-APP-001 | A API deve permitir que jogador inscreva um personagem em sessão publicada. | Alta |
| RF-APP-002 | A API deve validar se personagem está ativo. | Alta |
| RF-APP-003 | A API deve validar se personagem está dentro da faixa de nível permitida. | Alta |
| RF-APP-004 | A API deve impedir que o mesmo usuário inscreva múltiplos personagens na mesma sessão, salvo configuração explícita. | Alta |
| RF-APP-005 | A API deve permitir mestre confirmar participantes. | Alta |
| RF-APP-006 | A API deve permitir lista de espera. | Média |
| RF-APP-007 | A API deve permitir jogador cancelar inscrição antes da sessão. | Alta |
| RF-APP-008 | A API deve permitir mestre remover inscrição com justificativa. | Média |
| RF-APP-009 | A API deve permitir registrar presença dos participantes. | Alta |
| RF-APP-010 | A API deve permitir presença parcial. | Média |
| RF-APP-011 | A API deve permitir consultar última participação de um usuário ou personagem. | Média |
| RF-APP-012 | A API deve permitir ordenar interessados por tempo desde a última participação. | Média |

---

### 8.7 Recompensas

| ID | Requisito | Prioridade |
|---|---|---|
| RF-REW-001 | A API deve permitir conceder XP e ouro aos personagens participantes. | Alta |
| RF-REW-002 | A API deve sugerir recompensa com base na faixa de nível configurada. | Alta |
| RF-REW-003 | A API deve permitir recompensa manual, se a política da comunidade permitir. | Alta |
| RF-REW-004 | A API deve impedir recompensa duplicada para o mesmo personagem na mesma sessão. | Alta |
| RF-REW-005 | A API deve registrar quem concedeu a recompensa. | Alta |
| RF-REW-006 | A API deve atualizar XP total do personagem após recompensa concedida. | Alta |
| RF-REW-007 | A API deve atualizar ouro total do personagem após recompensa concedida. | Alta |
| RF-REW-008 | A API deve recalcular nível após alteração de XP. | Alta |
| RF-REW-009 | A API deve registrar evento de level up quando o XP atingir o limite configurado. | Alta |
| RF-REW-010 | A API deve permitir ajuste administrativo de recompensa com justificativa. | Alta |
| RF-REW-011 | A API deve permitir reversão administrativa de recompensa com justificativa. | Alta |
| RF-REW-012 | A API deve manter histórico mesmo após reversão. | Alta |
| RF-REW-013 | A API deve permitir bonificação em ouro por duração excedente, se configurado. | Média |

---

### 8.8 Progressão de Nível

| ID | Requisito | Prioridade |
|---|---|---|
| RF-XP-001 | A API deve permitir configurar tabela de XP por nível para cada comunidade. | Alta |
| RF-XP-002 | A API deve permitir consultar tabela de XP vigente. | Alta |
| RF-XP-003 | A API deve validar que a tabela de XP é crescente. | Alta |
| RF-XP-004 | A API deve impedir nível acima do máximo configurado. | Alta |
| RF-XP-005 | A API deve recalcular nível do personagem ao alterar XP. | Alta |
| RF-XP-006 | A API deve permitir política de progressão por marco narrativo, sem XP numérico obrigatório. | Média |
| RF-XP-007 | A API deve permitir que alterações na tabela sejam versionadas. | Média |
| RF-XP-008 | A API deve indicar impacto de mudança da tabela em personagens existentes. | Média |

---

### 8.9 Histórico e Auditoria

| ID | Requisito | Prioridade |
|---|---|---|
| RF-AUD-001 | A API deve registrar alterações de XP, ouro e nível em ledger. | Alta |
| RF-AUD-002 | A API deve registrar alterações sensíveis em audit log. | Alta |
| RF-AUD-003 | A API deve permitir consultar histórico de recompensas por personagem. | Alta |
| RF-AUD-004 | A API deve permitir consultar histórico de sessões por personagem. | Alta |
| RF-AUD-005 | A API deve permitir consultar alterações feitas por um mestre ou moderador. | Média |
| RF-AUD-006 | A API deve impedir exclusão física de registros críticos. | Alta |
| RF-AUD-007 | A API deve usar soft delete ou status para entidades históricas. | Alta |

---

### 8.10 Integração com Discord

| ID | Requisito | Prioridade |
|---|---|---|
| RF-DIS-001 | A API deve aceitar `discord_guild_id` para identificar a comunidade. | Alta |
| RF-DIS-002 | A API deve aceitar `discord_user_id` para identificar usuários. | Alta |
| RF-DIS-003 | A API deve fornecer endpoints adequados para consumo por bot Discord. | Alta |
| RF-DIS-004 | A API deve suportar fluxos de slash commands. | Alta |
| RF-DIS-005 | A API deve retornar mensagens estruturadas para exibição pelo bot. | Média |
| RF-DIS-006 | A API deve expor dados suficientes para criação de embeds de sessão. | Média |
| RF-DIS-007 | A API deve permitir buscar sessões abertas para inscrição. | Alta |
| RF-DIS-008 | A API deve permitir registrar ações provenientes de bot com ator identificado. | Alta |
| RF-DIS-009 | A API deve permitir idempotência em ações repetidas por falha de rede ou retry do bot. | Alta |

---

## 9. Regras de Negócio

### 9.1 Regras de Personagem

| ID | Regra |
|---|---|
| RN-CHA-001 | Um personagem pertence a exatamente um usuário. |
| RN-CHA-002 | Um personagem pertence a exatamente uma comunidade. |
| RN-CHA-003 | Um personagem ativo deve possuir espécie, classe e background definidos. |
| RN-CHA-004 | O nível total do personagem deve estar entre 1 e o nível máximo da comunidade. |
| RN-CHA-005 | O XP total do personagem não deve ser negativo. |
| RN-CHA-006 | O ouro total do personagem não deve ser negativo, salvo se a comunidade permitir dívida. |
| RN-CHA-007 | Personagens mortos, aposentados, bloqueados ou inativos não podem se inscrever em sessões, salvo exceção administrativa. |
| RN-CHA-008 | O histórico do personagem deve permanecer mesmo após aposentadoria ou morte. |

---

### 9.2 Regras de Sessão

| ID | Regra |
|---|---|
| RN-SES-001 | Uma sessão deve possuir um mestre responsável. |
| RN-SES-002 | Uma sessão publicada deve possuir data, horário e número de vagas. |
| RN-SES-003 | Uma sessão concluída não pode voltar para rascunho. |
| RN-SES-004 | Uma sessão cancelada não deve aceitar novas inscrições. |
| RN-SES-005 | Uma sessão concluída pode receber recompensas uma única vez por participante. |
| RN-SES-006 | Alterações em sessão concluída devem exigir permissão elevada e justificativa. |
| RN-SES-007 | A faixa de nível da sessão deve ser respeitada na inscrição, salvo override autorizado. |

---

### 9.3 Regras de Inscrição

| ID | Regra |
|---|---|
| RN-APP-001 | Um personagem só pode se inscrever em sessão publicada ou em recrutamento. |
| RN-APP-002 | Um usuário não pode ter dois personagens ativos na mesma sessão, salvo configuração explícita. |
| RN-APP-003 | Um personagem não pode se inscrever duas vezes na mesma sessão. |
| RN-APP-004 | Inscrição não garante participação; a participação depende de confirmação. |
| RN-APP-005 | Participante confirmado pode ser marcado como presente, ausente, parcial ou justificado. |
| RN-APP-006 | Apenas presença elegível deve receber recompensa automática. |

---

### 9.4 Regras de Recompensa

| ID | Regra |
|---|---|
| RN-REW-001 | Recompensa só deve ser concedida a personagens participantes da sessão. |
| RN-REW-002 | Recompensa deve estar vinculada a uma sessão. |
| RN-REW-003 | Cada personagem pode ter apenas uma recompensa ativa por sessão. |
| RN-REW-004 | XP concedido deve somar ao XP atual do personagem. |
| RN-REW-005 | Ouro concedido deve somar ao ouro atual do personagem. |
| RN-REW-006 | Quando XP altera o nível, a API deve registrar evento de level up. |
| RN-REW-007 | Recompensas não devem ser apagadas fisicamente. |
| RN-REW-008 | Correções devem ser registradas como ajuste ou reversão. |
| RN-REW-009 | Ajustes manuais exigem justificativa. |
| RN-REW-010 | A comunidade pode definir XP fixo por sessão e bonificar duração excedente com ouro. |

---

### 9.5 Regras de Progressão

| ID | Regra |
|---|---|
| RN-XP-001 | O nível do personagem deve ser determinado pela maior faixa de nível cujo XP mínimo seja menor ou igual ao XP total do personagem. |
| RN-XP-002 | O nível não pode ultrapassar o nível máximo da comunidade. |
| RN-XP-003 | A tabela de XP deve começar no nível 1. |
| RN-XP-004 | A tabela de XP não pode possuir valores decrescentes. |
| RN-XP-005 | Mudanças na tabela de XP devem ser versionadas ou auditadas. |
| RN-XP-006 | A comunidade deve decidir se mudanças na tabela afetam personagens existentes automaticamente. |

---

## 10. Casos de Uso Principais

### UC-001 — Cadastrar Comunidade

**Ator:** Administrador  
**Objetivo:** Registrar um servidor Discord como comunidade no sistema.

Fluxo principal:

1. Administrador informa `discord_guild_id`, nome e timezone.
2. API valida se a comunidade já existe.
3. API cria comunidade com configurações padrão.
4. API cria regras padrão de XP e recompensas, se aplicável.
5. API retorna comunidade criada.

Critérios de aceite:

- Não deve permitir duplicidade de `discord_guild_id`.
- Deve criar comunidade ativa por padrão.
- Deve registrar auditoria de criação.

---

### UC-002 — Cadastrar Personagem

**Ator:** Jogador  
**Objetivo:** Criar um personagem para participar de sessões.

Fluxo principal:

1. Jogador solicita criação de personagem.
2. API valida vínculo do usuário com a comunidade.
3. Jogador informa nome, espécie, classe e background.
4. API cria personagem em status `active` ou `pending_review`, conforme regra da comunidade.
5. API define XP inicial, ouro inicial e nível inicial.
6. API registra evento inicial no ledger.

Critérios de aceite:

- Personagem deve estar associado ao usuário correto.
- Nome deve ser obrigatório.
- Espécie, classe e background devem ser válidos na comunidade.
- Personagem não deve iniciar acima do nível permitido sem permissão administrativa.

---

### UC-003 — Criar Sessão

**Ator:** Mestre  
**Objetivo:** Criar uma one-shot para a comunidade.

Fluxo principal:

1. Mestre informa título, descrição, data, vagas e faixa de nível.
2. API valida se o ator tem permissão de mestre.
3. API cria sessão em status `draft`.
4. Mestre publica a sessão.
5. API muda status para `published` ou `recruiting`.

Critérios de aceite:

- Apenas mestre, moderador ou administrador pode criar sessão.
- Data e vagas devem ser obrigatórias para publicação.
- Faixa de nível deve ser válida.

---

### UC-004 — Inscrever Personagem em Sessão

**Ator:** Jogador  
**Objetivo:** Demonstrar interesse em jogar uma sessão.

Fluxo principal:

1. Jogador escolhe personagem.
2. API valida se sessão está aberta.
3. API valida se personagem está ativo.
4. API valida se personagem está na faixa de nível da sessão.
5. API cria inscrição em status `interested`.

Critérios de aceite:

- Não deve permitir inscrição duplicada do mesmo personagem.
- Não deve permitir múltiplos personagens do mesmo usuário na mesma sessão, salvo configuração.
- Deve informar claramente motivo de recusa.

---

### UC-005 — Confirmar Participantes

**Ator:** Mestre  
**Objetivo:** Definir quem jogará a sessão.

Fluxo principal:

1. Mestre consulta inscritos.
2. Mestre seleciona participantes.
3. API valida limite de vagas.
4. API marca selecionados como `confirmed`.
5. API marca excedentes como `waitlisted`, se aplicável.

Critérios de aceite:

- Não deve exceder número máximo de jogadores.
- Deve preservar a lista de interessados.
- Deve permitir critério futuro por tempo desde última participação.

---

### UC-006 — Registrar Presença

**Ator:** Mestre  
**Objetivo:** Confirmar quem jogou a sessão.

Fluxo principal:

1. Mestre inicia ou conclui sessão.
2. Mestre marca presença dos participantes.
3. API cria registros de `SessionParticipant`.
4. API permite presença integral, parcial, ausência ou justificativa.

Critérios de aceite:

- Apenas personagens participantes devem entrar na etapa de recompensa.
- Presença parcial deve seguir política da comunidade.
- Alterações posteriores devem exigir auditoria.

---

### UC-007 — Conceder Recompensas

**Ator:** Mestre  
**Objetivo:** Conceder XP e ouro aos personagens participantes.

Fluxo principal:

1. Mestre solicita cálculo de recompensa.
2. API consulta faixas de recompensa da comunidade.
3. API sugere XP e ouro por personagem.
4. Mestre confirma ou ajusta valores, se permitido.
5. API cria registros de recompensa.
6. API atualiza XP e ouro dos personagens.
7. API recalcula nível.
8. API registra ledger e eventos de level up.
9. API marca recompensas da sessão como concedidas.

Critérios de aceite:

- Não deve conceder recompensa duplicada.
- Deve registrar quem concedeu.
- Deve registrar alteração de XP, ouro e nível.
- Deve indicar personagens que subiram de nível.
- Deve bloquear concessão se sessão não estiver concluída, salvo permissão administrativa.

---

### UC-008 — Consultar Evolução do Personagem

**Ator:** Jogador  
**Objetivo:** Consultar XP, ouro, nível e histórico.

Fluxo principal:

1. Jogador solicita detalhes do personagem.
2. API valida permissão de visualização.
3. API retorna dados atuais.
4. API retorna histórico resumido de recompensas e sessões.

Critérios de aceite:

- Jogador deve conseguir ver seus próprios personagens.
- Mestre/moderação pode consultar personagens da comunidade.
- Histórico deve mostrar origem de XP e ouro.

---

### UC-009 — Ajustar Recompensa

**Ator:** Moderador ou Administrador  
**Objetivo:** Corrigir recompensa lançada incorretamente.

Fluxo principal:

1. Moderador identifica recompensa.
2. Informa valores corrigidos ou ajuste delta.
3. Informa justificativa obrigatória.
4. API registra ajuste.
5. API atualiza personagem.
6. API recalcula nível.
7. API gera ledger e audit log.

Critérios de aceite:

- Ajuste deve preservar histórico original.
- Deve exigir justificativa.
- Deve registrar ator responsável.

---

## 11. Endpoints REST Sugeridos

A nomenclatura abaixo é uma sugestão inicial e pode ser adaptada conforme padrão adotado pela equipe.

### 11.1 Comunidades

```http
POST   /communities
GET    /communities/{community_id}
PATCH  /communities/{community_id}
GET    /communities/by-discord-guild/{discord_guild_id}
```

### 11.2 Membros

```http
POST   /communities/{community_id}/members
GET    /communities/{community_id}/members
GET    /communities/{community_id}/members/{member_id}
PATCH  /communities/{community_id}/members/{member_id}
```

### 11.3 Personagens

```http
POST   /communities/{community_id}/characters
GET    /communities/{community_id}/characters
GET    /communities/{community_id}/characters/{character_id}
PATCH  /communities/{community_id}/characters/{character_id}
GET    /communities/{community_id}/users/{user_id}/characters
GET    /communities/{community_id}/characters/{character_id}/ledger
GET    /communities/{community_id}/characters/{character_id}/sessions
GET    /communities/{community_id}/characters/{character_id}/rewards
```

### 11.4 Catálogos

```http
GET    /communities/{community_id}/species
POST   /communities/{community_id}/species
PATCH  /communities/{community_id}/species/{species_id}

GET    /communities/{community_id}/classes
POST   /communities/{community_id}/classes
PATCH  /communities/{community_id}/classes/{class_id}

GET    /communities/{community_id}/backgrounds
POST   /communities/{community_id}/backgrounds
PATCH  /communities/{community_id}/backgrounds/{background_id}
```

### 11.5 Sessões

```http
POST   /communities/{community_id}/sessions
GET    /communities/{community_id}/sessions
GET    /communities/{community_id}/sessions/{session_id}
PATCH  /communities/{community_id}/sessions/{session_id}
POST   /communities/{community_id}/sessions/{session_id}/publish
POST   /communities/{community_id}/sessions/{session_id}/start
POST   /communities/{community_id}/sessions/{session_id}/complete
POST   /communities/{community_id}/sessions/{session_id}/cancel
```

### 11.6 Inscrições e Participantes

```http
POST   /communities/{community_id}/sessions/{session_id}/applications
GET    /communities/{community_id}/sessions/{session_id}/applications
PATCH  /communities/{community_id}/sessions/{session_id}/applications/{application_id}

POST   /communities/{community_id}/sessions/{session_id}/confirm-participants
POST   /communities/{community_id}/sessions/{session_id}/attendance
GET    /communities/{community_id}/sessions/{session_id}/participants
```

### 11.7 Recompensas

```http
POST   /communities/{community_id}/sessions/{session_id}/rewards/preview
POST   /communities/{community_id}/sessions/{session_id}/rewards/grant
GET    /communities/{community_id}/sessions/{session_id}/rewards
GET    /communities/{community_id}/rewards/{reward_id}
POST   /communities/{community_id}/rewards/{reward_id}/adjust
POST   /communities/{community_id}/rewards/{reward_id}/reverse
```

### 11.8 Configurações de XP e Recompensa

```http
GET    /communities/{community_id}/xp-progression
PUT    /communities/{community_id}/xp-progression
GET    /communities/{community_id}/reward-bands
POST   /communities/{community_id}/reward-bands
PATCH  /communities/{community_id}/reward-bands/{reward_band_id}
DELETE /communities/{community_id}/reward-bands/{reward_band_id}
```

### 11.9 Auditoria

```http
GET    /communities/{community_id}/audit-logs
GET    /communities/{community_id}/ledger
```

---

## 12. Contratos de API — Exemplos

### 12.1 Criar Personagem

Request:

```json
{
  "discord_user_id": "123456789012345678",
  "name": "Eldrar",
  "species_id": "uuid-species-elf",
  "background_id": "uuid-background-criminal",
  "classes": [
    {
      "class_id": "uuid-class-rogue",
      "subclass_id": "uuid-subclass-soulknife",
      "level": 1
    }
  ]
}
```

Response:

```json
{
  "id": "uuid-character",
  "name": "Eldrar",
  "current_level": 1,
  "current_xp": 0,
  "current_gold": 0,
  "status": "active"
}
```

---

### 12.2 Criar Sessão

Request:

```json
{
  "title": "A Cripta dos Ecos",
  "description": "Uma one-shot para aventureiros iniciantes.",
  "dm_discord_user_id": "123456789012345678",
  "scheduled_start_at": "2026-06-01T20:00:00-03:00",
  "scheduled_end_at": "2026-06-01T23:00:00-03:00",
  "min_level": 1,
  "max_level": 4,
  "min_players": 3,
  "max_players": 5
}
```

Response:

```json
{
  "id": "uuid-session",
  "title": "A Cripta dos Ecos",
  "status": "draft",
  "reward_status": "not_defined"
}
```

---

### 12.3 Inscrever Personagem

Request:

```json
{
  "character_id": "uuid-character"
}
```

Response:

```json
{
  "id": "uuid-application",
  "session_id": "uuid-session",
  "character_id": "uuid-character",
  "status": "interested",
  "applied_at": "2026-05-21T20:00:00-03:00"
}
```

---

### 12.4 Prévia de Recompensas

Request:

```json
{
  "difficulty": "normal",
  "duration_minutes": 210
}
```

Response:

```json
{
  "session_id": "uuid-session",
  "policy": "fixed_by_level",
  "rewards": [
    {
      "character_id": "uuid-character-1",
      "character_name": "Eldrar",
      "level": 3,
      "suggested_xp": 900,
      "suggested_gold": 150,
      "level_up_preview": false
    },
    {
      "character_id": "uuid-character-2",
      "character_name": "Kira",
      "level": 4,
      "suggested_xp": 900,
      "suggested_gold": 150,
      "level_up_preview": true,
      "level_after": 5
    }
  ]
}
```

---

### 12.5 Conceder Recompensas

Request:

```json
{
  "rewards": [
    {
      "character_id": "uuid-character-1",
      "xp_amount": 900,
      "gold_amount": 150
    },
    {
      "character_id": "uuid-character-2",
      "xp_amount": 900,
      "gold_amount": 150
    }
  ],
  "reason": "Conclusão da sessão",
  "notes": "Recompensa padrão da faixa de nível 3-4."
}
```

Response:

```json
{
  "session_id": "uuid-session",
  "reward_status": "granted",
  "created_rewards": 2,
  "level_ups": [
    {
      "character_id": "uuid-character-2",
      "character_name": "Kira",
      "level_before": 4,
      "level_after": 5
    }
  ]
}
```

---

## 13. Máquina de Estados

### 13.1 Sessão

```text
draft
  -> published
  -> recruiting
  -> confirmed
  -> in_progress
  -> completed
  -> archived
```

Transições alternativas:

```text
draft -> cancelled
published -> cancelled
recruiting -> cancelled
confirmed -> cancelled
in_progress -> cancelled
completed -> archived
```

Regras:

- `completed` não deve retornar para `in_progress`.
- `cancelled` não deve retornar para `published`, exceto via ação administrativa que cria nova sessão.
- `archived` é estado terminal operacional.

---

### 13.2 Inscrição

```text
interested
  -> invited
  -> confirmed
  -> waitlisted
  -> declined
  -> cancelled
  -> removed
```

Regras:

- `confirmed` pode virar `cancelled` antes da sessão.
- `waitlisted` pode virar `confirmed` se abrir vaga.
- `removed` deve exigir ator mestre/moderação e motivo.

---

### 13.3 Recompensa

```text
draft -> granted -> adjusted
                 -> reversed
```

Regras:

- `granted` representa recompensa válida.
- `adjusted` representa recompensa corrigida.
- `reversed` representa recompensa anulada.
- Nenhum estado deve apagar o registro original.

---

### 13.4 Personagem

```text
draft -> pending_review -> active -> inactive
                           active -> dead
                           active -> retired
                           active -> blocked
```

Regras:

- `dead`, `retired` e `blocked` impedem inscrição padrão.
- `inactive` pode retornar para `active`.
- `blocked` deve exigir moderação/admin para alteração.

---

## 14. Permissões

### 14.1 Matriz de Permissões

| Ação | Jogador | Mestre | Moderador | Admin |
|---|:---:|:---:|:---:|:---:|
| Criar personagem próprio | Sim | Sim | Sim | Sim |
| Editar personagem próprio em rascunho | Sim | Sim | Sim | Sim |
| Editar XP/ouro manualmente | Não | Não | Sim | Sim |
| Criar sessão | Não | Sim | Sim | Sim |
| Publicar sessão própria | Não | Sim | Sim | Sim |
| Cancelar sessão própria | Não | Sim | Sim | Sim |
| Cancelar qualquer sessão | Não | Não | Sim | Sim |
| Inscrever personagem próprio | Sim | Sim | Sim | Sim |
| Confirmar participantes da própria sessão | Não | Sim | Sim | Sim |
| Registrar presença da própria sessão | Não | Sim | Sim | Sim |
| Conceder recompensa da própria sessão | Não | Sim | Sim | Sim |
| Ajustar recompensa após concessão | Não | Não | Sim | Sim |
| Configurar XP e recompensa | Não | Não | Não | Sim |
| Gerenciar papéis | Não | Não | Não | Sim |
| Consultar auditoria | Não | Não | Sim | Sim |

---

## 15. Requisitos Não Funcionais

### 15.1 Segurança

| ID | Requisito | Prioridade |
|---|---|---|
| RNF-SEC-001 | A API deve exigir autenticação para endpoints privados. | Alta |
| RNF-SEC-002 | A API deve validar autorização por comunidade. | Alta |
| RNF-SEC-003 | A API deve impedir acesso cruzado entre comunidades. | Alta |
| RNF-SEC-004 | A API deve registrar ator em ações sensíveis. | Alta |
| RNF-SEC-005 | A API deve proteger endpoints consumidos pelo bot com token, assinatura ou mecanismo equivalente. | Alta |
| RNF-SEC-006 | A API não deve confiar apenas em dados enviados pelo cliente para permissões. | Alta |

### 15.2 Integridade

| ID | Requisito | Prioridade |
|---|---|---|
| RNF-INT-001 | A API deve usar transações ao conceder recompensas. | Alta |
| RNF-INT-002 | A atualização de XP, ouro, nível, recompensa e ledger deve ser atômica. | Alta |
| RNF-INT-003 | A API deve implementar idempotência para operações críticas vindas do Discord. | Alta |
| RNF-INT-004 | A API deve usar constraints de unicidade para evitar duplicidade. | Alta |
| RNF-INT-005 | A API deve preservar histórico de entidades críticas. | Alta |

### 15.3 Performance

| ID | Requisito | Prioridade |
|---|---|---|
| RNF-PER-001 | Consultas de sessões abertas devem responder rapidamente para uso em bot Discord. | Alta |
| RNF-PER-002 | Consultas de personagem devem retornar em tempo adequado para comandos interativos. | Alta |
| RNF-PER-003 | A API deve paginar listas extensas. | Alta |
| RNF-PER-004 | A API deve indexar campos como `community_id`, `discord_user_id`, `discord_guild_id`, `session_id` e `character_id`. | Alta |

### 15.4 Observabilidade

| ID | Requisito | Prioridade |
|---|---|---|
| RNF-OBS-001 | A API deve registrar logs estruturados. | Média |
| RNF-OBS-002 | A API deve possuir correlation ID por requisição. | Média |
| RNF-OBS-003 | A API deve registrar erros de integração com Discord. | Média |
| RNF-OBS-004 | A API deve expor health check. | Alta |

### 15.5 Manutenibilidade

| ID | Requisito | Prioridade |
|---|---|---|
| RNF-MAN-001 | A arquitetura deve separar domínio, aplicação, infraestrutura e interfaces. | Alta |
| RNF-MAN-002 | Regras de progressão e recompensa devem ficar no domínio, não no controlador. | Alta |
| RNF-MAN-003 | Integração com Discord deve ser adaptador externo. | Alta |
| RNF-MAN-004 | A API deve possuir testes automatizados para regras críticas. | Alta |
| RNF-MAN-005 | O código deve permitir evolução para painel web e bot sem duplicar regra de negócio. | Alta |

### 15.6 Compatibilidade Legal e Conteúdo de D&D

| ID | Requisito | Prioridade |
|---|---|---|
| RNF-LIC-001 | A API não deve armazenar textos extensos protegidos de livros comerciais sem autorização. | Alta |
| RNF-LIC-002 | A API deve tratar espécies, classes, backgrounds e regras como catálogos referenciáveis. | Alta |
| RNF-LIC-003 | Quando usar material SRD, o produto deve manter a atribuição exigida pela licença aplicável. | Alta |
| RNF-LIC-004 | O sistema deve permitir conteúdo homebrew da comunidade, separado de conteúdo oficial/SRD. | Média |
| RNF-LIC-005 | O sistema deve indicar fonte do conteúdo para evitar mistura indevida de regras. | Média |

---

## 16. Arquitetura Recomendada

### 16.1 Estilo Arquitetural

Recomenda-se uma arquitetura modular com separação clara entre:

```text
Interface/API
  -> Camada de Aplicação / Use Cases
    -> Domínio
      -> Repositórios / Portas
        -> Infraestrutura
```

Essa separação permite que a API seja consumida por:

- Bot Discord.
- Painel administrativo web.
- Scripts de manutenção.
- Futuras integrações com Foundry VTT.
- Futuras consultas por IA/RAG.

### 16.2 Bounded Contexts Sugeridos

| Contexto | Responsabilidade |
|---|---|
| Identity & Community | Comunidades, usuários, membros e papéis. |
| Character Management | Personagens, classes, espécies, backgrounds e status. |
| Session Management | Sessões, inscrições, participantes e presença. |
| Reward & Progression | XP, ouro, recompensas, level up e ledger. |
| Configuration | Políticas de XP, faixas de recompensa e regras da comunidade. |
| Audit | Logs de auditoria e rastreabilidade. |
| Discord Integration | Adaptação entre comandos Discord e casos de uso da API. |

### 16.3 Camadas

#### Domínio

Contém:

- Entidades.
- Value Objects.
- Regras de negócio.
- Serviços de domínio.
- Políticas de recompensa.
- Políticas de progressão.

Exemplos:

- `Character`
- `GameSession`
- `Reward`
- `XPProgressionPolicy`
- `RewardCalculationPolicy`
- `CharacterLevelService`

#### Aplicação

Contém casos de uso:

- `CreateCharacter`
- `CreateSession`
- `ApplyForSession`
- `ConfirmParticipants`
- `GrantSessionRewards`
- `AdjustReward`
- `CalculateCharacterLevel`

#### Infraestrutura

Contém:

- ORM.
- Banco de dados.
- Migrations.
- Repositórios concretos.
- Autenticação.
- Logs.
- Integrações externas.

#### Interface

Contém:

- Controllers REST.
- Serializers.
- DTOs.
- Middlewares.
- Adapters para Discord.

---

## 17. Banco de Dados — Recomendações

### 17.1 Banco Inicial

Para MVP, pode ser usado:

- SQLite, caso o foco seja simplicidade e execução junto ao bot.
- PostgreSQL, caso o sistema já precise atender múltiplos servidores com maior confiabilidade, concorrência e implantação em cloud.

### 17.2 Recomendação Arquitetural

Mesmo que o MVP use SQLite, a aplicação deve ser modelada com repositórios e migrations para permitir migração futura para PostgreSQL.

### 17.3 Constraints Importantes

Sugestões:

```text
communities.discord_guild_id UNIQUE
users.discord_user_id UNIQUE
community_members.community_id + user_id UNIQUE
characters.community_id + user_id + name UNIQUE opcional
session_applications.session_id + character_id UNIQUE
session_participants.session_id + character_id UNIQUE
rewards.session_id + character_id UNIQUE para recompensas ativas
xp_progression_rules.community_id + level + active_version UNIQUE
```

### 17.4 Índices Sugeridos

```text
idx_communities_discord_guild_id
idx_users_discord_user_id
idx_members_community_user
idx_characters_community_user
idx_characters_status
idx_sessions_community_status_date
idx_applications_session_status
idx_participants_session
idx_rewards_character
idx_rewards_session
idx_ledger_character_created_at
idx_audit_community_created_at
```

---

## 18. Eventos de Domínio

Eventos úteis para desacoplar regras e integrações:

| Evento | Quando ocorre |
|---|---|
| `CharacterCreated` | Personagem criado. |
| `CharacterActivated` | Personagem fica ativo. |
| `SessionCreated` | Sessão criada. |
| `SessionPublished` | Sessão publicada. |
| `CharacterAppliedToSession` | Personagem se inscreve. |
| `ParticipantConfirmed` | Personagem é confirmado. |
| `AttendanceRegistered` | Presença registrada. |
| `RewardGranted` | Recompensa concedida. |
| `CharacterLeveledUp` | Personagem sobe de nível. |
| `RewardAdjusted` | Recompensa ajustada. |
| `RewardReversed` | Recompensa revertida. |
| `SessionCompleted` | Sessão concluída. |

Esses eventos podem ser usados futuramente para:

- Enviar mensagens no Discord.
- Atualizar embeds.
- Criar notificações.
- Alimentar relatórios.
- Alimentar projeções de leitura.
- Alimentar mecanismos de consulta por IA.

---

## 19. Fluxos para Bot Discord

A API deve ser desenhada para facilitar comandos como:

```text
/personagem criar
/personagem ver
/personagem listar
/personagem xp
/personagem historico

/sessao criar
/sessao publicar
/sessao listar
/sessao inscrever
/sessao confirmar
/sessao presenca
/sessao concluir

/recompensa prever
/recompensa conceder
/recompensa ajustar

/config xp
/config recompensas
```

### 19.1 Fluxo de Criação de Sessão via Discord

1. Mestre executa `/sessao criar`.
2. Bot abre modal para dados principais.
3. Bot envia payload para a API.
4. API cria sessão.
5. Bot publica embed no canal configurado.
6. Jogadores interagem com botão ou comando de inscrição.
7. Bot envia inscrição para API.
8. API valida personagem e retorna resultado.
9. Bot confirma inscrição ao jogador.

### 19.2 Fluxo de Recompensa via Discord

1. Mestre executa `/recompensa prever`.
2. Bot consulta API.
3. API retorna sugestão por personagem.
4. Mestre confirma com botão ou comando.
5. Bot chama `/grant` na API.
6. API registra recompensas, ledger e level up.
7. Bot publica resumo no canal da sessão.

---

## 20. Validações Críticas

### 20.1 Ao Criar Personagem

- Usuário deve existir.
- Comunidade deve existir.
- Usuário deve ser membro da comunidade.
- Nome deve ser informado.
- Espécie deve estar ativa.
- Classe deve estar ativa.
- Background deve estar ativo.
- Nível inicial deve respeitar regra da comunidade.
- XP inicial deve ser compatível com nível inicial.

### 20.2 Ao Criar Sessão

- Ator deve ter permissão.
- Comunidade deve existir.
- Data deve ser válida.
- Vagas máximas devem ser maiores que zero.
- Nível mínimo não pode ser maior que nível máximo.
- Mestre deve ser membro da comunidade.

### 20.3 Ao Inscrever Personagem

- Sessão deve aceitar inscrições.
- Personagem deve estar ativo.
- Dono do personagem deve ser membro ativo.
- Personagem deve estar na faixa de nível.
- Não pode haver inscrição duplicada.
- Não pode haver conflito com regra de múltiplos personagens do mesmo usuário.

### 20.4 Ao Conceder Recompensa

- Sessão deve estar concluída.
- Ator deve ter permissão.
- Participantes devem ter presença elegível.
- Recompensa não pode estar duplicada.
- XP e ouro devem obedecer regras de valor.
- Operação deve ser transacional.
- Ledger deve ser gerado.
- Level up deve ser calculado.
- Audit log deve ser registrado.

---

## 21. Estratégia de MVP

### 21.1 MVP Essencial

Para uma primeira entrega funcional, recomenda-se priorizar:

1. Comunidades.
2. Usuários e membros.
3. Personagens básicos.
4. Catálogos simples de espécie, classe e background.
5. Sessões.
6. Inscrição de personagem.
7. Confirmação de participantes.
8. Registro de presença.
9. Configuração de XP por nível.
10. Configuração de recompensa por faixa de nível.
11. Concessão de XP e ouro.
12. Histórico do personagem.
13. Auditoria mínima.

### 21.2 Não Priorizar no MVP

- Ficha completa de D&D.
- Inventário detalhado.
- Magias.
- Talentos.
- Equipamentos.
- Automação de combate.
- Integração com Foundry.
- Painel web completo.
- IA/RAG.
- Marketplace.
- Crafting.
- Downtime.

---

## 22. Backlog Futuro

### 22.1 Relatórios e Espólios

Evolução recomendada:

- Cada missão/sessão pode gerar exatamente um relatório narrativo.
- Cada missão/sessão pode gerar exatamente um espólio formal.
- O relatório registra o que aconteceu na história.
- O espólio registra XP, ouro, itens, gemas e recompensas.
- Ambos devem ser fonte de consulta histórica.

### 22.2 Estado Vivo do Mundo

Evolução recomendada:

- Manter estado atual do mundo.
- Manter histórico de mudanças.
- Relacionar sessões com locais, NPCs, facções e consequências.
- Permitir consulta do tipo: "quem participou da missão X?", "quando o NPC Y apareceu?", "qual personagem recebeu determinado item?".

### 22.3 IA/RAG

Evolução recomendada:

- Indexar relatórios, espólios e resumos de sessão.
- Permitir perguntas em linguagem natural.
- Retornar respostas com citações de fontes internas.
- Separar dados estruturados de narrativas livres.

### 22.4 Inventário e Economia

Evolução recomendada:

- Itens por personagem.
- Transferência entre personagens.
- Mercado interno.
- Registro de compras e vendas.
- Auditoria de transações.
- Controle de itens mágicos por raridade.

### 22.5 Sistema de Ranks

Evolução recomendada:

- Rank de personagem.
- Rank de jogador.
- Elegibilidade de missões por rank.
- Recompensas por rank.
- Progressão paralela à progressão de nível.

---

## 23. Riscos e Mitigações

| Risco | Impacto | Mitigação |
|---|---|---|
| Regra de D&D crescer demais no escopo | Alto | Manter MVP focado em organização, XP, ouro e progressão. |
| Recompensa duplicada por erro do bot | Alto | Usar idempotência e constraint por sessão/personagem. |
| Comunidades com regras diferentes | Alto | Configuração por comunidade desde o início. |
| Edição manual sem rastreio | Alto | Ledger e audit log obrigatórios. |
| Dependência excessiva do Discord | Médio | API independente do bot; Discord como adaptador. |
| Conteúdo protegido por direitos autorais | Alto | Armazenar catálogos resumidos e fontes; usar SRD ou conteúdo autorizado. |
| Banco simples limitar crescimento | Médio | Repositórios e migrations para migração futura. |
| Fluxos longos de comando no Discord | Médio | Usar modais, botões e endpoints específicos para operações compostas. |
| Falta de clareza entre inscrição e participação | Alto | Separar `SessionApplication` de `SessionParticipant`. |
| Alteração de tabela de XP afetar histórico | Médio | Versionar regras e auditar mudanças. |

---

## 24. Questões em Aberto

Estas perguntas devem ser respondidas antes ou durante o refinamento do MVP:

1. A comunidade usará XP numérico, marco narrativo ou ambos?
2. Personagens começam sempre no nível 1 ou a comunidade permite entrada em níveis maiores?
3. A comunidade permitirá multiclasse no MVP?
4. A comunidade exigirá aprovação de personagem por moderador?
5. O mestre poderá alterar recompensa sugerida ou ela será fixa?
6. Presença parcial recebe recompensa integral, parcial ou nenhuma?
7. O ouro pode ficar negativo por compras, dívidas ou multas?
8. Haverá controle de itens no MVP?
9. O personagem pode participar de duas sessões no mesmo dia?
10. Haverá limitação por tempo desde a última participação?
11. A comunidade terá fila automática priorizando quem jogou há mais tempo?
12. O bot Discord será a única interface ou haverá painel web?
13. Quem pode ver o histórico completo de recompensas?
14. Quem pode ver auditoria administrativa?
15. O sistema deve suportar múltiplos sistemas de RPG no futuro ou apenas D&D?
16. O sistema deve armazenar textos de características de classe ou apenas referências?
17. O sistema deve seguir a tabela oficial de XP ou tabela customizada?
18. A comunidade vai conceder XP por sessão, por objetivo, por dificuldade ou por duração?
19. Como lidar com personagem que sobe mais de um nível de uma vez?
20. Como lidar com personagem no nível máximo recebendo XP?

---

## 25. Critérios Gerais de Aceite do MVP

O MVP pode ser considerado funcional quando:

1. Uma comunidade Discord pode ser cadastrada.
2. Um usuário Discord pode ser registrado.
3. Um usuário pode criar pelo menos um personagem.
4. Um mestre pode criar e publicar uma sessão.
5. Um jogador pode inscrever um personagem na sessão.
6. O mestre pode confirmar participantes.
7. O mestre pode registrar presença.
8. O mestre pode conceder XP e ouro.
9. O personagem tem XP e ouro atualizados corretamente.
10. O personagem sobe de nível quando atinge o XP configurado.
11. O histórico da recompensa fica registrado.
12. A API impede recompensa duplicada.
13. A API impede participação inválida de personagem inativo.
14. A API separa permissões de jogador, mestre, moderador e admin.
15. A API mantém auditoria mínima das ações críticas.

---

## 26. Recomendações Técnicas

### 26.1 Stack Recomendada

Considerando simplicidade, integração com Discord e evolução futura:

- Backend: Python com FastAPI.
- ORM: SQLAlchemy.
- Migrations: Alembic.
- Banco MVP: SQLite ou PostgreSQL.
- Banco recomendado para produção: PostgreSQL.
- Testes: Pytest.
- Validação: Pydantic.
- Bot Discord: discord.py ou biblioteca compatível com slash commands.
- Deploy: Docker.
- Observabilidade: logs estruturados + health check.

### 26.2 Organização de Código Sugerida

```text
src/
  app/
    api/
      controllers/
      schemas/
      dependencies/
    application/
      use_cases/
      services/
      dto/
    domain/
      entities/
      value_objects/
      policies/
      events/
      exceptions/
    infrastructure/
      database/
      repositories/
      discord/
      logging/
    tests/
      unit/
      integration/
```

### 26.3 Use Cases Prioritários

```text
CreateCommunity
RegisterDiscordUser
AssignCommunityRole
CreateCharacter
ActivateCharacter
CreateSession
PublishSession
ApplyCharacterToSession
ConfirmSessionParticipants
RegisterAttendance
PreviewSessionRewards
GrantSessionRewards
AdjustReward
ReverseReward
GetCharacterProfile
GetCharacterHistory
ConfigureXPProgression
ConfigureRewardBands
```

---

## 27. Observações de Licenciamento e Conteúdo

A aplicação deve tomar cuidado ao lidar com conteúdo de Dungeons & Dragons. Para o MVP, recomenda-se armazenar dados estruturais mínimos, como nome de espécie, classe, subclasse e background, além da fonte e disponibilidade na comunidade.

Evite armazenar descrições extensas de livros comerciais, textos de características, magias, talentos e blocos completos protegidos por direitos autorais, salvo quando houver autorização ou quando o conteúdo estiver coberto por licença adequada, como SRD compatível.

Quando usar material do SRD, manter a atribuição exigida pela licença correspondente e deixar claro que o produto é compatível com quinta edição, sem sugerir afiliação oficial indevida.

Referência recomendada de atribuição quando usar SRD 5.2:

> This work includes material from the System Reference Document 5.2 (“SRD 5.2”) by Wizards of the Coast LLC, available at https://www.dndbeyond.com/srd. The SRD 5.2 is licensed under the Creative Commons Attribution 4.0 International License, available at https://creativecommons.org/licenses/by/4.0/legalcode.

---

## 28. Resumo Executivo

A API deve ser modelada como uma plataforma de gestão de comunidade RPG, não como uma ficha completa de D&D.

O domínio central deve girar em torno de:

- Comunidades.
- Usuários Discord.
- Personagens.
- Sessões.
- Inscrições.
- Participação.
- Recompensas.
- Progressão.
- Histórico.
- Auditoria.

A decisão arquitetural mais importante é separar a regra de negócio da integração com Discord. O Discord deve ser tratado como canal de entrada e saída, enquanto a API concentra regras, validações, permissões e consistência dos dados.

O MVP deve priorizar confiabilidade operacional: impedir duplicidade, manter histórico, registrar auditoria e permitir configuração por comunidade. A evolução natural do produto pode incluir relatórios, espólios, inventário, mercado interno, estado vivo do mundo e consulta por IA/RAG.

---

## 29. Referências Técnicas Consultadas

- Discord Developer Documentation — Interactions and Commands: https://docs.discord.com/developers/platform/interactions
- Discord Developer Documentation — Interactions Overview: https://docs.discord.com/developers/interactions/
- Discord Developer Documentation — Application Commands: https://docs.discord.com/developers/interactions/application-commands
- System Reference Document 5.2 — Wizards of the Coast / D&D Beyond: https://media.dndbeyond.com/compendium-images/srd/5.2/SRD_CC_v5.2.pdf
