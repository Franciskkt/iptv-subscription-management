# 📋 Levantamento de Requisitos

## Projeto

**IPTV Subscription Management System**

---

## Objetivo

Desenvolver um sistema para gerenciamento de clientes, assinaturas IPTV, planos, servidores, promoções, renovações e pagamentos.

Este projeto será utilizado como portfólio para demonstrar conhecimentos em:

- Arquitetura de Dados
- PostgreSQL
- SQL
- Python
- Power BI
- Git e GitHub

---

# Regras de Negócio

## Clientes

Cada cliente possui:

- Nome
- Telefone
- Usuário IPTV
- Data de cadastro
- Observações

Um cliente pode realizar várias renovações ao longo do tempo.

---

## Planos

Os planos disponíveis são:

- Mensal
- Trimestral
- Semestral
- Anual

Cada plano possui:

- Nome
- Valor
- Duração em dias

---

## Servidores

Cada servidor deve possuir:

- Nome
- Fornecedor
- Custo por cliente

---

## Promoções

Cada promoção deve registrar:

- Nome
- Data inicial
- Data final
- Descrição

Uma renovação pode ou não utilizar uma promoção.

---

## Assinaturas

Cada cliente possui uma assinatura.

Status possíveis:

- Ativa
- Bloqueada
- Cancelada

---

## Renovações

Cada renovação registra:

- Plano utilizado
- Servidor
- Promoção (opcional)
- Data de início
- Data de vencimento
- Valor da venda
- Custo do servidor

---

## Pagamentos

Cada renovação gera um pagamento contendo:

- Valor pago
- Data do pagamento
- Forma de pagamento

---

# Indicadores Esperados

O sistema deverá responder perguntas como:

- Quantos clientes ativos existem?
- Quais clientes vencem hoje?
- Quais clientes vencem esta semana?
- Qual plano é o mais vendido?
- Qual servidor possui mais clientes?
- Qual promoção gerou mais renovações?
- Qual o faturamento mensal?
- Qual o lucro mensal?