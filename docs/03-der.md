# DER - Diagrama Entidade-Relacionamento

## Objetivo

Este documento descreve o DER (Diagrama Entidade-Relacionamento) do projeto IPTV Subscription Management.

O diagrama foi desenvolvido utilizando a ferramenta dbdiagram.io e representa a estrutura lógica do banco de dados.

---

## Entidades

- Clientes
- Produtos
- Planos
- Servidores
- Promoções
- Status da Assinatura
- Assinaturas
- Renovações
- Formas de Pagamento
- Pagamentos

---

## Relacionamentos

- Um cliente possui uma ou mais assinaturas.
- Cada assinatura possui um status.
- Uma assinatura pode possuir várias renovações.
- Cada renovação pertence a um plano.
- Cada renovação utiliza um servidor.
- Uma renovação pode utilizar uma promoção.
- Cada renovação pode possuir um ou mais pagamentos.
- Cada pagamento possui uma forma de pagamento.

---

## Normalização

O modelo foi desenvolvido seguindo os princípios da Terceira Forma Normal (3FN), reduzindo redundâncias e garantindo integridade referencial.

---

## Arquivos

- images/IPTV Subscription Management - DER v1.0.png
- docs/IPTV Subscription Management - DER v1.0.pdf