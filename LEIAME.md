# Sistema Iuzak's Brownie — app online (passo a passo)

Resultado: um endereço seu (ex.: sistema-iuzaks.netlify.app), com login por e-mail e senha.
Abre igual no computador e no celular, com os mesmos dados nos dois. Dá para "instalar" na tela inicial do celular.

Tempo: uns 20 minutos. Custo: os planos gratuitos do Supabase e do Netlify costumam bastar para uso de uma pessoa, mas confira os limites atuais nos sites deles.

## 1. Criar o banco (Supabase)
1. Entre em https://supabase.com e crie uma conta e um projeto (guarde a senha do banco; escolha a região mais próxima, ex.: São Paulo).
2. No projeto, abra **SQL Editor > New query**, cole TODO o conteúdo do arquivo `supabase.sql` e clique **Run**.
3. Abra **Authentication > Users > Add user > Create new user**: coloque seu e-mail e uma senha forte, marque "Auto Confirm User".
4. Ainda em Authentication (**Sign In / Providers**), desligue **Allow new users to sign up** (assim ninguém além de você cria conta).
5. Abra **Project Settings > API**. Copie a **Project URL** e a chave **anon public**.

## 2. Configurar o app
Abra o arquivo `config.js` num editor de texto (Bloco de Notas serve) e troque os dois textos pelos valores copiados. Salve.
(A chave anon é pública por desenho; quem protege seus dados é o login e as regras do banco do passo 1.)

## 3. Colocar no ar
Opção mais simples: https://app.netlify.com/drop — arraste a PASTA inteira (a que contém `index.html`) para a página. Em segundos você recebe o endereço.
Serve também Vercel, Cloudflare Pages ou GitHub Pages: é só publicar a pasta como site estático.

## 4. Primeiro acesso
1. Abra o endereço e entre com o e-mail e a senha do passo 1.3.
2. Para levar os dados do sistema atual: no sistema antigo (no navegador onde você sempre usou) clique **⬇ Backup** no topo e guarde o arquivo. No app novo, clique **Importar** e escolha esse arquivo.
3. No celular: abra o endereço, menu do navegador > **Adicionar à tela inicial**.

## Como funciona a sincronização
- Cada alteração é salva no aparelho e enviada ao banco após ~1 segundo. O selo no topo mostra "sincronizado".
- Ao voltar para a aba/aplicativo, o sistema busca a versão mais nova. Evite editar nos dois aparelhos ao mesmo tempo: vale a última versão salva.
- Sem internet, continua funcionando e envia quando voltar.
- **Backup** baixa um arquivo .json com tudo. Faça um de vez em quando. O banco também guarda cópias automáticas (veja `supabase.sql`).
- **Sair** desconecta este aparelho.

## Se algo der errado
- "Não consegui carregar": confira `config.js` e se o `supabase.sql` rodou sem erro.
- "E-mail ou senha incorretos": confira o usuário criado no passo 1.3.
- Tela de aviso vermelha: use "Limpar dados deste navegador e recarregar" (seus dados continuam no banco).
