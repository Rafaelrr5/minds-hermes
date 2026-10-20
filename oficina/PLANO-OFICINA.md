# Oficina Hermes: plano revisto

Duração: 2 horas. Foco, nesta ordem: conferir a instalação, conectar a conta, rodar a
habilidade de boas-vindas e ligar o Telegram. Se sobrar tempo, mostrar (sem fazer) como levar o
Telegram para a nuvem da Oracle, que é opcional e acontece num encontro à parte. Os números citados aqui estão em
`RESULTADOS-TESTES.md`.

## A mudança principal: instalar antes da oficina

Cada instalação baixa de 1,5 a 2 GB (Windows e Linux). Com 20 pessoas no mesmo Wi-Fi, isso
dá mais de 30 GB. Por isso a instalação sai da oficina e passa a ser feita em casa, com a
internet da própria pessoa. Na oficina, a internet fica só para entrar no provedor e
conversar.

### 3 dias antes: mensagem para a turma

Mandar o `GUIA-ANTES-DA-OFICINA.md` e o vídeo de 1 minuto, com um único comando por sistema.
A pessoa cola e pode sair de perto: o comando (`oficina/preparar.*`) não faz pergunta nenhuma
até o fim. Ele confere o que o computador tem e instala só o que falta (no Mac sem as
ferramentas da Apple e no Linux sem git ou curl, baixa uma cópia própria, sem senha), instala
o Hermes enxuto, as quatro habilidades (`boas-vindas`, `cerebro` e as duas de honestidade) e o
cérebro, e confere tudo. Se a internet cair, ele espera voltar e continua; o computador não
dorme enquanto baixa. Rodar de novo não baixa nada. Testado em máquinas zeradas, com a
internet cortada no meio da instalação (`RESULTADOS-TESTES.md`, quarta rodada).

No fim, se houver alguém na frente, ele oferece o login do ChatGPT (1), do Claude (2) ou do Gemini (3); sem
resposta em 2 minutos, termina sozinho com "Tudo instalado. Falta só conectar sua conta".
Cada pessoa manda o print da tela final para o Rafael, no privado. Esses prints viram a lista de
prontos. Ninguém cola o comando de novo na oficina, a não ser quem ainda não instalou.

### 1 dia antes: plantão online de 30 minutos

Para quem travou. Quem continuar sem instalar fica marcado como "instala na oficina".

### Separar as máquinas antes de chegar

| Situação | O que fazer |
|---|---|
| Instalou em casa | Confere e segue para a conta |
| Windows, Linux ou Mac com chip Apple, mas não instalou | Instala na oficina pela rede reserva, no máximo 5 pessoas |
| Mac Intel | **Não instala hoje** (testado). Faz a oficina em dupla com quem instalou |
| Menos de 6 GB livres no disco | Libera espaço antes ou faz em dupla |

Para saber se o Mac é Intel: menu Apple, depois "Sobre este Mac". Se aparecer "Chip Apple
M1/M2/M3/M4", instala. Se aparecer "Processador Intel", fica em dupla.

## O que levar

- **Roteador 4G ou celular para a rede reserva**, só para as instalações atrasadas. São
  cerca de 1,6 GB por máquina Windows ou Linux e até 1,4 GB por Mac com chip Apple que não
  tem as ferramentas da Apple.
- **Três notebooks reserva já instalados e com provedor configurado**, para as duplas.
- 1 monitor para cada 6 a 8 pessoas.

## Roteiro da oficina

| Tempo | Bloco | Resultado esperado |
|---|---|---|
| 0:00 – 0:10 | Abertura e demonstração ao vivo do resultado final | A turma vê aonde vai chegar |
| 0:10 – 0:25 | Conferência: cada um abre o terminal e roda `hermes --version`; atrasados instalam pela rede reserva | Grupos separados: prontos, atrasados, duplas |
| 0:25 – 0:45 | Conectar a conta: `hermes auth add <conta>` e `hermes model`, ou pela tela (`hermes dashboard` → KEYS → LOGIN / chave; MODELS) | Hermes respondendo um "oi" |
| 0:45 – 1:15 | `/boas-vindas`: segurança, idioma, habilidades e entrevista | O Hermes sabe quem a pessoa é |
| 1:15 – 1:45 | Telegram pelo QR: `hermes dashboard` → CHANNELS → Telegram → CREATE WITH QR (ou `hermes gateway setup` → Telegram → 1). O Hermes cria o bot, descobre o usuário e autoriza só a pessoa; depois ela pede ao Hermes para ligar o atendente | Mensagem pelo celular respondida |
| 1:45 – 2:00 | Se sobrar tempo: mostrar o vídeo da nuvem Oracle (opcional, feito à parte) e combinar o encontro | Quem quiser sabe o próximo passo |

Avisar no bloco das 0:10: o `hermes doctor` mostra "Found 5 issues" mesmo quando está tudo
certo, porque ainda não há provedor configurado.

