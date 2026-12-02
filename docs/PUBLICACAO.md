# Publicação e validação

- Credencial embutida substituída por variáveis de ambiente; altere a senha antiga se ela já foi compartilhada ou publicada.
- Backup original, registros de usuários, veículos e uploads não foram incluídos. Marcas foram preservadas.
- Removido servlet duplicado com rota /imagens/*; mantido ImagemServlet.
- Caminhos de upload configuráveis e referência JDBC relativa.
- Binários e configurações privadas excluídos. Nenhuma licença foi atribuída sem autorização.
- A revisão não constitui auditoria completa de segurança. Não foi realizada implantação no WildFly nem importação no MySQL.

## Checklist local

- [ ] Importar esquema em banco vazio.
- [ ] Configurar dependência, servidor e variáveis.
- [ ] Criar administrador e validar login/logout.
- [ ] Cadastrar, editar, filtrar e excluir veículo de teste.
- [ ] Validar upload, catálogo, detalhes e cadastro de cliente.
- [ ] Verificar acesso administrativo negado a clientes.
- [ ] Capturar telas reais e adicionar à galeria.

## GitHub

Clone o repositório existente em uma pasta separada. Copie os arquivos deste pacote para a raiz do clone, incluindo `.gitignore`, sem copiar ou apagar a pasta `.git`. Revise arquivos antigos que possam conter credenciais ou dados privados antes de publicar. O `.gitignore` não remove arquivos já rastreados nem limpa o histórico.

```sh
git status
git add .
git diff --cached --stat
git commit -m "Organiza projeto e documentacao do Vertice Motors"
git push
```

Se houver segredos no histórico remoto, revogue-os e trate a limpeza do histórico separadamente. Não force o push sem revisar o impacto.

Descrição sugerida: Plataforma web automotiva com catálogo de veículos, autenticação e gestão administrativa em Java e MySQL.

Tópicos sugeridos: java, jsp, servlets, mysql, wildfly, netbeans, automotive, jdbc.
