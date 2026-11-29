# BikeStore – Portfólio de Análise de Dados

Projeto de análise exploratória e de negócio sobre o banco de dados **BikeStore**, uma base de exemplo de uma fabricante e varejista de bicicletas, disponível no Kaggle. O objetivo foi entender a estrutura dos dados com SQL, levantar perguntas de negócio e responder a elas com um dashboard no Power BI.

## Sumário

- [Perguntas de negócio](#perguntas-de-negócio)
- [Análise exploratória dos dados](#análise-exploratória-dos-dados)
- [Análises rápidas com SQL](#análises-rápidas-com-sql)
- [Conclusão técnica sobre o SQL](#conclusão-técnica-sobre-o-sql)
- [Dashboard no Power BI](#dashboard-no-power-bi)
- [Principais conclusões](#principais-conclusões)

## Perguntas de negócio

As perguntas foram sugeridas pela IA a partir da estrutura do banco, e depois revisadas por mim:

1. **Desempenho de vendas por loja ao longo do tempo**: as vendas estão crescendo ou caindo? Qual a receita mensal por loja, o crescimento ano a ano e o ticket médio por pedido?
2. **Produtos e marcas que mais vendem**: quais são os 10 produtos com mais receita e os 10 mais vendidos? Há desconto em produtos que já vendem bem?
3. **Desempenho da equipe de vendas**: quem vende mais, e a diferença se explica pelo volume de pedidos ou pelo valor médio? Há risco de concentração em poucos funcionários?
4. **Comportamento dos clientes**: quais são os clientes recorrentes e quais compram poucas vezes? Quais clientes estão em risco de parar de comprar? De quais cidades e estados vêm a maioria dos clientes?

## Análise exploratória dos dados

Antes de qualquer análise, o primeiro passo foi entender o banco. Criei o diagrama de relacionamentos, pois o projeto não tinha um, e depois mapeei cada tabela, campo, tipo de dado e relacionamento.

As informações foram organizadas em uma planilha de dicionário de dados, disponível aqui: [pasta do Excel](https://github.com/VictorNeves25/BikeStore---Portfolio/tree/main/Excel).

Os scripts SQL usados na exploração estão aqui: [pasta de queries](https://github.com/VictorNeves25/BikeStore---Portfolio/tree/main/Banco%20de%20Dados).

Principais achados dessa etapa:

- Descrição de cada tabela da base.
- Período coberto pelos dados.
- Vendas por funcionário em 2019.
- Vendas por região e cidade, com 188 registros.
- Comparação entre o primeiro ano (2009) e o último ano (2019).
- Total de pedidos realizados em 2019.

![Comparação entre o primeiro e o último ano da base](Imagens/Insight%20compara%C3%A7%C3%A3o%20do%20primeiro%20ano%20e%20o%20%C3%BAltimo%20ano%20mensurado%20em%202019.png)

## Análises rápidas com SQL

### 1. Quantidade de registros por tabela

Usei uma consulta com `UNION ALL` para reunir, em um único resultado, a contagem de registros de cada tabela.

![Quantidade de registros por tabela](Imagens/Analisando%20tabelas.png)

[Ver query](Banco%20de%20Dados/Analisando%20tabelas.sql)

### 2. Período dos dados

Com `MIN` e `MAX` na data dos pedidos, identifiquei que a base vai de 2009 a 2019.

![Range de datas da base](Imagens/Analisando%20range%20de%20datas.png)

[Ver query](Banco%20de%20Dados/Analisando%20range%20de%20datas.sql)

### 3. Vendas por funcionário em 2019

![Vendas por funcionário em 2019](Imagens/Analise%20de%20vendas%20por%20funcion%C3%A1rios%20em%202019.png)

[Ver query](Banco%20de%20Dados/Analise%20de%20vendas%20por%20funcion%C3%A1rios%20em%202019.sql)

### 4. Vendas por região e cidade em 2019

Esta consulta retorna 188 registros, um por combinação de região e cidade.

![Vendas por região e cidade](Imagens/Analise%20de%20vendas%20por%20regi%C3%A3o-cidade%2C%20total%20de%20188%20registros.png)

[Ver query](Banco%20de%20Dados/Analise%20de%20vendas%20por%20regi%C3%A3o-cidade%2C%20total%20de%20188%20registros.sql)

### 5. Comparação entre 2009 e 2019

Aqui comparei o faturamento do primeiro ano da base (2009) com o último (2019).

![Comparação entre 2009 e 2019](Imagens/Insight%20compara%C3%A7%C3%A3o%20do%20primeiro%20ano%20e%20o%20%C3%BAltimo%20ano%20mensurado%20em%202019.png)

[Ver query](Banco%20de%20Dados/Insight%20compara%C3%A7%C3%A3o%20do%20primeiro%20ano%20e%20o%20%C3%BAltimo%20ano%20mensurado%20em%202019.sql)

### 6. Total de pedidos em 2019

![Total de pedidos em 2019](Imagens/Total%20de%20pedidos%20feitos%20em%202019.png)

[Ver query](Banco%20de%20Dados/Total%20de%20pedidos%20feitos%20em%202019.sql)

## Conclusão técnica sobre o SQL

O SQL permite analisar, extrair, manipular e exibir dados de forma rápida, conectando-se diretamente à fonte. Porém, ele não é dinâmico nem visual. Cada nova forma de olhar os dados exige reescrever a consulta, e os resultados aparecem sempre como tabelas.

Minha conclusão é que o SQL deve ser usado para explorar e validar o banco antes de escolher outra ferramenta, como o Power BI. A escolha da ferramenta depende da necessidade de cada projeto, e não existe uma ferramenta melhor em todos os casos.

## Dashboard no Power BI

Com a validação feita no SQL, desenvolvi um dashboard no Power BI para responder às perguntas de negócio de forma interativa. O projeto tem 4 páginas de análise e 2 páginas usadas como tooltip, além de uma tabela de datas (`Dim_date`) criada no Power Query.

- [Dashboard online](https://app.powerbi.com/view?r=eyJrIjoiNTFmNWI3YjItOWM1Yi00YTg2LTllMTUtMDJlY2Q1N2E0Mjc4IiwidCI6IjY1OWNlMmI4LTA3MTQtNDE5OC04YzM4LWRjOWI2MGFhYmI1NyJ9)
- [Arquivo .pbix](Power%20BI/BikeStore.pbix)

## Principais conclusões

### 1. Desempenho geral da loja

Na página **Store**, é possível ver que a receita caiu cerca de 97,25% entre 2009 e 2019. Ao passar o mouse sobre o gráfico **Revenue by Month**, a tooltip mostra os valores de cada mês.

![Página Store](Imagens/1.png)

### 2. Produtos

Na página **Products** estão os 10 produtos que mais geraram receita e os 10 mais vendidos. Também é possível ver detalhes no gráfico **Sales Qty**.

[Conclusão sobre reposição de estoque: escreva após cruzar a tabela de estoque com o ritmo de vendas]

![Página Products](Imagens/3.png)

### 3. Equipe de vendas

Na página **Employees**, o funcionário que mais gera receita também é o que mais realiza vendas. Dois funcionários concentram **31,28% da receita total**, o que representa risco caso um deles, ou os dois, deixe a empresa.

![Página Employees](Imagens/5.png)

### 4. Clientes

Na página **Customers**, apliquei a metodologia RFM (Recência, Frequência e Valor Monetário) para separar clientes recorrentes dos que compram eventualmente e identificar clientes com risco de parar de comprar.

![Página Customers](Imagens/6.png)

Os arquivos das queries e do dashboard estão disponíveis no repositório.

## Ferramentas e linguagens utilizadas
<div style="display: inline_block">
    <img align="center" alt="SQL" height="40" width="40" src="https://github.com/BruceFonseca/ferramentas/blob/main/logo.png?raw=true">
    <img align="center" alt="Power BI" height="40" width="40" src="https://github.com/BruceFonseca/ferramentas/blob/main/1200px-New_Power_BI_Logo.svg.png?raw=true">
    <img align="center" alt="Power BI" height="40" width="40" src="https://img.icons8.com/color/96/microsoft-excel-2019--v1.png">  
</div>
