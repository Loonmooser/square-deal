# Screen time setup

Square Deal can limit how long it's played each day on a phone. When time runs out, the player can text a parent to ask for more, and the parent texts back a 6-digit code. There are no accounts and nothing online to set up.

## How it works

- The game counts play time on its own phone, only while the game is open on screen. The count resets at midnight.
- When the daily limit is reached, the board locks right away and the game is saved.
- The lock screen offers **+15**, **+30** or **+60 min**. Tapping one opens Messages with a request already written to the parent's number, including a 4-digit request number and a link.
- On the parent's phone, tapping the link opens the **unlock page** (`unlock.html`), which shows a 6-digit code for that request. The parent can change the amount there before sending the code.
- On the unlock page you choose either:
  - **Extra play time:** minutes of play they can use any time today (a balance, counted only while the game is open), or
  - **Open until a time:** the game stays open until a clock time you pick (15-minute steps, up to midnight), however much they play. After that it locks again unless they still have play time left.
- The player types the code on the lock screen.
- A parent who has the phone in hand can also tap **Parent here? Unlock with PIN** and add minutes, or pick a time with **Open until**.

Both phones work out the same code from the parent PIN, the date, the request number and the minutes. A code only works on that phone, for that request, on that day.

## Setting it up

**On the game phone:** Menu → Screen time → **Set a daily limit**. Enter:
- minutes of play per day,
- the parent's phone number (requests are texted here),
- a parent PIN of at least 4 digits, typed twice.

**Free times (optional):** in the same screen, under **Free times**, pick days and a start and end time, then tap **Add**, for example weekends 9:00 AM to 12:00 PM. During a free time, play isn't counted toward the daily limit and the game won't lock. A window can run past midnight (for example Friday 8:00 PM to 1:00 AM). The header shows "free time until …" while one is on.

The default free times are **Mon, Tue, Wed and Fri 7:00–7:30 AM**, **Thu 7:50–8:30 AM**, and **every weekday 6:15–7:00 PM**. They apply on every phone with a limit, until you change them there.

To change or turn off the limit or free times later, use **Change (needs PIN)** in the same place.

**On the parent's phone (once):** open the link in the first request, or go to https://loonmooser.github.io/square-deal/unlock.html, and enter the same PIN. It's remembered on that phone. You can add the page to your home screen for quick access.

If you change the PIN on the game phone, enter the new one on the unlock page too ("Forget the PIN on this phone", then enter it again).

## Limits

This is a speed bump, not a vault. Someone who clears Safari's website data, deletes and reinstalls the home-screen app, or changes the phone's date can get around it. Five wrong codes or PINs in a row lock the entry box for 10 minutes, then 20, 40 and so on, which makes guessing impractical. For a limit that can't be dodged, use Apple's Screen Time with Family Sharing as well.
