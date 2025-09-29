A aplicação deve facilitar a consulta de tickets e extrair o conteúdo das mensagens (campo Body) de cada ticket, limpando formatação HTML e convertendo para UTF-8, para compor o histórico de conversação entre cliente e agente para fins de base de conhecimento em LLM.[^1][^2]

### Objetivo do Produto

Extrair o histórico de mensagens de tickets de suporte para reconstruir o diálogo cliente <-> agente, padronizando os textos das mensagens para posterior ingestão por modelos LLM.[^2][^1]

### Funcionalidades Principais

- Interface simples em ambiente Windows, escrita em C\#, que solicita ao utilizador o número do ticket a consultar.[^1]
- Conexão à base de dados SQL Server e consulta das três tabelas envolvidas:
    - **Tickets:** tabela principal, chave 1:N para as mensagens.[^1]
    - **InboundMessages:** mensagens do cliente relacionadas ao ticket.[^1]
    - **OutboundMessages:** mensagens do agente DHL relacionadas ao ticket.[^1]
- Para cada ticket selecionado, ler todos os registos das tabelas de mensagens associadas e extrair apenas os campos essenciais para reconstrução do diálogo:
    - **Body:** texto da mensagem (em HTML, codificações variáveis).[^2]
    - Identificador do remetente (determinar se é cliente ou agente pelo tipo de tabela).[^1]
- Limpeza dos corpos das mensagens:
    - Remover toda formatação HTML e tags.[^2]
    - Detectar e converter encoding/codepage do texto para UTF-8.
    - Eliminar meta-informações/cabeçalhos desnecessários.
- Apresentação do histórico reconstruído no formato de diálogo:
    - Mensagens Inbound: prefixar com "cliente:"
    - Mensagens Outbound: prefixar com "agente-dhl:"


### Exemplo de Output Esperado

```
cliente: eu tenho um problema
agente-dhl: qual é a carta de porte?
cliente: é o numero 2938382332 que está bloqueada na alfândega.
agente-dhl: falta a fatura do expedidor
```

A aplicação deve respeitar a sequência cronológica das mensagens para manter o contexto do diálogo.[^1]

### Requisitos Técnicos

- Linguagem: C\# .net >= 8 , ambiente Windows Forms.
- Conexão SQL: Utilizar `System.Data.SqlClient` (ou adequado .NET/ADO.NET).
- Limpeza HTML: Utilizar biblioteca como HtmlAgilityPack para parsing HTML.
- Conversão de encoding: Detectar encoding (ex: Windows-1252, ISO-8859-1, UTF-8) e converter para UTF-8.
- Interface:
    - Input: Campo para introdução do número do ticket.
    - Output: Área de texto exibindo o diálogo reconstruído.
- Modularidade para futura integração em pipeline de ingestão LLM.


### Estrutura das Tabelas

- **Tickets**: ID, dados do ticket principal e relação com mensagens.
- **InboundMessages**: ID, TicketID, Body, meta-dados, timestamps.
- **OutboundMessages**: ID, TicketID, Body, meta-dados, timestamps.[^1]


### Considerações de Implementação

- Suporte para mensagens com conteúdo HTML inconsistentes.
- Foco na precisão da ordem do diálogo e na remoção de ruído textual.
- Possibilidade de incorporar logs para troubleshooting conversões de encoding.

Este documento cobre os principais requisitos do produto e pode ser expandido para detalhamento técnico ou wireframe visual conforme necessário.[^2][^1]

### Credenciais de Acesso ao SQL Server

- As credenciais e o servidor estão configurados no ficheiro .env da raiz do projeto

[^1]: mailflow.sql

[^2]: msg.txt