Ninguém cria bot no BotFather nem copia chave ou número de usuário: o QR faz isso. A chave do
bot fica só no computador da pessoa. Conferido em 20/10/2026 no painel da versão 0.22.2: a página
CHANNELS → Telegram mostra o QR (válido por 30 minutos) e a KEYS tem LOGIN para ChatGPT; Claude
entra só pelo terminal (`hermes auth add anthropic`).

## Nuvem Oracle (opcional, à parte)

Vídeo: `video/hermes-na-nuvem-oracle.mp4` (1min43). Parâmetros conferidos na página Always Free
Resources da Oracle em 20/10/2026:

| Campo | Valor |
|---|---|
| Região | a de casa, escolhida no cadastro: Brazil East (Sao Paulo). Recursos grátis só existem nela |
| Image | Canonical Ubuntu 24.04 |
| Shape | Ampere → VM.Standard.A1.Flex (selo Always Free-eligible) |
| OCPUs / memória | 2 e 12 GB. O limite grátis da conta é 4 OCPUs e 24 GB no Ampere |
| Rede | nova VCN com sub-rede pública, IPv4 público automático |
| SSH | Generate a key pair for me; salvar a chave privada |
| Boot volume | padrão de 50 GB (grátis até 200 GB somando todos) |

Erro "Out of host capacity": falta de máquina grátis na região; tentar outro Availability
Domain ou mais tarde. A Oracle pode recolher máquina Always Free ociosa por 7 dias (CPU, rede e
memória abaixo de 20%). Na máquina: entrar por SSH, colar o comando do Linux, conectar a conta e
o Telegram. No computador, parar o atendente do Telegram: um bot só aceita um atendente.

## Provedores (padrão: OpenAI, Anthropic e Gemini)

| Provedor | Como entra | Situação |
|---|---|---|
| **ChatGPT (OpenAI)** | `hermes model`, opção ChatGPT. Aparece um código para digitar no site da OpenAI | Testado até a tela do código. **Falta testar se conta gratuita funciona** |
| **Gemini** | Opção 3 do comando: a pessoa cria a chave gratuita em aistudio.google.com/apikey e cola escondida. O comando já deixa o **Gemini 3.8 Flash** escolhido | **Testado com chave gratuita real em 16/10/2026**: respondeu certo 3 de 3 vezes, em 20 a 30 segundos. A documentação avisa que a cota gratuita acaba rápido |
| **Claude (Anthropic)** | Link de login e código colado de volta | Testado até a tela do link. A documentação diz que **o plano Pro não funciona** e que o Max só funciona com créditos extras. Sem isso, só com chave de API paga |

Recomendação: ChatGPT como padrão da turma e Gemini como plano gratuito. Claude só para
quem já tem créditos de API ou Max com créditos extras. Antes da oficina, testar o login
com uma conta ChatGPT gratuita e uma chave Gemini gratuita.

### Gemini: qual modelo escolher (preços do Google em 16/10/2026)

| Modelo | Chave gratuita | Chave paga, por 1 milhão de tokens (token = pedaço de palavra) |
|---|---|---|
| **Gemini 3.8 Flash**: o mais forte da linha rápida, bom para agente e programação | Grátis, dentro da cota | US$ 0,75 de entrada e US$ 3,75 de saída até 31/12/2026; o dobro a partir de 2027 |
| **Gemini 3.5 Flash-Lite**: mais leve, para tarefa simples e repetitiva | Grátis, dentro da cota | US$ 0,30 de entrada e US$ 2,50 de saída |
| **Gemini 4 Argon**: o modelo mais novo e mais forte do Google, lançado em 13/10/2026 | **Não funciona** | US$ 2 de entrada e US$ 10 de saída até 30/11/2026; US$ 4 e US$ 20 a partir de 1/12/2026 |

O Argon não sai nem na chave gratuita nem no plano Google AI Pro: só com cobrança ativada
na chave da API. Para a turma, o padrão é o 3.8 Flash na chave gratuita. O Argon fica como
demonstração no bloco de outros provedores, rodando numa chave paga do instrutor.

## Habilidades e cérebro

- `boas-vindas`: configura a segurança e o idioma, instala três habilidades (duas de
  honestidade e o cérebro), faz seis perguntas e guarda as respostas.
- `cerebro`: o caderno de memória longa, na versão simples do cérebro do Rafael. É um
  arquivo só, roda com o Python que já vem no Hermes e nada sai do computador.
- **Toda instalação usa o endereço completo** (`https://raw.githubusercontent.com/...`).
  O atalho `Rafaelrr5/...` quebra quando mais de 60 pedidos saem da mesma internet.

## Pendências antes de marcar a próxima oficina

1. Instalar com o guia num notebook Windows 11 de verdade, com antivírus ligado.
2. Testar o login com uma conta ChatGPT gratuita. A chave Gemini gratuita já foi testada.
