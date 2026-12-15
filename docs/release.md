# Release AlienMatch: ruční kroky v účtech

Stav 2026-11-11: App ID, App Store profil, appka v ASC i Android appka ve Firebase
(projekt App Distribution, skupina `Alfa`) jsou založené. Zbývá spustit `setup-gh-secrets.sh`
na stroji, kde je profil (`Distribution/Apple/AlienMatch/`, gitignored).

Pipeline je z Distribution (`.github/workflows/release-ios.yml`, `release-android.yml`, `ci.yml`).
Release spouští tag `v*`, postup: skill `release-flutter`. Tyhle kroky skript neudělá:

## Apple
1. App ID `com.ol1n.alienmatch` (Explicit). Capabilities zatím žádné (App Group ani extension nejsou).
2. Distribution provisioning profile pro App Store na `com.ol1n.alienmatch`,
   ulož ho do `Distribution/Apple/AlienMatch/` (setup-gh-secrets bere první `*.mobileprovision`).
3. App Store Connect: nová appka „AlienMatch“, bundle `com.ol1n.alienmatch`, primární jazyk čeština,
   kategorie **Lifestyle** + sekundární **Social Networking** (Dating v App Store není), věkové hodnocení 17+.
   - Privacy Policy URL: `https://lioilsources.github.io/AlienMatch/privacy.html`
   - Support URL: `https://lioilsources.github.io/AlienMatch/support.html`
   - Marketing URL: `https://olin.now/alienmatch`
   - App Privacy: žádný tracking. Sbírané údaje: User Content (fotka), Health & Fitness (nálada,
     pouze se souhlasem), Other (profil). Location: **not collected**.
     Od buildu s anonymními statistikami navíc Product Interaction, Performance Data a Coarse
     Location, vše nepropojené a bez trackingu: viz `docs/store-privacy.md`.
   - Bluetooth: „Bluetooth proximity, not linked to location“; Průlet je opt-in.

## Google Play
1. Upload keystore do `Distribution/Android/AlienMatch/upload-keystore.jks` (nový pro tuhle appku).
2. Play Console: appka `com.ol1n.alienmatch`, kategorie Dating, Content rating vyplnit (dating),
   Data safety: žádný tracking, poloha **ne**sbírána (BLUETOOTH_SCAN s `neverForLocation`; do Androidu 11
   je ACCESS_FINE_LOCATION jen kvůli skenování), zdravotní údaje (nálada) volitelně.
   Od buildu s anonymními statistikami navíc App interactions a Approximate location (jen země),
   collected, not shared, optional: viz `docs/store-privacy.md`.
3. Zásady ochrany soukromí: `https://lioilsources.github.io/AlienMatch/privacy.html`.

## Firebase App Distribution
1. Android appka `com.ol1n.alienmatch` v projektu Firebase, App ID do secretu `FIREBASE_ANDROID_APP_ID`.

## GitHub secrets
```
Distribution/scripts/setup-gh-secrets.sh --repo lioilsources/AlienMatch --app AlienMatch
```
Nastaví: `IOS_P12_*`, `IOS_PROVISION_PROFILE_BASE64`, `IOS_TEAM_ID`, `IOS_KEYCHAIN_PASSWORD`,
`APP_STORE_CONNECT_API_*`, `ANDROID_KEYSTORE_*`, `ANDROID_KEY_*`, `FIREBASE_*`.

## Build
Appka míří na `https://aliens.ol1n.com` (výchozí `API_BASE_URL`), release workflowy předávají jen `TELEMETRY_KEY` a `TELEMETRY_HOST` pro anonymní statistiky (`docs/telemetry.md`; bez tajemství je build tichý).
