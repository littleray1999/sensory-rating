# Google Play listing — copy and paste into Play Console

## App name (max 30 characters)
Sensory Rating

## Short description (max 80 characters)
Rate places by noise, crowds and lighting. Made for neurodivergent people.

## Full description (max 4000 characters)
Know what a place feels like before you go.

Sensory Rating is made for autistic, ADHD and other neurodivergent people, and anyone with sensory sensitivities. Instead of star ratings for food or service, it shows how a place feels to your senses, so you can plan ahead and avoid overload.

RATE THE THINGS THAT MATTER
• Noise
• Crowds
• Lighting (soft or harsh and flickery)
• Smells
• Visual busyness
• Temperature
• Unpredictability (sudden noises, announcements, changes)

FIND THE CALMEST TIME TO GO
Every rating records when the person arrived. The app shows which time of day has been quietest and least busy: morning, midday, afternoon, evening or night.

LEAVE TIPS FOR THE NEXT PERSON
Write what to expect ("hand dryers are very loud") and suggestions ("ask for a booth at the back, go before 11am"). See what helped other people, such as quiet rooms, sensory-friendly hours or understanding staff.

GENTLE BY DESIGN
• Light and dark mode
• Large, easy-to-tap buttons and clear text
• Calm colours, no flashing, no ads
• Filter for quiet places only, and sort calmest first

SHARED BY THE COMMUNITY
Everyone's ratings are shared, so when someone rates the mall, the next person can check it before they go.

SAFE AND PRIVATE
• No sign-up needed: rate anonymously straight away
• Optional sign-in with Google or your phone number to keep your ratings
• Report or hide any rating or person; ratings reported by several people are hidden
• Words that break the community guidelines are blocked
• No ads, no tracking, and you can delete your account any time

## Category
Lifestyle   (alternative: Health & Fitness)

## Tags (pick up to 5 in Play Console)
Lifestyle, Accessibility, Reviews, Local, Health

## Contact details
- Email: [YOUR EMAIL — required]
- Website: optional
- Privacy policy URL: [where you host privacy-policy.html — required]

## Graphics (all in this folder)
- App icon 512×512: play-icon-512.png
- Feature graphic 1024×500: feature-graphic-1024x500.png
- Phone screenshots (2–8 needed): screenshots/1 to 5

---

# App content forms (Play Console > Policy > App content)

## Privacy policy
Paste the URL where you uploaded privacy-policy.html.

## Ads
No, my app does not contain ads.

## App access
All functionality is available without special access (no login needed; sign-in is optional).

## Content rating (IARC questionnaire)
- Category: "All Other App Types" (or Reference/Utility)
- Violence, sexual content, profanity, drugs, gambling: No
- Does the app allow users to interact or exchange content? **Yes** (users write reviews that are shown in the app)
- Does the app share the user's location? No
- Digital purchases? No
Expected result: Everyone / PEGI 3 with "Users Interact" note.

## Target audience
Ages 13 and over (choose 13–15, 16–17, 18+). Do NOT pick under-13 groups; that triggers the Families policy.
"Could the app unintentionally appeal to children?" No.

## Data safety
Does your app collect or share any of the required user data types? **Yes**
Is all user data encrypted in transit? **Yes** (HTTPS)
Do you provide a way for users to request that their data is deleted? **Yes**
  → In-app: Account → Delete my account. Web link for deletion: your privacy policy URL + `#delete`

Data types to tick (all: **Collected = Yes, Shared = No**, processed only for "App functionality" and "Account management"):

| Section | Data type | Required or optional? |
|---|---|---|
| Personal info | **Name** (the display name people can type) | Optional |
| Personal info | **Email address** (Google sign-in) | Optional |
| Personal info | **Phone number** (phone sign-in) | Optional |
| Personal info | **User IDs** (the automatic account ID) | Required |
| App activity | **Other user-generated content** (ratings and tips) | Required to post |

"Is this data processed ephemerally?" No.
Not collected: location, contacts, photos, financial info, health, messages, device IDs, app interactions/analytics.

## Account deletion (Play Console → App content → Data deletion)
- Can users create an account? Yes
- Deletion URL: your privacy policy link + `#delete` (that section explains in-app and email deletion)

## User-generated content (Google Play UGC policy) — what the app already has
- Community guidelines shown in-app (About screen)
- Report button on every rating
- Hide/block a person
- Ratings reported by 3 different people are automatically hidden for everyone
- You can review reports in Supabase (Table Editor → moderation_queue)
- Word filter that blocks slurs and abusive language at posting
- Users can delete their own ratings
