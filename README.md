# Barometro: messa online

1. **Supabase** (supabase.com) > New project. In *SQL Editor* incolla ed esegui `supabase.sql`.
2. In *Project Settings > API* copia **Project URL** e **anon public key** dentro `config.js`.
3. In *Authentication > URL Configuration* aggiungi l'indirizzo Vercel (passo 5) in *Site URL* e *Redirect URLs*.
4. **GitHub**: crea un repository vuoto e carica questi file (`index.html`, `config.js`, `supabase.sql`, `README.md`).
5. **Vercel** (vercel.com) > Add New > Project > importa il repository. Framework: *Other*, nessun build command. Deploy.

Accesso: scrivi la tua email, ricevi un link e entri. Ogni utente vede solo le proprie visite.
La anon key e pubblica per natura: la protezione e nelle regole RLS di `supabase.sql`.
