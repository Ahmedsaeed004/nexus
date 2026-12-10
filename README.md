# Nexus — management system

Desktop app for running a small business: clients, projects, invoices, payments, expenses, bookings, equipment and reports.

**Status: early scaffold.** The database schema is written and the app shell runs. Most screens are still empty files. This is not a working product yet.

## Stack

- Desktop shell: Electron
- UI: React 19, TypeScript, Vite, Tailwind CSS 4, shadcn-style components, lucide icons
- Data: Nhost (Postgres, Hasura GraphQL, auth) through Apollo Client and `@nhost/react`

## What is in here

- `database/` — PostgreSQL schema as numbered SQL files: extensions, enums, tables, indexes, views, functions, seed data
- `desktop/electron/` — Electron main and preload
- `desktop/src/` — Vite + React app: email/password login, protected route, layout shells, Nhost and Apollo providers, a placeholder dashboard
- `desktop/src/graphql/` — client queries and mutations

## What is missing

- 12 of the 14 screens are empty files: bookings, clients, companies, contacts, equipment, expenses, invoices, payments, projects, reports, settings, studio
- Only Login and Dashboard are wired into the router
- Every file in `graphql/` and `docs/` is empty
- The root `package.json` is a stub; all commands live in `desktop/package.json`

## Run

```
cd desktop
npm install
npm run dev        # Vite dev server
npm run electron   # Electron shell
```

The app needs an Nhost project. `desktop/src/env.ts` currently hardcodes one Nhost subdomain and GraphQL URL; move those into environment variables before pointing it at another backend.

## Database

Apply `database/01_extensions.sql` through `07_seed.sql` in order to a Postgres database with Hasura, or import them as Nhost migrations.
