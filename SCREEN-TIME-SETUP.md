# Screen time setup

Square Deal can have a daily time limit that you set from your own phone, while the game runs on a different phone. Your phone uses the **controller page** (`controller.html`), and the two phones talk through a free Firebase database that you own.

Setup takes about 10 minutes, once. Firebase's free plan (Spark) is more than enough.

## How it works

- On your phone, open the controller page, sign in, and add a phone with a daily limit. You get a 12-character link code.
- On the other phone, open Square Deal, go to **Menu → Screen time**, enter the code and tap **Link**.
- The game counts time only while it is open on screen, resets at midnight on that phone, and shows the time left next to **Best**. There's a heads-up at 5 minutes left. When time runs out, the board locks immediately. The game in progress is saved and waits.
- From the controller you can change the daily limit, turn it off, give **+15 min today**, **Lock for today**, see time played today, and remove the phone (which unlinks it).
- The game keeps enforcing the last limit it received even when offline.
- The game only sends three things back: time played today, the date, and when it was last seen.

## 1. Create the Firebase project

1. Go to https://console.firebase.google.com and sign in with a Google account.
2. Click **Create a project**, name it (for example `square-deal`), and finish. Google Analytics isn't needed.

## 2. Turn on the database

1. In the left menu, open **Build → Firestore Database** and click **Create database**.
2. Pick a location near you, choose **Start in production mode**, and create it.
3. Open the **Rules** tab, replace everything with the contents of `firestore.rules` from this folder, and click **Publish**.

## 3. Turn on sign-in for the controller

1. Open **Build → Authentication** and click **Get started**.
2. Under **Sign-in method**, enable **Email/Password** (the first switch only) and save.
3. Under **Settings → Authorized domains**, add the website the game will live on, for example `yourname.github.io`. (`localhost` is already there for testing.)

## 4. Connect the game to your project

1. Click the gear next to **Project Overview → Project settings**.
2. Under **Your apps**, click the **</>** (Web) icon, give it a nickname, and register it. Hosting isn't needed.
3. Firebase shows a `firebaseConfig = { ... }` block. Open `firebase-config.js` in this folder and replace `window.SD_FIREBASE = null;` with:

   ```js
   window.SD_FIREBASE = {
     apiKey: "…",
     authDomain: "…",
     projectId: "…",
     appId: "…"
   };
   ```

   copying the four values from Firebase. These values aren't secret; the database rules are what protect your data.

## 5. Create your controller account

1. Open `controller.html` on your phone (once the game is online, it's the same address as the game with `/controller.html` on the end).
2. Enter your email and a password and tap **Create account**. Use **Sign in** on any other phone you want to control from.
3. Optional, recommended: in Firebase **Authentication → Settings → User actions**, turn off **Enable create (sign-up)** so nobody else can make an account on your project.

## Good to know

- **It's a speed bump, not a vault.** Someone who wipes the website's data in Safari, or opens the game in a private tab, gets around it. On iPhone, Apple's own **Screen Time** with Family Sharing can also limit the game's website, and can't be bypassed from inside the game.
- The limit uses the game phone's own clock and midnight. Changing the phone's date would reset the day.
- Screen time only works where the game can reach the internet, so it is off in the claude.ai preview link. It turns on in the hosted app once `firebase-config.js` is filled in.
- Lost your controller password? Use **Forgot password** on the controller page.
- Removing a phone on the controller unlinks it the next time the game is online.
