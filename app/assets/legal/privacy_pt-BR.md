**Esta é uma tradução fornecida apenas por conveniência. O texto em inglês é a versão juridicamente vinculante e tem prioridade sobre esta tradução.**

# Política de Privacidade do OpenRes

Versão {version}

Esta política aplica-se ao jogo OpenRes (aplicativo Android “OpenRes” e seu servidor) e explica quais dados pessoais o jogo utiliza, por quê, quem os recebe, como são protegidos e por quanto tempo são mantidos. O controlador dos dados é {operator}. Operamos o jogo na República da Croácia, onde fica nosso servidor, e seguimos a lei croata e o Regulamento Geral de Proteção de Dados da UE (GDPR).

## Em resumo

Usamos seus dados apenas para operar o jogo. Não os usamos para marketing ou publicidade, não os vendemos e não os fornecemos a terceiros, exceto conforme informado nesta política. Não há anúncios nem ferramentas de análise ou rastreamento no jogo.

## O que processamos e por quê

Quando outra base legal não for indicada abaixo, processamos dados para cumprir nosso contrato com você, ou seja, oferecer o jogo (art. 6(1)(b) do GDPR).

- **Conta:** nome da empresa, ID e endereço de e-mail da conta Google caso entre com o Google (nunca mostrados a outros jogadores), senha armazenada por hash seguro se houver e sessões de login. Necessários para disponibilizar a conta (art. 6(1)(b) do GDPR, execução do contrato).
- **País:** quando você possui um Campus, seu país é aquele onde ele se localiza no mapa (no mar, a mais de 370 km de qualquer costa, são águas internacionais). Antes disso, Cloudflare informa ao servidor o país do seu IP. O servidor mantém esse país junto à conta para mostrar a bandeira, os rankings por país e os marcadores de Campus no mapa afastado (art. 6(1)(f) do GDPR, interesse legítimo). A localização do celular não é usada para isso.
- **Dados do jogo:** Campus, hexágonos, fábricas, supervisores, itens armazenados, créditos, ordens do mercado, missões, conquistas, rankings e registro de atividades. As posições do Campus e dos hexágonos são locais que você escolheu no mapa; outros jogadores podem vê-las.
- **Sua localização (precisa):** o jogo acontece em um mapa real. O aplicativo usa a localização do celular apenas enquanto está aberto para mostrar o mapa ao redor. Ao realizar ações que dependem de onde você está (colocar, mover ou visitar o Campus, construir um hexágono), sua posição naquele momento é enviada ao servidor para conferir a distância, e a última posição é mantida para detectar saltos impossíveis (trapaça). Não coletamos localização com o aplicativo fechado nem criamos histórico de localização. O aplicativo explica isso antes de o Android solicitar a permissão. No Android, a localização vem dos serviços Google Play. Não usamos reconhecimento de atividades nem dados de saúde ou condicionamento físico.
- **Registro de atividades:** lista do que sua empresa fez (por exemplo, construir um hexágono ou vender itens), incluindo onde ocorreu, mantida por 7 dias para consulta no aplicativo.
- **Denúncias e moderação:** quando um jogador denuncia outro (por exemplo, nome ofensivo ou trapaça), guardamos a denúncia, registros de moderação e banimentos encerrados por até 1 ano para manter o jogo seguro (art. 6(1)(f) do GDPR). Banimentos permanentes são mantidos enquanto a conta existir. Moderadores podem alterar nomes ofensivos sem solicitar autorização.
- **Notificações:** as notificações enviadas pelo jogo ficam armazenadas no servidor (no máximo as últimas 200) para que seu celular possa recuperá-las, juntamente com um token de notificações push do seu celular. Para que uma notificação apareça imediatamente, mesmo quando o jogo estiver fechado, seu título e texto são enviados ao celular pelo Firebase Cloud Messaging do Google e, no iPhone, também pelo serviço de notificações push da Apple.
- **Formulário de contato:** a mensagem que você escreve e o endereço para resposta, para atendê-lo (art. 6(1)(f) do GDPR), mantidos até a solicitação ser resolvida e por no máximo 1 ano.
- **Verificação do aplicativo e aparelho:** o aplicativo solicita ao Google Play que confirme que é o aplicativo original distribuído pelo Google Play em um aparelho legítimo. Nosso servidor guarda o resultado (por exemplo, aprovação ou problema detectado pelo Play Protect) para proteger o jogo justo (art. 6(1)(f) do GDPR, interesse legítimo). Se a verificação falhar, ações como pesquisas e negociações no mercado ficam bloqueadas até aprovação. Você pode pedir uma revisão pelo formulário de contato.
- **Verificação do dispositivo iPhone:** O App Attest da Apple confirma que o aplicativo está sendo executado em um iPhone autêntico. O telefone recebe uma chave emitida pela Apple. Nosso servidor armazena apenas um identificador dessa chave e um contador para verificar se as solicitações vêm desse telefone. Ele nunca armazena informações que identifiquem seu dispositivo.
- **Verificações antitrapaça:** quando o jogo detecta um salto impossível de posição, falha na verificação do aplicativo/aparelho ou posição GPS simulada, o servidor guarda um registro breve (quando, o quê e onde) para os moderadores analisarem trapaças (art. 6(1)(f) do GDPR, interesse legítimo), por até 1 ano.
- **ID do aparelho:** versão irreversível em hash do ID Android para este aplicativo no seu celular, usada para reconhecer várias empresas no mesmo aparelho (uma pessoa, uma empresa; art. 6(1)(f) do GDPR, prevenção de trapaças). Não é usada para anúncios nem compartilhada. Mantida enquanto a conta existir.
- **Dados técnicos:** endereço IP, versões do aparelho e aplicativo e logs do servidor necessários à operação e proteção do serviço (art. 6(1)(f) do GDPR, interesse legítimo). Seu IP é usado para proteger o login e limitar solicitações e não é armazenado junto com a conta. Também contamos tipos, frequência e duração das solicitações por 30 dias, sem identificar jogadores ou IPs.

