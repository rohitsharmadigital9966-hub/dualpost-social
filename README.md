# DualPost Social · Web v1.0

Facebook Pages + Instagram ke liye **bulk posting** web app. Ek baar mein bahut saari photos, Reels, carousels aur Stories — kai Pages aur Instagram accounts par — post ya schedule karo.

Developed by **Rohit Sharma**.

- Pure static website (HTML/CSS/JS). Koi server nahi, koi build step nahi. GitHub Pages par chal jaata hai.
- Login: official Facebook login (Facebook JS SDK). Password app kabhi nahi dekhta.
- App Secret browser mein **kabhi nahi** daalna hai.

---

## 1. Kya-kya kar sakte ho

| Screen | Kaam |
|---|---|
| **Bulk Post** | Bahut saari files drag-drop karo. Type khud detect hota hai: vertical video ≤ 90 sec → **Reel**, baaki video → **Feed video** (ya Reel choose karo), image → **Photo**, same naam wali images (`cover_1.jpg`, `cover_2.jpg`…) → **Carousel** (max 10), **Story** option bhi. Har row ka caption, hashtags, "hashtags first comment mein" toggle, targets (Pages + Instagram), time. Common bar: post type, language (Hinglish/Hindi/English), Publish now / Schedule (first time + gap). Instagram daily limit meter (100 posts / 24 h per account, Meta se live count bhi). **Save as drafts**, **Schedule N posts**. |
| **Targets drawer** | Facebook / Instagram tabs, groups (poora group ek click mein), favourites, search, saved sets, total summary, IG limit warning. |
| **Calendar** | Week / Day / Month. Post ko drag karke time badlo (Meta par scheduled FB post ka time bhi update hota hai). |
| **Queue** | Waiting / On Meta / Failed / Paused. Pause, resume, publish now, retry, delete (Meta par scheduled post bhi cancel). |
| **Accounts** | Pages + linked Instagram, groups (banao / rename / colour / delete / assign), favourites, search, reconnect. |
| **Hashtag sets** | Hashtag groups save karo, Bulk Post mein ek click se lagao. |
| **History** | Published posts, links, likes / comments / shares, CSV export. |
| **Settings** | App ID, AI key, publishing defaults, storage, backup, demo mode. |

Extra: duplicate file warning, auto-retry (2 baar: 30 sec, 2 min ke baad), failed list, drafts browser band hone ke baad bhi bache rehte hain (IndexedDB + `navigator.storage.persist()`).

---

## 2. GitHub Pages par upload karo

1. GitHub par naya repository banao: **`dualpost-social`** (Public).
2. Is folder ki **saari files** (zip ke andar wali: `index.html`, `css/`, `js/`, `assets/`, `.nojekyll`, …) repo mein upload karo:
   repo → **Add file → Upload files** → sab drag karo → **Commit changes**.
   (`index.html` repo ke root mein hona chahiye, kisi folder ke andar nahi.)
3. Repo → **Settings → Pages** → *Source*: **Deploy from a branch** → Branch: **main** / **/(root)** → **Save**.
4. 1-2 minute baad site yahan khulegi:
   **https://rohitsharmadigital9966-hub.github.io/dualpost-social/**

> Facebook Login sirf **https** par chalta hai. File ko double-click karke (`file://`) khologe to login nahi hoga — GitHub Pages wala link hi use karo.

Bina Meta app ke app dekhna hai? Link ke end mein `?demo=1` lagao, ya Settings → **Demo mode**. Demo mein sample Pages hote hain aur Meta ko kuch nahi bheja jaata.

---

## 3. Meta (Facebook) app banao — ek baar

1. https://developers.facebook.com/apps → **Create app**.
   - Use case: **Other** → App type: **Business** → naam: `DualPost Social` → apna Business portfolio choose karo → Create.
2. App dashboard → **Add product**:
   - **Facebook Login for Business** → Set up.
   - **Instagram** → *API setup with Facebook login*.
3. **App settings → Basic**:
   - **App Domains**: `rohitsharmadigital9966-hub.github.io`
   - Privacy Policy URL + category bharo (Live mode ke liye zaroori).
   - **App ID** copy karo. (App Secret copy **mat** karo — iski zaroorat nahi.)
