# Turn on shared ratings + sign-in (Supabase)

✅ **Part A is already done** for your project "littleray1999's Project" (database, security rules, permissions,
anonymous sign-ins, account linking, return link, and www/config.js). Parts B and C below are optional.

Until you do this, the app works **offline-only**: each phone keeps its own ratings and shows sample places.
After this, everyone's ratings are shared. Takes about 15 minutes; Google sign-in adds ~15 more.

---

## A. Create the database (required)

1. Go to **https://supabase.com** → **Start your project** → sign up (GitHub or email). Free plan is fine.
2. **New project**
   - Name: `sensory-rating`
   - Database password: click **Generate**, then save it somewhere safe (you won't need it in the app)
   - Region: **West US** (closest to Arizona)
   - Click **Create new project** and wait ~2 minutes.
3. Left menu → **SQL Editor** → **New query**.
   Open `supabase/setup.sql` from this folder in Notepad, copy **everything**, paste it in, click **Run**.
   You should see "Success. No rows returned."
4. Left menu → **Authentication** → **Sign In / Providers** (may be called **Settings**):
   - Turn **ON** "Allow anonymous sign-ins". This lets people rate without signing up.
   - Turn **ON** "Allow manual linking". This lets someone who rated anonymously keep their ratings when they sign in.
   - Click **Save**.
5. Left menu → **Authentication** → **URL Configuration** → **Redirect URLs** → **Add URL**:
   `com.rachel.sensoryrating://auth` → **Save**.
6. Left menu → **Project Settings** (gear) → **API Keys** (or **API**). Copy two things:
   - **Project URL**: looks like `https://abcdefghijkl.supabase.co`
   - **Publishable key** (or **anon public** key): a long string. This one is safe to put in the app.
   ⚠ Never copy the **secret** / **service_role** key into the app.
7. In this folder open **`www/config.js`** with Notepad and paste them between the quotes:
   ```js
   supabaseUrl: "https://abcdefghijkl.supabase.co",
   supabaseAnonKey: "your-long-key-here",
   ```
   Save.
8. Double-click **`update.bat`**. It copies your changes into the Android app.
   Then press ▶ Run in Android Studio. The sample places are gone and you'll see "No places yet". Add a rating and it's shared!

---

## B. Google sign-in (optional, ~15 min)

1. Go to **https://console.cloud.google.com** → top bar project picker → **New project** → name it `Sensory Rating` → Create.
2. Menu → **APIs & Services** → **OAuth consent screen** (may say **Google Auth Platform**) → **Get started**:
   - App name `Sensory Rating`, your email for support, Audience **External**, your email for contact → Create.
3. **Clients** (or **Credentials**) → **Create client** / **Create credentials → OAuth client ID**:
   - Application type: **Web application**
   - Authorized redirect URIs → **Add URI**: paste the **Callback URL** shown in Supabase at
     **Authentication → Sign In / Providers → Google** (looks like `https://abcdefghijkl.supabase.co/auth/v1/callback`)
   - Create. Copy the **Client ID** and **Client secret**.
4. Back in Supabase → **Authentication → Sign In / Providers → Google** → turn **ON**, paste Client ID and Client secret → **Save**.
5. In Google Cloud → OAuth consent screen → **Publish app** (so anyone can sign in, not only test users).

---

## C. Phone-number sign-in (optional, costs a little per text)

Supabase needs a text-message company to send the codes. **Twilio** is the most common:

1. Sign up at **https://www.twilio.com**, verify your own number, and buy/get a phone number (or create a **Messaging Service**).
2. From the Twilio console copy: **Account SID**, **Auth Token**, and the **Messaging Service SID** (or phone number).
3. Supabase → **Authentication → Sign In / Providers → Phone** → turn **ON** → SMS provider **Twilio** → paste those values → **Save**.

Twilio charges per text message, so check its current prices. If you'd rather not pay, leave phone sign-in off.
The button still shows, but it will say it couldn't send a code. Tell me and I'll hide the button.

---

## D. Looking after the community

- **Reports:** Supabase → **Table Editor** → `moderation_queue` shows reported ratings, most-reported first.
  Ratings reported by 3 different people are hidden automatically.
- **Remove a rating yourself:** Table Editor → `reviews` → find it → set `hidden` to `true` (or delete the row).
- **Spam limit:** each account can post at most 20 ratings per day.
- **Free plan pauses** a project after a week with no activity. Once people use the app daily this won't happen;
  if it does, just click **Restore** in Supabase.
