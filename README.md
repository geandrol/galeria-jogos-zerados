# Galeria de Jogos Zerados — Geandro Araújo

1. Crie um projeto gratuito em https://supabase.com/dashboard.
2. Em Authentication > Users, adicione seu usuário com e-mail e senha e confirme o e-mail. Copie seu UUID. Desative novos cadastros públicos em Authentication (configurações de autenticação).
3. Abra setup.sql e substitua o UUID todo de zeros pelo UUID do administrador. Execute o SQL no SQL Editor. Não execute com o UUID de exemplo.
4. Em Connect ou Project Settings > API Keys, copie a Project URL e a chave publishable (ou anon pública). Preencha config.js. Nunca use service_role ou secret key.
5. Envie index.html e config.js para um repositório GitHub. Na Vercel importe o repositório, selecione Other, sem build, e publique. Não é necessário Node ou backend.
6. Abra o site, entre como administrador, cadastre um jogo e confira se ele aparece em janela anônima sem botões de edição. Teste editar/excluir e exportar backup.

As capas novas são convertidas para WebP (até 600 px e cerca de 135 KB de imagem binária) e guardadas em base64 no PostgreSQL. Isso aumenta o tamanho em cerca de 33%. O backup antigo pode ser importado; observações antigas são descartadas por privacidade. A importação é sequencial e pode ser parcial caso algum registro falhe. Todos os dados cadastrados na galeria são públicos, inclusive observações. Não inclua informações privadas. O plano grátis pode ser pausado por inatividade. Faça backups periódicos.

A versão online requer conexão de internet. O projeto não foi conectado a uma conta Supabase real durante sua criação.