4. **Facebook Login for Business → Settings**:
   - **Login with the JavaScript SDK**: **Yes**
   - **Allowed Domains for the JavaScript SDK**: `https://rohitsharmadigital9966-hub.github.io/`
   - **Valid OAuth Redirect URIs**: `https://rohitsharmadigital9966-hub.github.io/dualpost-social/`
   - Client OAuth login: Yes, Web OAuth login: Yes, Enforce HTTPS: Yes → Save.
5. Website kholo → **Settings → Facebook App ID** mein App ID paste karo → **Save & connect** (ya Bulk Post par pehla card).
   Doosra tareeka: `js/config.js` mein `APP_ID: "1234…"` likh do.
6. Facebook window mein **saare Pages aur unke Instagram accounts tick karo** → Continue.

### Permissions jo app maangta hai
`pages_show_list, pages_read_engagement, pages_manage_posts, business_management, instagram_basic, instagram_content_publish, publish_video, instagram_manage_comments`

(`instagram_manage_comments` sirf "hashtags first comment mein" ke liye Instagram par chahiye.)

Agar Facebook Login for Business mein **Configuration** banaya hai to uska **Configuration ID** Settings mein daal sakte ho — tab app scope list ki jagah wahi configuration use karega. Khaali chhodo to upar wali scope list use hoti hai.

### Instagram ki shartein
- Instagram account **Professional** (Business ya Creator) hona chahiye aur **Facebook Page se linked** hona chahiye.
- Link karne ke baad Accounts → **Refresh**.

### Testers / Development mode
- Jab tak app **Development mode** mein hai, sirf app ke **Admins / Developers / Testers** login kar sakte hain.
  App dashboard → **App roles → Roles → Add people** → Tester add karo → woh person developers.facebook.com par invite accept kare.
- Apne khud ke Pages ke liye (aap admin ho) Development mode kaafi hai.

### Public users ke liye (doosre log apne Pages connect karein)
- **App Review** chahiye: `pages_manage_posts`, `pages_read_engagement`, `instagram_content_publish`, `instagram_basic`, `instagram_manage_comments`, `publish_video`, `business_management` ke liye **Advanced Access** request karo (screencast + use case likhna padta hai).
- **Business Verification** bhi lagta hai.
- Phir app ko **Live** mode mein switch karo.

---

## 4. Token kaise kaam karta hai (zaroor padho)

- Login ke baad Facebook ek **short-lived user token** (~1-2 ghante) deta hai. Usse har Page ka token milta hai.
- **Long-lived token** banane ke liye App Secret chahiye, jo browser mein rakhna safe nahi. Isliye yeh app woh nahi karta.
- Iske badle, publish se pehle app chup-chaap **`FB.getLoginStatus(…, true)`** se naya token le leta hai — bas aap usi browser mein Facebook par logged-in raho.
- Tokens sirf tab ki memory mein rehte hain, localStorage mein save nahi hote.
- Agar browser third-party cookies block kare aur silent refresh fail ho, to Queue mein "**Sign in again**" button aayega — ek click karo.

---

## 5. Scheduling kaise hota hai

| Kya | Kaise | Tab band ho to? |
|---|---|---|
| Facebook photo / video / Reel / carousel, 10 min se 30 din aage | **Meta ka apna scheduler** (`published=false` + `scheduled_publish_time`; Reels: `video_state=SCHEDULED`) | ✅ Publish ho jaayega |
| Instagram (sab type) | Is tab se, time par | ⏸ Tab khulne par publish hoga |
| Facebook Stories, 10 min se kam ya 30 din se zyada aage | Is tab se | ⏸ |
| Facebook scheduled post ka "first comment" | Post publish hone ke ~3 min baad is tab se | ⏸ |

Calendar ke neeche aur Queue mein **"Keep this tab open"** warning dikhti hai. Tab band karne par browser bhi warning deta hai (Settings se band kar sakte ho).

Instagram ki limit: **100 API posts per account / 24 ghante**. Limit bhar jaaye to post 30 min baad dobara try hota hai.

---

## 6. Instagram ke liye temporary storage (Supabase)

