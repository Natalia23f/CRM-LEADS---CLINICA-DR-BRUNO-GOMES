# CRM de Leads — GitHub Pages + Supabase

O site é só HTML (hospedado no GitHub Pages). Login e banco de dados ficam no Supabase.

## 1. Criar o projeto no Supabase
1. Em https://supabase.com crie um projeto. Em *Region*, escolha **South America (São Paulo)**.
2. Abra **SQL Editor > New query**, cole o conteúdo de `supabase.sql` e clique em **Run**.

## 2. Travar o cadastro (IMPORTANTE)
Como o site é público, qualquer pessoa poderia criar uma conta e ler os leads.
- **Authentication > Sign In / Providers** (ou *Providers > Email*): **desligue "Allow new users to sign up"**.
- Crie os usuários à mão em **Authentication > Users > Add user > Create new user**, marcando **Auto Confirm User**.

## 3. Configurar o site
Em **Project Settings > API**, copie a **Project URL** e a chave **publishable** (ou *anon*) e cole em `config.js`.
Essa chave pode ficar pública. **Nunca** coloque a chave *secret* / *service_role*.

## 4. Publicar no GitHub
1. Crie um repositório e envie estes arquivos: `index.html`, `config.js`, `supabase.sql`, `LEIAME.md`.
2. **Settings > Pages > Build and deployment**: *Deploy from a branch*, branch `main`, pasta `/ (root)`.
3. O endereço será `https://SEU-USUARIO.github.io/NOME-DO-REPO/`.

## 5. Trazer os leads antigos
No arquivo antigo clique em **Baixar backup**. No sistema novo, **Importar backup** e escolha o `.json`.

## Como o login funciona
- A sessão fica só na aba (`sessionStorage`): fechou a aba ou o navegador, a senha é pedida de novo. Atualizar a página não desloga.
  Para pedir a senha até ao atualizar, troque `persistSession:true` por `persistSession:false` em `index.html`.
- Após 15 minutos sem usar, o sistema sai sozinho (`IDLE_MIN` em `index.html`).
- Campos com `autocomplete="off"`/`new-password`. O navegador ainda pode oferecer salvar a senha: isso é decisão dele.
- Os dados só são entregues a quem estiver logado (regras RLS do `supabase.sql`).
