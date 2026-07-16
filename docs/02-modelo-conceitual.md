# 🏗️ Modelo Conceitual

## Objetivo

O Modelo Conceitual descreve as principais entidades do sistema e como elas se relacionam, sem considerar detalhes técnicos do banco de dados.

---

# Entidades

## Cliente

Representa o assinante do serviço IPTV.

### Informações

- Nome
- Telefone
- Usuário IPTV
- Data de cadastro
- Observações

---

## Plano

Representa os planos comercializados.

### Informações

- Nome
- Valor
- Duração

---

## Servidor

Representa o servidor IPTV utilizado na assinatura.

### Informações

- Nome
- Fornecedor
- Custo por cliente

---

## Promoção

Representa campanhas promocionais.

### Informações

- Nome
- Data de início
- Data final
- Descrição

---

## Assinatura

Representa o vínculo entre o cliente e o serviço.

### Informações

- Cliente
- Status

---

## Renovação

Representa cada ciclo da assinatura.

### Informações

- Plano
- Servidor
- Promoção (opcional)
- Data de início
- Data de vencimento
- Valor da venda
- Custo do servidor

---

## Pagamento

Representa o pagamento de uma renovação.

### Informações

- Valor pago
- Data do pagamento
- Forma de pagamento

---

# Relacionamentos

Cliente
↓
Assinatura
↓
Renovação
↓
Pagamento

Renovação
↓
Plano

Renovação
↓
Servidor

Renovação
↓
Promoção