Instagram API file ko **public URL** se hi uthata hai. Isliye app file ko Supabase project
`https://lvehutpuvdisqppmplkf.supabase.co` ke public bucket **`social-temp`** mein upload karta hai, Instagram ko URL deta hai, aur publish hote hi file **delete** kar deta hai. (PNG/WEBP images pehle JPEG mein convert hoti hain — Instagram sirf JPEG leta hai.)

- Setup SQL: **`supabase-storage.sql`** (bucket + sirf is bucket ke liye anon insert/select/delete policies). **Yeh already apply ho chuka hai.** Dobara chalana safe hai.
- **Size limit**: Supabase Free plan par har file max **50 MB**. Bucket limit 1 GB set hai, lekin project ki global limit 50 MB hai. Badi videos Instagram par bhejni hain to Supabase **Pro** lo → Storage → Settings → *Upload file size limit* = 1 GB → phir app Settings → *Max file size for Instagram* = 1024.
- Facebook videos/Reels seedha Facebook par upload hote hain (is limit se farak nahi padta).
- Note: publishable key public hoti hai; koi bhi is bucket mein file daal/hata sakta hai. Sirf temporary files ke liye use karo.

---

## 7. AI captions (optional)

Settings → **AI captions**: koi bhi OpenAI-compatible API (OpenAI, Groq, OpenRouter, Together, local server).
- Endpoint: e.g. `https://api.openai.com/v1`, Model: `gpt-4o-mini`, API key: `sk-…` → **Test AI**.
- Key sirf is browser mein rehti hai aur sirf usi endpoint par jaati hai.
- Key nahi hai? To file naam se simple template caption ban jaata hai.
- Bulk Post: **Write all captions with AI** (khaali captions ke liye) ya row par **✦ Write with AI**.

---

## 8. Admin panel connection

App har 5 minute (aur start par) Supabase RPC `app_ping` call karta hai — wahi jo DualPost Studio use karta hai:
- Bheja jaata hai: app `dualpost-social-web`, version `1.0.0`, os `web`, locale, Pages ki ginti. Koi naam, token, caption ya file nahi.
- Admin panel se: **announcements** (banner), **block** (kill switch), feature flags:
  - `ai` — off karo to AI buttons band (template fallback).
  - `social_web` — off karo to app "Down for maintenance" dikhata hai (value mein message likh sakte ho).
- Server down ho to app normal chalta rehta hai.

---

## 9. Files

```
index.html            app
css/base.css          DualPost design system (approved mock)
css/mock.css, social.css, screens-mock.css   approved mock CSS (DualPost Social)
css/app.css           app layer
js/config.js          App ID (optional), scopes, Supabase URL + publishable key
js/engine.js          publishing engine (Facebook + Instagram Graph API v23.0)
js/meta.js            Facebook SDK login, Graph wrapper, Supabase temp storage
js/app.js             state, drafts (IndexedDB), scheduler/runner, UI helpers
js/bulk.js            Bulk Post, targets drawer, post editor
js/views.js           Calendar, Queue, Accounts, Hashtag sets, History, Settings
js/ai.js, admin.js, demo.js, util.js
supabase-storage.sql  storage bucket + policies
test/engine.test.js   publish-flow tests (node --test test/engine.test.js)
test/ui.smoke.js      browser smoke test (Playwright, mocked Meta)
```

---

## 10. Jo abhi tak real Meta ke saath test nahi hua

Code mocked Facebook SDK + mocked Graph API ke saath poora test hua hai (publish flow, screens, drafts). **Real** Meta ke saath yeh cheezein pehli baar check karni hongi:
1. Real Facebook Login + App Review / Business verification.
2. `rupload.facebook.com` par browser se direct Reel upload (CORS). Agar block hua to app khud hi temporary public URL (`file_url`) se upload karta hai — lekin tab bhi 50 MB wali Supabase limit lagegi.
3. Meta par scheduled post ka time badalna (Calendar drag) aur delete — photo/feed posts ke liye documented hai; Reels/videos par Meta mana kar sakta hai (error toast dikhega).
4. Business Manager ke through mile Pages (`/me/businesses → owned_pages / client_pages`).
5. Insights fields (likes / comments / shares) har post type par.

Problem aaye to Settings → **Check setup** dabao, aur Queue → **Failed** tab mein exact error message dekho.
