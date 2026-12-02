/* Sensory Rating settings.
   Supabase → Project Settings → API Keys. The publishable key is safe to put in the app.
   Leave both empty to run the app offline-only (ratings saved on the phone, with sample places). */
window.SR_CONFIG = {
  supabaseUrl: "https://eiasjjmgvscsapypxlug.supabase.co",
  supabaseAnonKey: "sb_publishable_u0thWg7EogCImZNZ7e9wDQ_QuAEjEmd",
  appScheme: "com.rachel.sensoryrating"  // must match the appId in capacitor.config.json
};
