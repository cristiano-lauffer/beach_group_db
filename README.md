# beach_group_db

Scripts do banco MySQL do projeto BeachGroup (gerenciamento de quadras de beach tennis).

## Como criar o banco do zero

Execute os scripts como usuário administrador (ex.: `root`), **nesta ordem**:

| Ordem | Script | O que faz |
|---|---|---|
| 1 | `01_db/database.sql` | Cria o database `beach_group` |
| 2 | `02_users/usr_app_beach.sql` | Cria o usuário da aplicação `usr_app_beach` (senha `123456`) |
| 3 | `03_grants/usr_app_beach.sql` | Dá permissão de SELECT/INSERT/UPDATE/DELETE ao usuário |
| 4 | `04_tables/01_usuarios.sql` | Tabela de usuários |
| 5 | `04_tables/02_quadras.sql` | Tabela de quadras |
| 6 | `04_tables/03_reservas.sql` | Tabela de reservas (depende de usuários e quadras) |

> A ordem das tabelas importa: `reservas` tem chaves estrangeiras para `usuarios` e `quadras`.

A senha do usuário precisa ser a mesma da `ConnectionString` em
`beach_group_api/BeachGroupAPI/appsettings.json`.

## Tabelas

- **usuarios**: nome, e-mail (único), senha (hash BCrypt), `flg_admin`.
- **quadras**: nome, hora de início e fim de funcionamento, valor por hora.
- **reservas**: usuário, quadra, data, hora de início (reserva de 1h), valor. Não permite duas
  reservas na mesma quadra, data e hora (`uk_reserva_horario`).

## Já tenho o banco criado, preciso recriar?

Não. Se o banco já existe, basta aplicar o que mudou:

```sql
-- e-mail único (falha se já houver e-mails duplicados: apague os duplicados antes)
ALTER TABLE beach_group.usuarios ADD UNIQUE KEY uk_usuarios_email (nom_email);

-- se o usuário da aplicação foi criado com senha vazia
ALTER USER usr_app_beach IDENTIFIED BY '123456';
```
