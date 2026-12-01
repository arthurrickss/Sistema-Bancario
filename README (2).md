# Banco Itaí — Projeto de Banco de Dados (MySQL)

Projeto acadêmico de um sistema bancário simples em MySQL, com cadastro de clientes, contas, movimentações, controle de transações e auditoria via triggers.

## Estrutura

```
.
├── DBBANCO.sql        # Tabelas, dados de exemplo, consultas, transações e triggers
├── usuariosBANCO.sql  # Usuários, role de DBA e permissões
└── README.md
```

## 🗄️ Modelo de dados

| Tabela              | Descrição                                                    |
|---------------------|--------------------------------------------------------------|
| `tb_clientes`       | Clientes do banco (nome e e-mail único)                      |
| `tb_contas`         | Contas vinculadas a um cliente (número, agência e saldo)     |
| `tb_movimentacoes`  | Depósitos, saques e PIX de cada conta                        |
| `auditoria_contas`  | Registro automático de INSERT e UPDATE em `tb_contas`        |
| `tb_transferencias `| Transferências e rastreio monetario                          |

Relacionamentos:

- `tb_contas.id_cliente` → `tb_clientes.id`
- `tb_movimentacoes.id_contas` → `tb_contas.id`

## ⚙️ Recursos demonstrados

- **Chaves primárias e estrangeiras** com `AUTO_INCREMENT`
- **Consultas com `INNER JOIN`** (clientes + contas)
- **Transações** com `START TRANSACTION`, `COMMIT` e `ROLLBACK`
- **Triggers de auditoria** (`trg_contas_ai` e `trg_contas_au`) que gravam os dados antigos e novos em JSON, junto com o usuário da conexão e data/hora
- **Controle de acesso** com usuários, role `r_dba` e `GRANT`

## Como executar

Pré-requisito: MySQL 8.0 ou superior (necessário para roles e funções JSON).

1. Crie o banco de dados:
   ```sql
   CREATE DATABASE IF NOT EXISTS itai;
   ```
2. Execute o script principal:
   ```bash
   mysql -u root -p < DBBANCO.sql
   ```
3. Crie os usuários e permissões:
   ```bash
   mysql -u root -p < usuariosBANCO.sql
   ```
4. Confira a auditoria:
   ```sql
   SELECT * FROM itai.auditoria_contas;
   ```

## Autores

- Arthur Santos
