# Silvaaxcraft — Neon Cyan

Projeto responsivo para Minecraft Bedrock: início, categoria Bedrock, detalhes de publicação, favoritos locais, menu lateral e Painel ADM.

## O que já está implementado
- Tema escuro com ciano neon, responsivo para celular e desktop.
- Cards em carrossel horizontal na página inicial e grade de duas colunas no celular.
- Categoria Bedrock: Texturas, Addons, Holoprints, Mundos e Outros.
- Página individual com banner, capa, versão, tamanho, descrição, Baixar arquivo e Exportar.
- Exportar usa o compartilhamento de arquivos do Android quando suportado. O sistema operacional/aplicativo decide os destinos disponíveis; não é possível forçar a abertura direta do Flarial ou Minecraft em todos os aparelhos.
- Favoritos salvos no dispositivo.
- Painel ADM com senha validada no servidor, publicação de arquivos e imagens, foto de perfil e links Discord/TikTok/YouTube.
- Sem Java e sem campo de e-mail.

## Configuração obrigatória para publicar
O projeto usa Vercel Functions + Supabase para que senha, publicações e uploads não dependam de dados guardados apenas no navegador.

1. Crie um projeto no Supabase.
2. Abra SQL Editor e execute o conteúdo de `supabase.sql`.
3. Em Storage, crie um bucket público chamado `site-assets`.
4. Na Vercel, importe este repositório e adicione estas Environment Variables:
   - `SUPABASE_URL` = Project URL do Supabase.
   - `SUPABASE_SERVICE_ROLE_KEY` = service_role key do Supabase (nunca coloque no código do navegador nem publique em repositório).
   - `ADMIN_PASSWORD` = `20271190` (a senha solicitada; altere se desejar uma senha mais forte).
   - `SESSION_SECRET` = uma chave aleatória longa, exclusiva, com pelo menos 32 caracteres.
5. Faça Redeploy após salvar as variáveis.

**Importante:** não publique `SUPABASE_SERVICE_ROLE_KEY` em arquivo público, GitHub ou no frontend. Configure somente nas variáveis privadas da Vercel.

## Deploy
Envie todos os arquivos e pastas deste projeto para a raiz do repositório GitHub conectado à Vercel. O `vercel.json` já está incluído. Depois de configurar Supabase e as variáveis de ambiente, faça o deploy.

## Limitações honestas
- O arquivo de download precisa ser compatível com o Minecraft Bedrock/Flarial instalado no dispositivo.
- O botão Exportar abre o compartilhamento nativo quando o navegador permite. O site não pode obrigar o Android a mostrar um app específico se ele não aceitar aquele formato.
- Favoritos são locais por navegador/dispositivo.
- O painel está preparado para adicionar e excluir publicações. Para alterar uma publicação existente, uma próxima iteração pode incluir formulário de edição.
