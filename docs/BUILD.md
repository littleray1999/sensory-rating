# Sensory Rating: Android app for Google Play

This folder is a ready-to-build Android project. It uses **Capacitor**, which wraps the app (in `../www/index.html`) into a real Android app.

```
sensory-rating-android/
├── www/index.html          ← the app itself (edit this to change the app)
├── www/config.js           ← paste your Supabase URL + key here
├── supabase/setup.sql      ← database setup (paste into Supabase)
├── SUPABASE-SETUP.md       ← how to switch on shared ratings + sign-in
├── update.bat              ← double-click after any change
├── capacitor.config.json   ← app name + app ID
├── package.json            ← build tools
├── resources/              ← app icon + splash screens (made into all Android sizes for you)
├── privacy-policy.html     ← put this online; Google requires the link
└── store-listing/          ← icon, feature graphic, 5 screenshots, and all the text for Play Console
```

---

## Part 1 – Install the tools (one time, ~30 min)

1. **Node.js** (LTS version): https://nodejs.org
2. **Android Studio**: https://developer.android.com/studio
   Open it once and let it finish the setup wizard (it downloads the Android SDK).
   In **Settings → Languages & Frameworks → Android SDK**, make sure **Android 16 (API 36)** is ticked.

## Part 2 – Choose your app ID (important, can never change later)

Open `capacitor.config.json` and change `"appId": "com.rachel.sensoryrating"` to something unique to you,
e.g. `"com.yourname.sensoryrating"` (lowercase letters, numbers and dots only).

## Part 3 – Build the Android project

Open a terminal **in this folder** and run:

```bash
npm install
npm run setup
```

That creates the `android/` folder, makes all the icon and splash sizes, and copies the app in.

**Check the target API level.** Google Play only accepts new apps that target Android 16 (API 36).
Open `android/variables.gradle` and make sure it says:

```
compileSdkVersion = 36
targetSdkVersion = 36
```

(Change the numbers to 36 if they're lower, and save.)

## Part 4 – Try it on a phone

```bash
npm run open
```

Android Studio opens. Either plug in your Android phone (turn on **Developer options → USB debugging**) or create an emulator in **Device Manager**, then press the green ▶ Run button.

Check: dark/light mode, adding a rating, Report, Hide this person, the About screen, and the phone's **Back** button.

## Part 5 – Make the upload file (.aab)

In Android Studio:

1. **Build → Generate Signed App Bundle / APK → Android App Bundle → Next**
2. **Create new…** key store. Save the `.jks` file somewhere safe, and write down both passwords.
   ⚠ **Back this file up** (e.g. on a USB stick or cloud drive). If you lose it you can't update your app.
3. Choose **release**, then **Create**.
4. The file appears at `android/app/release/app-release.aab`. This is what you upload to Google.

## Part 6 – Put the privacy policy online

1. Open `privacy-policy.html` and fill in **[YOUR NAME]**, **[YOUR EMAIL ADDRESS]** and **[DATE YOU PUBLISH]**.
2. Host it for free. The easiest way is **Netlify Drop** (https://app.netlify.com/drop): drag the file in and you get a link. GitHub Pages or Google Sites also work.
3. Keep that link for Part 7.

## Part 7 – Google Play Console

1. Sign up at https://play.google.com/console. There's a **one-time $25 fee** and Google checks your ID.
2. **Create app** → name "Sensory Rating", App, Free.
3. **Store listing:** copy the text from `store-listing/LISTING.md` and upload the images from `store-listing/`.
4. **Policy → App content:** fill in each form using the answers in `LISTING.md` (privacy policy, ads, content rating, target audience, data safety).
5. **Testing → Closed testing → Create track:** upload `app-release.aab`, add your testers' Gmail addresses, and send them the opt-in link.
   - **New personal accounts must have at least 12 testers opted in for 14 days in a row** before Google lets you publish publicly. Invite 15–20 people so a few dropping out doesn't reset the clock. Friends, family, and neurodivergent community groups are great for this, and you get real feedback too.
6. After 14 days: **Dashboard → Apply for production**, answer the questions about your testing, then publish. Google's review usually takes a few days.

(If you register as an **organization** account instead, for example if you have a registered business, the 12-tester rule doesn't apply.)

---

## Updating the app later

1. Edit `www/index.html`.
2. In `android/app/build.gradle`, add 1 to `versionCode` (e.g. 1 → 2) and change `versionName` (e.g. "1.1").
3. Run `npm run sync`.
4. Make a new signed bundle with the **same key store** (Part 5) and upload it in Play Console.

## Shared ratings and sign-in

Follow **SUPABASE-SETUP.md** to switch on shared ratings, so everyone sees everyone's reviews,
plus optional Google or phone sign-in. Until then the app runs offline-only with sample places.

After changing anything in `www/` (including `www/config.js`), double-click **update.bat**, then press ▶ Run in Android Studio.
