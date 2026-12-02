<div align="center">
  <img src="web/images/logo.png" alt="Vértice Motors" width="520" />
  <h1>Vértice Motors</h1>
  <p><strong>Tecnologia que move negócios.</strong></p>
  <p>Plataforma web de catálogo e gestão de veículos.</p>
  <img src="https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java 17" />
  <img src="https://img.shields.io/badge/Jakarta_EE-11-333333?style=for-the-badge" alt="Jakarta EE 11" />
  <img src="https://img.shields.io/badge/MySQL-8-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL 8" />
  <img src="https://img.shields.io/badge/WildFly-Server-E34F26?style=for-the-badge" alt="WildFly" />
</div>

---

## Sobre o projeto

O Vértice Motors reúne uma vitrine automotiva para visitantes e clientes e uma área administrativa para manutenção do catálogo. O projeto utiliza Java, JSP, Servlets e persistência relacional via JDBC.

## Funcionalidades

| Área | Recursos identificados no código |
| --- | --- |
| Vitrine | Página inicial, catálogo de veículos disponíveis, filtros e detalhes |
| Clientes | Cadastro, autenticação e área do cliente |
| Administração | Cadastro, edição, exclusão e pesquisa de veículos |
| Imagens | Upload e disponibilização de imagens de veículos |
| Segurança | Filtro de autenticação, restrição administrativa e hash PBKDF2 de senhas |

O banco também prevê favoritos, solicitações, agendamentos e vendedores. A existência dessas tabelas não implica que os respectivos fluxos estejam implementados na interface.

## Arquitetura

```mermaid
flowchart LR
    A[Navegador] --> B[JSP e Servlets]
    B --> C[DAO e modelos Java]
    C --> D[(MySQL)]
    B --> E[Armazenamento de imagens]
```

## Tecnologias

Java 17 · Jakarta Servlet · JSP · JDBC · MySQL 8 · HTML · CSS · JavaScript · Apache Ant · NetBeans · WildFly

## Executando localmente

1. Instale JDK 17, NetBeans com suporte a aplicações web Ant, MySQL 8 e WildFly compatível com Jakarta EE 11 e Java 17.
2. Clone este repositório: `git clone https://github.com/SamSouz/Vertice-Motors.git`.
3. Importe `database/schema.sql` em um banco novo. O script inclui as marcas, mas não inclui contas ou veículos do backup original.
4. Baixe o [MySQL Connector/J](https://dev.mysql.com/downloads/connector/j/) e coloque o JAR em `lib/mysql-connector-j.jar`.
5. Configure as variáveis de ambiente abaixo no processo que inicia o WildFly. Crie uma conta MySQL local com permissões SELECT, INSERT, UPDATE e DELETE no banco `vertice_motors`.
6. Abra a raiz do projeto no NetBeans, associe o servidor WildFly, execute Clean and Build e depois Run.
7. Acesse o contexto configurado no servidor (normalmente `http://localhost:8080/VerticeMotors/`).

| Variável | Valor padrão / orientação |
| --- | --- |
| `VERTICE_DB_URL` | `jdbc:mysql://localhost:3306/vertice_motors?serverTimezone=America/Sao_Paulo` |
| `VERTICE_DB_USER` | `vertice_app` |
| `VERTICE_DB_PASSWORD` | Obrigatória; sem valor padrão |
| `VERTICE_UPLOAD_DIR` | `VerticeMotorsUploads` (prefira caminho absoluto gravável pelo servidor) |

Se o MySQL estiver na porta 3309, ajuste a URL. Reinicie o servidor após configurar o ambiente.

### Primeiro administrador

Gere um hash com a mesma implementação do sistema, em terminal interativo na raiz:

```sh
javac -d build/hash src/java/util/SenhaUtil.java tools/GerarHash.java
java -cp build/hash GerarHash
```

Execute no MySQL, substituindo o hash pelo valor gerado:

```sql
INSERT INTO usuarios (nome, email, senha_hash, perfil, ativo)
VALUES ('Administrador', 'admin@example.invalid', 'HASH_GERADO', 'ADMIN', 1);
```

Use uma senha forte e exclusiva. Cadastre veículos pelo painel administrativo para preencher o catálogo.

## Estrutura

```text
Vertice-Motors/
├── src/java/       # Servlets, DAO, modelos, conexão e utilitários
├── web/            # JSP, estilos, scripts e logotipo
├── nbproject/      # Configuração compartilhável do NetBeans
├── database/       # Esquema SQL sanitizado
├── docs/           # Documentação e espaço para capturas reais
├── lib/            # Instruções para dependência JDBC
├── tools/          # Utilitário de geração de hash
└── build.xml       # Compilação Ant
```

## Galeria

As capturas reais serão adicionadas após a execução local. Consulte [docs/screenshots](docs/screenshots/README.md).

## Estado do projeto

Código-fonte organizado para portfólio. A implantação e a homologação funcional desta versão ainda precisam ser realizadas em ambiente local. Consulte [notas de publicação](docs/PUBLICACAO.md).

---

<div align="center">
  <strong>Desenvolvido por Samuel Pereira de Souza</strong><br />
  <a href="https://github.com/SamSouz">GitHub</a>
</div>
