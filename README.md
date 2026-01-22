# Ambiente PostgreSQL para Beecrowd

Ambiente PostgreSQL configurado com Docker para praticar exercícios de SQL do Beecrowd.

## 📋 Pré-requisitos

- [Docker](https://www.docker.com/get-started) instalado
- [Docker Compose](https://docs.docker.com/compose/install/) instalado

## 🚀 Como Usar

### 1. Iniciar o PostgreSQL

```bash
docker-compose up -d
```

Este comando irá:
- Baixar a imagem do PostgreSQL 15 (se necessário)
- Criar e iniciar o container
- Executar automaticamente o script `init.sql` para criar a tabela `customers` com dados de exemplo

### 2. Verificar se está rodando

```bash
docker-compose ps
```

Você deve ver o container `beecrowd-postgres` com status `Up`.

### 3. Conectar ao PostgreSQL

**Opção 1: Via Docker (linha de comando)**
```bash
docker-compose exec postgres psql -U postgres -d beecrowd
```

**Opção 2: Via cliente externo (DBeaver, pgAdmin, etc.)**
- Host: `localhost`
- Porta: `5432`
- Usuário: `postgres`
- Senha: `postgres`
- Database: `beecrowd`

### 4. Executar queries SQL

Após conectar, você pode executar queries. Por exemplo:

```sql
-- Ver todas as tabelas
\dt

-- Ver todos os clientes
SELECT * FROM customers;

-- Clientes do Rio Grande do Sul
SELECT * FROM customers WHERE state = 'RS';

-- Clientes com crédito acima de 1000
SELECT name, credit_limit FROM customers WHERE credit_limit > 1000;

-- Clientes por estado
SELECT state, COUNT(*) as total FROM customers GROUP BY state;
```

## 📊 Tabelas Disponíveis

### customers

| Coluna | Tipo | Descrição |
|--------|------|-----------|
| id | INTEGER | ID do cliente (chave primária) |
| name | VARCHAR(255) | Nome do cliente |
| street | VARCHAR(255) | Endereço |
| city | VARCHAR(100) | Cidade |
| state | CHAR(2) | Estado (UF) |
| credit_limit | NUMERIC(10,2) | Limite de crédito |

**Dados de exemplo:**
- 5 clientes cadastrados
- Estados: RS, MG, RJ
- Limites de crédito variando de R$ 700,00 a R$ 4.250,25

## 🛠️ Comandos Úteis

### Parar o PostgreSQL
```bash
docker-compose stop
```

### Reiniciar o PostgreSQL
```bash
docker-compose restart
```

### Ver logs
```bash
docker-compose logs -f postgres
```

### Parar e remover o container (mantém os dados)
```bash
docker-compose down
```

### Parar e remover tudo (incluindo dados)
```bash
docker-compose down -v
```

### Resetar o banco de dados
Se você quiser resetar o banco para o estado inicial:
```bash
docker-compose down -v
docker-compose up -d
```

## 📝 Adicionando Novas Tabelas

Você pode adicionar novas tabelas de duas formas:

### 1. Editando o init.sql (requer reset do banco)
Adicione suas tabelas no arquivo `init.sql` e execute:
```bash
docker-compose down -v
docker-compose up -d
```

### 2. Executando SQL diretamente (temporário)
Conecte ao banco e execute seus comandos CREATE TABLE normalmente.

## 🔍 Comandos PostgreSQL Úteis

Dentro do psql:

```sql
\dt              -- Listar tabelas
\d customers     -- Descrever estrutura da tabela customers
\l               -- Listar databases
\q               -- Sair do psql
```

## 💡 Dicas para Beecrowd

1. **Teste suas queries localmente** antes de submeter no Beecrowd
2. **Atenção ao formato de saída** - o Beecrowd é sensível a espaços e quebras de linha
3. **Use ORDER BY** quando necessário para garantir a ordem correta dos resultados
4. **Cuidado com NULL** - alguns exercícios testam tratamento de valores nulos

## 🐛 Troubleshooting

### Porta 5432 já está em uso
Se você já tem outro PostgreSQL rodando, altere a porta no `docker-compose.yml`:
```yaml
ports:
  - "5433:5432"  # Mude 5432 para 5433 (ou outra porta livre)
```

### Container não inicia
Verifique os logs:
```bash
docker-compose logs postgres
```

### Esqueci a senha
As credenciais padrão estão no arquivo `.env`:
- Usuário: `postgres`
- Senha: `postgres`
- Database: `beecrowd`

## 📚 Recursos Adicionais

- [Documentação PostgreSQL](https://www.postgresql.org/docs/)
- [Beecrowd SQL](https://www.beecrowd.com.br/judge/pt/search?q=&sort=problems.id&direction=asc&category=9)
- [Tutorial SQL](https://www.w3schools.com/sql/)

---

**Bons estudos! 🚀**
