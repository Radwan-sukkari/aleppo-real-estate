<p align="center">
  <img src="docs/logo.png" width="104" alt="Aleppo Real Estate logo">
</p>

<h1 align="center">Aleppo Real Estate</h1>

<p align="center">
  An Arabic app for a property office in Aleppo,<br>
  kept simple with people over 50 in mind.
</p>

<p align="center">
  <img src="docs/screens/home.webp" width="250" alt="Home page with the property types">
  &nbsp;
  <img src="docs/screens/area.webp" width="250" alt="Choosing a neighbourhood from large buttons">
  &nbsp;
  <img src="docs/screens/flat.webp" width="250" alt="A flat for sale, with photos, price and details">
</p>

## What makes it special

- **One question at a time.** Sale or rent, then the neighbourhood, then the floor. No typing needed.
- **No account to look around.** You sign in only to save listings.
- **One button to the office.** Phone, WhatsApp or Telegram.
- **Everything starts from the home page.** There are no tabs to learn, and a help page in plain Arabic is offered on the first screen.

## My part

I was the only Flutter developer, with a designer and a backend developer. It was my first freelance project, in 2024. I built the whole app in a little over a month and delivered it in full.

## How it is built

- **Every feature has the same layers**, from the server call to the screen, so finding your way in one means knowing them all.
- **BLoC** holds the state of each page, and **Dio** talks to the server.
- **Long lists load page by page**, in search, in filter results and behind every "see more".
- **The office's phone, WhatsApp and Telegram come from its server**, so they can change without an app update.

```
lib/
  common/      shared widgets, colours, Arabic settings, network helpers
  core/        server address, dependency injection
  features/
    home_page/      property types, new, investment and urgent listings
    filter/         the questions, one at a time
    search/         search and filter results
    item_details/   one listing and how to reach the office
    saved/          saved listings
    auth/           sign-in, needed only to save
```

## Run it

The server belongs to the client, so its address is not in the code. Point the app at one of your own:

```bash
flutter pub get
flutter run --dart-define=API_URL=https://your-server.example/
```

Every push is analyzed and tested on Flutter 3.47.

---

<sub>The code is © Radwan Sukkari. The listings and prices in the pictures are made up. Photos: Ahmad.aea.99 (<a href="https://creativecommons.org/licenses/by-sa/3.0/">CC BY-SA 3.0</a>) and Hamod.syr (<a href="https://creativecommons.org/licenses/by-sa/4.0/">CC BY-SA 4.0</a>) via Wikimedia Commons; Pexels; Unsplash.</sub>
