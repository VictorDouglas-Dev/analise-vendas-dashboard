# Projeto de Análise de Vendas

Este projeto apresenta uma Análise Executiva de Vendas focada em identificar padrões de receita, performance de produtos e distribuição geográfica.

## Perguntas de Negócio
1. Qual o total de vendas (receita) por mês?
2. Quais são os produtos mais vendidos?
3. Qual o desempenho de vendas por região?
4. Qual a distribuição de vendas por segmento de cliente?

## Ferramentas Utilizadas
- Power BI (DAX, Power Query)
- MySQL: Utilizado para a extração, tratamento de dados e estruturação do modelo dimensional (Star Schema).

## Insights do Projeto
O dashboard permite visualizar a performance mensal, identificar os produtos com maior saída e analisar a segmentação dos clientes (Consumer, Corporate, Home Office), auxiliando na tomada de decisão estratégica.

## Visualização do Dashboard
![Dashboard de Vendas](assets/dashboard-vendas.jpg)

## Processamento de Dados (SQL)
Os scripts contidos na pasta `/queries` foram desenvolvidos para:
- **Limpeza de Dados:** Conversão de formatos de data para garantir a integridade temporal nas análises.
- **Modelagem Dimensional:** Estruturação dos dados em um modelo *Star Schema* (tabelas dimensão e fato), otimizando a performance e o relacionamento entre as entidades no Power BI.

## Regras de Negócio (DAX)
Para a criação dos indicadores de performance, foram desenvolvidas medidas específicas utilizando DAX para garantir a precisão nas análises:
- **Total Vendas:** Agregação da receita bruta.
- **Total Pedidos:** Contagem volumétrica de vendas realizadas.
- **Ticket Médio:** Cálculo do valor médio por transação, tratando possíveis erros de divisão para maior robustez.

## Fonte dos Dados
Dataset de amostra de vendas obtido na plataforma Kaggle (utilizado para fins educacionais).