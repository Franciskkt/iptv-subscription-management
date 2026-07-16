# Modelo Lógico

## Objetivo

Este documento descreve a estrutura lógica do banco de dados do projeto IPTV Subscription Management.

Cada tabela possui uma responsabilidade específica e os relacionamentos foram modelados seguindo princípios de normalização (3FN).

---

# Tabelas

## clientes

Armazena os dados cadastrais dos clientes.

**Campos**

- id_cliente (PK)
- nome
- telefone
- email
- cidade
- ativo
- data_cadastro
- observacoes

---

## produtos

Armazena os produtos comercializados.

**Campos**

- id_produto (PK)
- nome
- categoria
- descricao

---

## planos

Define os planos disponíveis para cada produto.

**Campos**

- id_plano (PK)
- id_produto (FK)
- nome
- duracao_dias
- valor_padrao

---

## servidores

Armazena os servidores IPTV utilizados.

---

## promocoes

Controla campanhas promocionais.

---

## status_assinatura

Lista os possíveis status da assinatura.

Exemplos:

- Ativa
- Bloqueada
- Cancelada

---

## assinaturas

Relaciona um cliente ao serviço contratado.

---

## renovacoes

Registra todo o histórico de renovações.

---

## formas_pagamento

Lista as formas de pagamento aceitas.

---

## pagamentos

Registra os pagamentos efetuados para cada renovação.