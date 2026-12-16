# SQL e Logs no Linux: Análise de Dados de um Aplicativo de Táxi

Projeto de análise de logs no terminal Linux e de consultas SQL em PostgreSQL, desenvolvido durante o bootcamp de QA da TripleTen. O cenário é o de um aplicativo de táxi (dados de corridas de Chicago), com problemas reportados pela equipe de desenvolvimento.

## Objetivo

Investigar problemas do aplicativo usando duas habilidades essenciais de QA: busca e filtragem de logs no Linux e validação de dados com SQL.

## Parte 1: Logs no Linux

- **Busca por IP:** localizar, em todos os arquivos de log de dezembro de 2019, as requisições vindas de endereços que começam com `233.201.` (sem saber o dia em que o problema ocorreu)
- **Isolamento de erros:** separar as requisições com erro 400 e 500 do dia 30/12/2019 em arquivos distintos, organizados em diretórios

**Resultado:** a busca recursiva encontrou 2 requisições (18/12: `DELETE /events` com status 403, e 21/12: `PATCH /users` com status 400).

Comandos: [`comandos-linux.sh`](comandos-linux.sh)

## Parte 2: Consultas SQL

| Tarefa | Técnica | Resultado |
|---|---|---|
| Quantidade de carros disponíveis | `COUNT` | 5.529 carros na base, contra 10.550 planejados |
| Empresas com menos de 100 carros | `GROUP BY`, `HAVING`, `ORDER BY` | 51 empresas abaixo de 100 carros |
| Classificação do clima por hora (05/11/2017) | `CASE`, `LIKE`, filtro por período | 24 horas classificadas: 8 com clima ruim (chuva ou tempestade) e 16 com clima bom |
| Corridas por empresa (15 e 16/11/2017) | `INNER JOIN`, `GROUP BY`, `CAST` | 64 empresas, com a maior tendo 19.558 corridas |

Consultas: [`consultas.sql`](consultas.sql)

## Ferramentas

- **Linux (terminal):** `cd`, `mkdir`, `grep` (com recursividade), redirecionamento de saída (`>`), `wc`, `head` e `tail`
- **PostgreSQL** (`psql`)

## O que aprendi

- Filtrar grandes volumes de logs com `grep`, expressões regulares e redirecionamento de saída
- Navegar e organizar arquivos e diretórios em um servidor remoto
- Escrever consultas SQL com agregação (`COUNT`, `GROUP BY`, `HAVING`), junção de tabelas (`JOIN`) e lógica condicional (`CASE`)
- Relacionar tabelas sem chave direta, usando data e hora
- Usar dados para apoiar a investigação de bugs (por exemplo, conferir o cálculo de um coeficiente de preço com o clima)

## Melhorias Possíveis

- Usar padrões mais específicos no `grep` (por exemplo, `' 400 '` com espaços, para não capturar números dentro de outros campos) e escapar os pontos em endereços IP
- Criar um script único (shell) que execute toda a investigação de logs
- Parametrizar as consultas por período


