# App Store Submission Guide — TikTacToe

Follow these steps on a **Mac** with Xcode to publish TikTacToe to the App Store.

---

## 1. Apple Developer Program

1. Go to [developer.apple.com/programs](https://developer.apple.com/programs/).
2. Enroll with your Apple ID (**$99 USD / year** for individuals or organizations).
3. Wait for approval (often same day for individuals; longer for organizations).
4. Confirm you can sign in at [App Store Connect](https://appstoreconnect.apple.com/).

Without this membership you can run on Simulator and your own device, but you **cannot** submit to the App Store.

---

## 2. Prepare the Xcode project

1. Open `TikTacToe.xcodeproj` in Xcode.
2. Select the **TikTacToe** target → **Signing & Capabilities**:
   - Check **Automatically manage signing**
   - Choose your **Team** (your Developer Program account)
3. Set a unique **Bundle Identifier**, for example:
   - `com.yourname.TikTacToe`
4. Confirm:
   - **Display Name:** TikTacToe
   - **Version:** `1.0.0` (Marketing Version)
   - **Build:** `1` (Current Project Version)
5. Add your **App Icon** (1024×1024, no transparency, no rounded corners — Apple applies the mask).
6. Build and test on:
   - At least one iPhone simulator
   - A real device if possible
   - Both two-player and vs-computer modes

Bump **Build** every time you upload a new binary for the same version. Bump **Version** for store-facing releases.

---

## 3. Create the app in App Store Connect

1. Open [App Store Connect](https://appstoreconnect.apple.com/) → **My Apps** → **+** → **New App**.
2. Fill in:
   - **Platforms:** iOS
   - **Name:** TikTacToe (must be unique on the store)
   - **Primary Language:** English (or your choice)
   - **Bundle ID:** select the one you registered / used in Xcode
   - **SKU:** any internal code, e.g. `tiktactoe-001`
   - **User Access:** Full Access (unless you need limited)
3. Create the app record.

---

## 4. Fill App Store listing metadata

In your app’s **App Store** tab / **App Information** / version page:

| Field | Suggested content |
|-------|-------------------|
| **Subtitle** (30 chars) | Classic XO board game |
| **Description** | See sample below |
| **Keywords** | tic tac toe,xo,puzzle,board,classic,2 player |
| **Support URL** | A page you control (GitHub Pages, Notion, personal site) |
| **Marketing URL** | Optional |
| **Category** | Games → Board (primary); Games → Family (secondary, optional) |
| **Age Rating** | Answer the questionnaire (this game should rate **4+**) |
| **Copyright** | `2026 Your Name` |
| **Price** | Free (or set a price) |

### Sample description

```
TikTacToe is a clean, fast classic Tic-Tac-Toe game.

• Play vs a friend on one device
• Challenge the computer (Easy, Medium, Hard)
• Track wins, losses, and draws
• Clear board, smooth animations, and haptic feedback

No accounts. No ads in this version. Just play.
```

### Privacy

TikTacToe does not collect personal data. In App Privacy:

- Select **No, we do not collect data from this app**  
  (update this if you later add analytics, ads, or accounts)

A `PrivacyInfo.xcprivacy` file is included in the project for Apple’s privacy manifest requirements.

---

## 5. Screenshots (required)

You need screenshots for the device sizes Apple currently requires (Xcode / Simulator can capture these).

Typical minimum for a universal iPhone app:

1. Run the app in Simulator (e.g. iPhone 15 Pro Max / largest required size).
2. Navigate to a good game state (mid-game + win screen help).
3. **File → Save Screen** or `Cmd + S` in Simulator.
4. Upload in App Store Connect under the version’s **Screenshots**.

Also prepare **iPad** screenshots if you keep iPad support enabled (this project targets iPhone + iPad).

Aim for **3–5** screenshots showing:

1. Fresh board / brand screen  
2. Mid-game vs computer  
3. Win or draw state  
4. Settings (mode / difficulty)

---

## 6. Archive and upload the build

1. In Xcode, set the run destination to **Any iOS Device (arm64)**.
2. Menu: **Product → Archive**.
3. When the Organizer opens:
   - Select the archive → **Distribute App**
   - Choose **App Store Connect**
   - Upload (with automatic signing)
4. Wait until the build appears in App Store Connect (**TestFlight** tab). Processing can take several minutes to an hour.
5. Resolve any email warnings (missing icon, encryption, etc.) before you can select the build.

### Export compliance (encryption)

When asked about encryption:

- TikTacToe uses only standard HTTPS / OS encryption if any at all.
- For a local offline game with no custom crypto, you typically answer that you only use exempt / standard encryption, or that the app does not use encryption beyond what’s exempt.
- Follow the exact App Store Connect questionnaire wording for your case.

---

## 7. Submit for review

1. In App Store Connect, open the **iOS** version (1.0).
2. Select the processed **build**.
3. Complete:
   - Screenshots
   - Description / keywords
   - Age rating
   - App Privacy
   - Review contact info
4. **App Review Information**
   - Contact name, phone, email
   - Notes: e.g. “Offline board game. No login required.”
5. Click **Add for Review** → **Submit to App Review**.

Review often takes **24–48 hours**, sometimes longer.

---

## 8. After approval

- Status becomes **Pending Developer Release** or **Ready for Sale** (depending on your release setting).
- Choose **Manually release** or **Automatically release** when you set up the version.
- Your app appears on the App Store at a URL like:
  `https://apps.apple.com/app/idYOUR_APP_ID`

---

## Checklist before submit

- [ ] Paid Apple Developer Program membership active  
- [ ] Unique bundle ID + signing team set  
- [ ] App icon 1024×1024 added  
- [ ] Version/build numbers set  
- [ ] Tested two-player + vs computer on device/simulator  
- [ ] App Store Connect listing complete  
- [ ] Screenshots uploaded for required sizes  
- [ ] Privacy answers accurate  
- [ ] Archive uploaded and build selected  
- [ ] Review contact filled in  

---

## Common rejection reasons (and how to avoid them)

| Issue | Fix |
|-------|-----|
| Incomplete metadata / placeholder text | Write a real description and support URL |
| Missing or low-quality screenshots | Capture clear, current UI on required devices |
| Crashes on launch | Test Release configuration and a physical device |
| Misleading name/icon (trademark) | Avoid using “TikTok” branding; “TikTacToe” as a tic-tac-toe pun is fine if it doesn’t imitate another brand |
| Privacy mismatch | Don’t claim “no data collection” if you add analytics later |

---

## Useful links

- [App Store Review Guidelines](https://developer.apple.com/app-store/review/guidelines/)
- [App Store Connect Help](https://developer.apple.com/help/app-store-connect/)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Offer codes / pricing](https://developer.apple.com/app-store/subscriptions/) (if you monetize later)

---

## Optional next steps after v1.0

- TestFlight beta with friends before public release  
- Add a simple onboarding tip  
- Localize into more languages  
- Widgets or Game Center leaderboards  

You’re done when the status is **Ready for Sale** and the app is searchable on the App Store.
