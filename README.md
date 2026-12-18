# SKILL UP

Ish izlovchilarni ustuvor tarmoqlardagi ish beruvchilar bilan bog'laydigan platforma.

## Tuzilma

```
skill-up/
├── frontend/          # React + Vite + TypeScript
│   └── src/
│       ├── api/         # backend bilan ishlash (fetch client)
│       ├── components/  # qayta ishlatiladigan UI komponentlar
│       ├── pages/       # sahifalar
│       ├── hooks/       # custom React hook'lar
│       ├── types/       # TypeScript turlari
│       ├── utils/       # yordamchi funksiyalar
│       └── styles/      # umumiy stillar
├── backend/           # Node.js + Express + TypeScript
│   └── src/
│       ├── config/      # muhit o'zgaruvchilari
│       ├── routes/      # API marshrutlari
│       ├── controllers/ # so'rovlarni qayta ishlash
│       ├── services/    # biznes logika
│       ├── models/      # ma'lumotlar modellari
│       ├── middlewares/ # xatolar, auth va h.k.
│       └── utils/
└── docker-compose.yml # lokal PostgreSQL
```

## Talablar

- Node.js 20+ (tavsiya: 22)
- Docker (ixtiyoriy, ma'lumotlar bazasi uchun)

## Ishga tushirish

**Backend** (http://localhost:4000):

```bash
cd backend
cp .env.example .env
npm install
npm run dev
```

Tekshirish: http://localhost:4000/api/health

**Frontend** (http://localhost:5173):

```bash
cd frontend
cp .env.example .env
npm install
npm run dev
```

Dev rejimida frontend `/api` so'rovlarini avtomatik ravishda backend'ga yo'naltiradi (`vite.config.ts` dagi proxy).

**Ma'lumotlar bazasi** (ixtiyoriy):

```bash
docker compose up -d
```

## Buyruqlar

| Papka | Buyruq | Vazifasi |
|---|---|---|
| frontend | `npm run dev` | dev server |
| frontend | `npm run build` | production build |
| frontend | `npm run lint` | lint (oxlint) |
| backend | `npm run dev` | dev server (avtomatik qayta yuklash) |
| backend | `npm run build` | TypeScript → `dist/` |
| backend | `npm start` | build qilingan serverni ishga tushirish |

## Telegram xabarnomalari

Har bir `git push` dan keyin (istalgan branch) GitHub Actions Telegram'ga xabar yuboradi: kim push qildi, qaysi branch, commitlar ro'yxati, nechta fayl o'zgargani va o'zgarishlarga havola. Fayllar: `.github/workflows/telegram-notify.yml`, `.github/scripts/telegram-notify.sh`.

**Sozlash (bir marta):**

1. Telegram'da [@BotFather](https://t.me/BotFather) ga `/newbot` yozing va bot yarating. U bergan **token**ni saqlang.
2. Loyiha rahbarlari uchun Telegram guruh oching va botni guruhga qo'shing (guruhga biror xabar yozing).
3. Brauzerda `https://api.telegram.org/bot<TOKEN>/getUpdates` ni oching va `"chat":{"id":-100...}` dagi raqamni oling. Bu **chat ID**.
4. GitHub'da: **Settings → Secrets and variables → Actions → New repository secret**:
   - `TELEGRAM_BOT_TOKEN` = bot tokeni
   - `TELEGRAM_CHAT_ID` = guruh chat ID

Secretlar qo'shilmaguncha workflow xato bermaydi, shunchaki xabar yubormaydi.