## Quem mais recebe os dados

- **Outros jogadores:** veem nome da empresa, nível do Campus, país, perfil público, rankings e posições do Campus e hexágonos no mapa. Sua localização pessoal nunca é mostrada.
- **OpenStreetMap** (OpenStreetMap Foundation, Reino Unido) fornece imagens do mapa diretamente ao celular, recebendo assim seu IP e a área visualizada (consulte a política de privacidade do OpenStreetMap).
- **Cloudflare** (Cloudflare, Inc., EUA) fica à frente do servidor e do site: todas as conexões passam por ele, que recebe seu IP e os dados transmitidos para proteger contra ataques e informar seu país. A verificação Turnstile também protege o formulário de contato do site (consulte a política de privacidade do Cloudflare).
- **ip-api.com** era utilizado pelas versões anteriores a 0.2.13 para identificar o país, e essas versões enviavam o IP ao serviço. Ele não recebe mais nada, e o jogo deixou de usá-lo a partir da versão 0.2.13.
- **Google** oferece serviços de localização e distribuição do aplicativo no Android e processa compra e pagamento; nunca vemos seus dados de pagamento. Se usar Google Play Games, o Google faz login e recebe suas conquistas (consulte a política de privacidade do Google).
- **Nossa hospedagem:** o servidor funciona em hardware próprio na Croácia. **Google** armazena nossos backups em nossa conta privada do Google Drive.
- **Autoridades:** somente quando exigido por lei.

Google e Cloudflare podem processar dados fora da União Europeia, inclusive nos EUA; OpenStreetMap tem sede no Reino Unido. Essas transferências se baseiam em decisão de adequação da UE (para os EUA, o Quadro de Privacidade de Dados UE-EUA para empresas certificadas) ou nas cláusulas contratuais-padrão da UE.

Não vendemos nem alugamos dados pessoais e não os compartilhamos para marketing (“we do not sell or share your personal information”, inclusive conforme leis estaduais de privacidade dos EUA, como a CCPA).

## Como protegemos seus dados

- Todas as conexões entre aplicativo e servidor são criptografadas (HTTPS/TLS).
- As senhas ficam armazenadas somente como hashes com salt; ninguém, nem nós, consegue lê-las.
- Sessões de login são assinadas e expiram; várias senhas incorretas causam bloqueio temporário.
- Outros jogadores recebem apenas um ID público aleatório, nunca seu ID interno de conta.
- Somente o operador acessa servidor e backups; as contas que os controlam usam autenticação em duas etapas.
- Cada jogador e endereço possui limite de solicitações por minuto, e cada ação tem seu próprio limite, evitando sobrecarga e abuso com scripts.
- Se ocorrer violação de dados pessoais com provável risco aos seus direitos, informaremos a autoridade croata de proteção de dados (AZOP) em até 72 horas; se o risco for alto, também avisaremos os jogadores afetados sem demora indevida.

## Por quanto tempo guardamos os dados

- Dados de conta e jogo: enquanto a conta existir.
- Registro de atividades: 7 dias. Denúncias, registros de moderação, verificações antitrapaça, banimentos encerrados e mensagens de contato: até 1 ano.
- Logs do servidor e backups: no máximo 30 dias.
- Quando você exclui a conta (no aplicativo: Configurações › Conta › Excluir conta, ou em https://resources.vrabac.eu/delete.html), sua empresa e todos os dados do jogo são excluídos. Contas com menos de 30 dias são excluídas imediatamente; as mais antigas, após uma espera de 30 dias, durante a qual entrar novamente cancela a exclusão (proteção contra erros e senhas roubadas). Após a exclusão, cópias em logs e backups desaparecem em até 30 dias. Registros de moderação e mensagens de contato ainda podem mencionar o nome da empresa até o limite de 1 ano; negociações do mercado permanecem para a outra empresa, sem identificar a sua. Não guardamos mais nada sobre contas excluídas.

## Seus direitos

Pelo GDPR, você pode solicitar acesso, correção, exclusão, restrição e portabilidade dos dados e se opor ao tratamento baseado em interesse legítimo. Pode excluir sua conta por conta própria a qualquer momento (veja acima). Para outros pedidos, use o formulário de contato. Você também pode reclamar a uma autoridade fiscalizadora, na Croácia a Agência de Proteção de Dados Pessoais (AZOP, azop.hr).

## Crianças

Você deve ter pelo menos 16 anos ou autorização de pai, mãe ou responsável; não coletamos conscientemente dados de crianças menores de 13 anos (também conforme a lei americana COPPA). Se acreditar que uma criança criou uma conta, entre em contato para que a excluamos.

## Alterações

Podemos alterar esta política a qualquer momento, por exemplo, ao usar novos serviços. A versão atual está sempre no jogo (Mais › Política de Privacidade) e em https://resources.vrabac.eu/privacy.html. Qualquer alteração aparece ao abrir o jogo: você pode aceitá-la e continuar ou recusá-la, caso em que o jogo se fecha.

## Contato

{contact}
